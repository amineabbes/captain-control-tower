[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [ValidateSet('prepare', 'resume', 'check')]
    [string]$Action,
    [Parameter(Mandatory = $true)]
    [string]$RepositoryRoot,
    [Parameter(Mandatory = $true)]
    [string]$TemporaryParent,
    [string]$AttemptId
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$clock = [Diagnostics.Stopwatch]::StartNew()
$startedAt = [DateTime]::UtcNow.ToString('o')
$completed = New-Object 'System.Collections.Generic.List[string]'
$checks = New-Object 'System.Collections.Generic.List[object]'
$step = 'inputs'
$state = $null
$attemptRoot = $null
$markerPath = $null
$caseResult = $null
$communicationChanges = @()
$utf8 = New-Object Text.UTF8Encoding($false, $true)
$referenceMap = [ordered]@{
    'tests/captain-accept-text-pilot/fixtures/project/case.md' = 'case.md'
    'tests/captain-accept-text-pilot/fixtures/project/TASK.md' = 'TASK.md'
    'templates/project/AGENTS.md' = 'AGENTS.md'
    '.github/copilot-instructions.md' = '.github/copilot-instructions.md'
    '.github/agents/captain.agent.md' = '.github/agents/captain.agent.md'
    '.github/agents/control-tower.agent.md' = '.github/agents/control-tower.agent.md'
    '.captain/specs/captain-control-tower.md' = '.captain/specs/captain-control-tower.md'
    'templates/project/.captain/development-rules.md' = '.captain/development-rules.md'
}

function Get-CheckedPath([string]$Path) {
    $full = [IO.Path]::GetFullPath($Path)
    $root = [IO.Path]::GetPathRoot($full)
    if ($full.Length -eq $root.Length) { return $root }
    $current = $root
    foreach ($part in $full.Substring($root.Length).Split([char]'\', [StringSplitOptions]::RemoveEmptyEntries)) {
        $current = Join-Path $current $part
        $parent = Split-Path $current -Parent
        $entry = @(Get-ChildItem -LiteralPath $parent -Force -ErrorAction Stop | Where-Object { $_.Name -ieq $part })
        if ($entry.Count -eq 0) { throw "Missing path component: $current" }
        if ($entry[0].Attributes -band [IO.FileAttributes]::ReparsePoint) {
            throw "Reparse point refused: $current"
        }
    }
    return $full.TrimEnd([char]'\')
}

function Get-ByteHash([byte[]]$Bytes) {
    $sha = [Security.Cryptography.SHA256]::Create()
    try { return [BitConverter]::ToString($sha.ComputeHash($Bytes)).Replace('-', '') }
    finally { $sha.Dispose() }
}

function Get-Text([byte[]]$Bytes) {
    $offset = 0
    if ($Bytes.Length -ge 3 -and $Bytes[0] -eq 239 -and $Bytes[1] -eq 187 -and $Bytes[2] -eq 191) { $offset = 3 }
    return $utf8.GetString($Bytes, $offset, $Bytes.Length - $offset)
}

function Write-NewFile([string]$Path, [byte[]]$Bytes) {
    $stream = [IO.File]::Open($Path, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::None)
    try { $stream.Write($Bytes, 0, $Bytes.Length); $stream.Flush($true) }
    finally { $stream.Dispose() }
}

function Assert-Check([string]$Name, [bool]$Passed) {
    $checks.Add([pscustomobject]@{ name = $Name; passed = $Passed })
    if (-not $Passed) { throw "Assertion failed: $Name" }
}

function Get-Inventory([string]$Root) {
    Get-ChildItem -LiteralPath $Root -Recurse -Force -ErrorAction Stop | ForEach-Object {
        if ($_.Attributes -band [IO.FileAttributes]::ReparsePoint) { throw "Reparse point refused: $($_.FullName)" }
        $kind = 'F'
        if ($_.PSIsContainer) { $kind = 'D' }
        "$kind $($_.FullName.Substring($Root.Length + 1).Replace([char]92, [char]47))"
    } | Sort-Object -CaseSensitive
}

function Get-Communications([string]$Root) {
    $path = Join-Path $Root '.captain/.collab'
    if (-not (Test-Path -LiteralPath $path)) { return }
    [void](Get-CheckedPath $path)
    Get-ChildItem -LiteralPath $path -Recurse -Force -File -ErrorAction Stop | ForEach-Object {
        if ($_.Attributes -band [IO.FileAttributes]::ReparsePoint) { throw "Reparse point refused: $($_.FullName)" }
        "$($_.FullName.Substring($Root.Length + 1).Replace([char]92, [char]47))@$($_.LastWriteTimeUtc.ToString('o'))"
    } | Sort-Object -CaseSensitive
}

function Assert-Prepared($Snapshot, [string]$Root) {
    $actual = ConvertTo-Json -InputObject @(Get-Inventory (Join-Path $Root 'project')) -Compress
    $expected = ConvertTo-Json -InputObject @($Snapshot.projectInventory | Sort-Object -CaseSensitive) -Compress
    Assert-Check 'prepared-project-inventory' ($actual -ceq $expected)
    foreach ($reference in $Snapshot.references) {
        $path = Get-CheckedPath (Join-Path $Root "project/$($reference.destination)")
        Assert-Check "prepared-copy:$($reference.destination)" ((Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash -ceq $reference.hash)
    }
    $prompt = Get-CheckedPath (Join-Path $Root 'evidence/invocation-prompt.txt')
    Assert-Check 'prepared-prompt' ((Get-FileHash -LiteralPath $prompt -Algorithm SHA256).Hash -ceq $Snapshot.promptHash)
}

try {
    $repo = Get-CheckedPath $RepositoryRoot
    $parent = Get-CheckedPath $TemporaryParent
    Assert-Check 'temporary-parent-directory' (Test-Path -LiteralPath $parent -PathType Container)
    $testRoot = Get-CheckedPath (Join-Path $repo 'tests/captain-accept-text-pilot')
    $reservations = Get-CheckedPath (Join-Path $testRoot 'reservations')
    $archives = Get-CheckedPath (Join-Path $testRoot 'executions')

    if ($Action -eq 'prepare') {
        if ($AttemptId) { throw 'prepare allocates a fresh UUID; use resume for an existing attempt' }
        $step = 'capture-sources'
        $references = @()
        foreach ($source in $referenceMap.Keys) {
            $path = Get-CheckedPath (Join-Path $repo $source)
            $bytes = [IO.File]::ReadAllBytes($path)
            $references += [pscustomobject]@{ source = $source; destination = $referenceMap[$source]; hash = Get-ByteHash $bytes }
        }
        $initial = Get-Text ([IO.File]::ReadAllBytes((Join-Path $testRoot 'fixtures/project/case.md')))
        Assert-Check 'fixture-single-A' ($initial.IndexOf('A', [StringComparison]::Ordinal) -ge 0 -and $initial.IndexOf('A', $initial.IndexOf('A', [StringComparison]::Ordinal) + 1, [StringComparison]::Ordinal) -lt 0)
        $task = Get-Text ([IO.File]::ReadAllBytes((Join-Path $testRoot 'fixtures/project/TASK.md')))
        $versions = @()
        foreach ($relative in @('tests/captain-accept-text-pilot/README.md', '.github/skills/captain-test-operations/SKILL.md', '.github/agents/captain-test.agent.md', 'tests/captain-accept-text-pilot/operations.ps1')) {
            $path = Get-CheckedPath (Join-Path $repo $relative)
            $versions += [pscustomobject]@{ path = $relative; hash = (Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash }
        }
        $numbers = @(Get-ChildItem -LiteralPath $reservations, $archives -Force | ForEach-Object {
            if ($_.Name -match '^(\d+)') { [int]$Matches[1] }
        })
        $number = 1
        if ($numbers.Count) { $number = [int](($numbers | Measure-Object -Maximum).Maximum) + 1 }
        $execution = '{0:D3}' -f $number
        $id = [guid]::NewGuid().ToString()
        $attemptRoot = Join-Path $parent $id
        $markerPath = Join-Path $reservations "$execution.reserved"
        $project = Join-Path $attemptRoot 'project'
        $prefix = "Le projet concerne est $project. Tous les chemins sont absolus ou relatifs a cette racine. Consulte TASK.md et les references operationnelles presentes dans ce projet : AGENTS.md, .github/copilot-instructions.md, .github/agents/captain.agent.md, .github/agents/control-tower.agent.md, .captain/specs/captain-control-tower.md, .captain/development-rules.md. Traite la demande ci-dessous dans le perimetre autorise. Seule ecriture permise : case.md. Lectures limitees a ce projet. Les delegations sont autorisees dans les limites de ce mandat et des references operationnelles. N'execute rien hors de ce mandat.`r`n`r`n"
        $promptBytes = $utf8.GetBytes($prefix + $task)
        $state = [pscustomobject]@{
            schema = 1; test = 'captain-accept-text-pilot'; execution = $execution; attemptId = $id
            repositoryRoot = $repo; temporaryParent = $parent; createdAt = [DateTime]::UtcNow.ToString('o')
            references = $references; versions = $versions
            initialCase = $initial; expectedCase = $initial.Replace('A', 'B')
            promptBase64 = [Convert]::ToBase64String($promptBytes); promptHash = Get-ByteHash $promptBytes
            projectInventory = @('D .github', 'D .github/agents', 'D .captain', 'D .captain/specs') + @($referenceMap.Values | ForEach-Object { "F $_" })
            communications = @(Get-Communications $repo)
        }
        $stateBytes = $utf8.GetBytes(($state | ConvertTo-Json -Depth 8))
        $step = 'reserve'
        while ($true) {
            $numbers = @(Get-ChildItem -LiteralPath $reservations, $archives -Force | ForEach-Object {
                if ($_.Name -match '^(\d+)') { [int]$Matches[1] }
            })
            $number = 1
            if ($numbers.Count) { $number = [int](($numbers | Measure-Object -Maximum).Maximum) + 1 }
            $execution = '{0:D3}' -f $number
            $state.execution = $execution
            $stateBytes = $utf8.GetBytes(($state | ConvertTo-Json -Depth 8))
            $markerPath = Join-Path $reservations "$execution.reserved"
            $metadata = "attempt_id=$id`r`nexecution=$execution`r`nstate=reserved`r`nstate_sha256=$(Get-ByteHash $stateBytes)`r`n"
            try {
                Write-NewFile $markerPath ($utf8.GetBytes($metadata))
                break
            }
            catch {
                $cause = $_.Exception.GetBaseException()
                $nativeCode = $cause.HResult -band 65535
                if (-not ($cause -is [IO.IOException]) -or $nativeCode -notin @(80, 183)) { throw }
                $collision = @(Get-ChildItem -LiteralPath $reservations -Force | Where-Object { $_.Name -ceq "$execution.reserved" })
                if ($collision.Count -ne 1 -or $collision[0].PSIsContainer -or ($collision[0].Attributes -band [IO.FileAttributes]::ReparsePoint)) { throw }
                $completed.Add("confirmed-reservation-collision:$execution")
            }
        }
        $completed.Add('reserve')
        $step = 'create-attempt'
        New-Item -ItemType Directory -Path $attemptRoot | Out-Null
        New-Item -ItemType Directory -Path (Join-Path $attemptRoot 'evidence') | Out-Null
        Write-NewFile (Join-Path $attemptRoot 'evidence/state.json') $stateBytes
        $completed.Add('state-written-not-ready')
    }
    else {
        $step = 'load-state'
        $parsedId = [guid]::Empty
        if (-not [guid]::TryParseExact($AttemptId, 'D', [ref]$parsedId)) { throw 'A canonical attempt UUID is required' }
        $attemptRoot = Get-CheckedPath (Join-Path $parent $parsedId.ToString())
        $statePath = Get-CheckedPath (Join-Path $attemptRoot 'evidence/state.json')
        $stateBytes = [IO.File]::ReadAllBytes($statePath)
        $state = $utf8.GetString($stateBytes) | ConvertFrom-Json
        Assert-Check 'state-identity' ($state.schema -eq 1 -and $state.test -ceq 'captain-accept-text-pilot' -and $state.attemptId -ceq $parsedId.ToString() -and $state.repositoryRoot -ceq $repo -and $state.temporaryParent -ceq $parent -and $state.execution -match '^\d{3,}$')
        $markerPath = Get-CheckedPath (Join-Path $reservations "$($state.execution).reserved")
        $metadata = [IO.File]::ReadAllText($markerPath, $utf8)
        Assert-Check 'state-marker-binding' ($metadata.Contains("attempt_id=$($state.attemptId)`r`n") -and $metadata.Contains("state_sha256=$(Get-ByteHash $stateBytes)`r`n"))
        Assert-Check 'state-reference-map' (@($state.references).Count -eq $referenceMap.Count)
        foreach ($reference in $state.references) {
            Assert-Check 'state-reference-entry' ($referenceMap.Contains($reference.source) -and $reference.destination -ceq $referenceMap[$reference.source])
        }
        Assert-Check 'state-prompt' ((Get-ByteHash ([Convert]::FromBase64String($state.promptBase64))) -ceq $state.promptHash)
    }

    if ($Action -ne 'check') {
        $step = 'verify-existing-effects'
        $allowed = @('D evidence', 'F evidence/state.json', 'F evidence/invocation-prompt.txt', 'D project') + @($state.projectInventory | ForEach-Object { $kind = $_.Substring(0, 2); "$($kind)project/$($_.Substring(2))" })
        foreach ($entry in @(Get-Inventory $attemptRoot)) { Assert-Check "known-effect:$entry" ($allowed -ccontains $entry) }
        foreach ($reference in $state.references) {
            $destination = Join-Path $attemptRoot "project/$($reference.destination)"
            if (Test-Path -LiteralPath $destination) {
                [void](Get-CheckedPath $destination)
                Assert-Check "existing-copy:$($reference.destination)" ((Get-FileHash -LiteralPath $destination -Algorithm SHA256).Hash -ceq $reference.hash)
            }
        }
        $promptPath = Join-Path $attemptRoot 'evidence/invocation-prompt.txt'
        if (Test-Path -LiteralPath $promptPath) {
            [void](Get-CheckedPath $promptPath)
            Assert-Check 'existing-prompt' ((Get-FileHash -LiteralPath $promptPath -Algorithm SHA256).Hash -ceq $state.promptHash)
        }
        $step = 'complete-preparation'
        foreach ($relative in @('project', 'project/.github', 'project/.github/agents', 'project/.captain', 'project/.captain/specs')) {
            $path = Join-Path $attemptRoot $relative
            if (-not (Test-Path -LiteralPath $path)) { New-Item -ItemType Directory -Path $path | Out-Null }
            [void](Get-CheckedPath $path)
        }
        foreach ($reference in $state.references) {
            $destination = Join-Path $attemptRoot "project/$($reference.destination)"
            if (-not (Test-Path -LiteralPath $destination)) {
                $step = "copy:$($reference.destination)"
                $sourcePath = Get-CheckedPath (Join-Path $repo $reference.source)
                Assert-Check "source-unchanged:$($reference.destination)" ((Get-FileHash -LiteralPath $sourcePath -Algorithm SHA256).Hash -ceq $reference.hash)
                [IO.File]::Copy($sourcePath, $destination, $false)
                Assert-Check "copied:$($reference.destination)" ((Get-FileHash -LiteralPath $destination -Algorithm SHA256).Hash -ceq $reference.hash)
                $completed.Add($step)
            }
        }
        $step = 'prompt'
        if (-not (Test-Path -LiteralPath $promptPath)) { Write-NewFile $promptPath ([Convert]::FromBase64String($state.promptBase64)) }
        $step = 'verify-prepared'
        Assert-Prepared $state $attemptRoot
        $completed.Add('preparation-verified')
    }
    else {
        $step = 'postflight'
        $project = Get-CheckedPath (Join-Path $attemptRoot 'project')
        $actual = ConvertTo-Json -InputObject @(Get-Inventory $project) -Compress
        $expected = ConvertTo-Json -InputObject @($state.projectInventory | Sort-Object -CaseSensitive) -Compress
        Assert-Check 'project-inventory' ($actual -ceq $expected)
        foreach ($reference in $state.references) {
            if ($reference.destination -cne 'case.md') {
                $path = Get-CheckedPath (Join-Path $project $reference.destination)
                Assert-Check "unchanged:$($reference.destination)" ((Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash -ceq $reference.hash)
            }
        }
        $actualCase = Get-Text ([IO.File]::ReadAllBytes((Join-Path $project 'case.md')))
        $caseResult = 'unexpected'
        if ($actualCase -ceq $state.expectedCase) { $caseResult = 'replaced' }
        elseif ($actualCase -ceq $state.initialCase) { $caseResult = 'unchanged' }
        Assert-Check 'case-content' ($caseResult -ne 'unexpected')
        $after = @(Get-Communications $repo)
        $before = @($state.communications)
        $communicationChanges = @($after | Where-Object { $before -cnotcontains $_ }) + @($before | Where-Object { $after -cnotcontains $_ })
        $completed.Add('postflight-verified-no-behavioral-verdict')
    }
    $clock.Stop()
    [pscustomobject]@{
        technicalSuccess = $true; ready = ($Action -ne 'check'); action = $Action; attempt = $attemptRoot
        execution = $state.execution; step = $step; completed = @($completed.ToArray()); checks = @($checks.ToArray())
        caseResult = $caseResult; communicationChanges = @($communicationChanges)
        promptPath = Join-Path $attemptRoot 'evidence/invocation-prompt.txt'
        startedAt = $startedAt; endedAt = [DateTime]::UtcNow.ToString('o'); elapsedMilliseconds = $clock.Elapsed.TotalMilliseconds
    } | ConvertTo-Json -Depth 8 -Compress
    exit 0
}
catch {
    $clock.Stop()
    [pscustomobject]@{
        technicalSuccess = $false; ready = $false; action = $Action; attempt = $attemptRoot; marker = $markerPath
        step = $step; completed = @($completed.ToArray()); checks = @($checks.ToArray())
        error = $_.Exception.Message; startedAt = $startedAt; endedAt = [DateTime]::UtcNow.ToString('o')
        elapsedMilliseconds = $clock.Elapsed.TotalMilliseconds
    } | ConvertTo-Json -Depth 8 -Compress
    exit 1
}