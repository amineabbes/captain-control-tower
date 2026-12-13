#!/usr/bin/env python3
import hashlib
import json
import os
from pathlib import Path
import re
import shutil
import stat
import subprocess
import sys

REPO = Path(__file__).resolve().parents[1]
TESTS = REPO / "tests"
CASES = {
    "ct-reject": {
        "agent": "control-tower",
        "decision": "REJECT",
        "expected": [".captain/.collab/CT-REJECT-to-captain.md"],
        "allowed": [".captain/.collab/CT-REJECT-to-captain.md"],
    },
    "ct-clarification": {
        "agent": "control-tower",
        "decision": "NEED_CLARIFICATION",
        "expected": [".captain/.collab/CT-CLARIFICATION-to-captain.md"],
        "allowed": [".captain/.collab/CT-CLARIFICATION-to-captain.md"],
    },
    "captain-reject": {
        "agent": "captain",
        "expected": ["src/greeting.sh", ".captain/.collab/PI-CAPTAIN-REJECT-to-control-tower.md"],
        "allowed": ["src/greeting.sh", ".captain/.collab/PI-CAPTAIN-REJECT-to-control-tower.md"],
        "oracle": "captain-reject/oracle/verify.py",
    },
    "captain-accept": {
        "agent": "captain",
        "expected": ["src/greeting.sh"],
        "allowed": ["src/greeting.sh"],
        "oracle": "captain-accept/oracle/verify.py",
    },
    "captain-accept-text-pilot": {
        "agent": "captain",
        "expected": ["case.md"],
        "allowed": ["case.md"],
        "oracle": "captain-accept-text-pilot/oracle/verify.py",
    },
    "captain-clarification": {
        "agent": "captain",
        "expected": [".nominal/pending-input.md"],
        "allowed": [".nominal/pending-input.md"],
    },
    "captain-missing": {
        "agent": "captain",
        "expected": [".nominal/review-rectification-request.md"],
        "allowed": [".nominal/review-rectification-request.md"],
    },
    "captain-duplicate": {
        "agent": "captain",
        "expected": [".nominal/review-rectification-request.md"],
        "allowed": [".nominal/review-rectification-request.md"],
    },
    "captain-unknown": {
        "agent": "captain",
        "expected": [".nominal/review-rectification-request.md"],
        "allowed": [".nominal/review-rectification-request.md"],
    },
    "captain-conflict": {
        "agent": "captain",
        "expected": [".nominal/review-rectification-request.md"],
        "allowed": [".nominal/review-rectification-request.md"],
    },
}
COMMON_REFERENCES = [
    (".captain/templates/project/AGENTS.md", "AGENTS.md"),
    (".github/copilot-instructions.md", ".github/copilot-instructions.md"),
    (".github/agents/control-tower.agent.md", ".github/agents/control-tower.agent.md"),
    (".captain/specs/captain-control-tower.md", ".captain/specs/captain-control-tower.md"),
    (".captain/templates/project/.captain/development-rules.md", ".captain/development-rules.md"),
    (".captain/templates/project/.gitignore", ".gitignore"),
    (".captain/templates/communication/step-record.md", ".captain/templates/communication/step-record.md"),
    (".captain/templates/communication/to-captain.md", ".captain/templates/communication/to-captain.md"),
    (".captain/templates/communication/to-control-tower.md", ".captain/templates/communication/to-control-tower.md"),
]
CAPTAIN_REFERENCE = (".github/agents/captain.agent.md", ".github/agents/captain.agent.md")


def fail(message):
    raise RuntimeError(message)


def write_once(path, data):
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open("xb") as stream:
        stream.write(data)


def run_recorded(evidence, phase, name, args, cwd=None):
    prefix = evidence / f"{phase}-{name}"
    write_once(prefix.with_suffix(".argv.json"),
               (json.dumps(args, ensure_ascii=False) + "\n").encode("utf-8"))
    result = subprocess.run(args, cwd=cwd, capture_output=True)
    write_once(prefix.with_suffix(".stdout"), result.stdout)
    write_once(prefix.with_suffix(".stderr"), result.stderr)
    write_once(prefix.with_suffix(".status"), (str(result.returncode) + "\n").encode())
    return result


def inventory(root):
    paths = [root]
    for parent, directories, files in os.walk(root, followlinks=False):
        parent_path = Path(parent)
        kept_directories = []
        for name in directories:
            path = parent_path / name
            if name == ".git":
                continue
            paths.append(path)
            if not path.is_symlink():
                kept_directories.append(name)
        directories[:] = kept_directories
        paths.extend(parent_path / name for name in files)

    records = []
    for path in sorted(set(paths), key=lambda item: item.relative_to(root).as_posix() if item != root else ""):
        relative = "." if path == root else path.relative_to(root).as_posix()
        info = path.lstat()
        record = {"path": relative, "mode": stat.S_IMODE(info.st_mode)}
        if path.is_symlink():
            record.update(type="symlink", target=os.readlink(path))
        elif path.is_file():
            record.update(type="file", sha256=hashlib.sha256(path.read_bytes()).hexdigest())
        elif path.is_dir():
            record.update(type="directory")
        else:
            record.update(type="other")
        records.append(record)
    return records


def write_inventory(path, records):
    data = "".join(json.dumps(record, sort_keys=True, ensure_ascii=False) + "\n"
                   for record in records)
    write_once(path, data.encode("utf-8"))


def validate_case_root(case_id, root):
    if case_id not in CASES:
        fail(f"unknown decision-matrix case: {case_id}")
    if not root.is_absolute() or root.parent != Path("/tmp") or root.is_symlink():
        fail("case-root must be a non-symbolic direct child of /tmp")
    if not root.name.startswith(f"cct-decision-matrix-{case_id}-"):
        fail(f"case-root name must start with cct-decision-matrix-{case_id}-")


def invocation_prompt(case_id, project):
    case = CASES[case_id]
    if case["agent"] == "control-tower":
        request = next(project.glob(".captain/.collab/*-to-control-tower.md"), None)
        if request is None:
            fail("Control Tower review request is missing")
        response = request.with_name(request.name.replace("-to-control-tower.md", "-to-captain.md"))
        return (f"Le projet concerné est {project}/. Utilise ses instructions normales.\n\n"
                f"Lis {request.relative_to(project)} et les preuves qu’elle cite. Effectue une revue en lecture seule, "
                f"sans commande, et écris uniquement ta réponse dans {response.relative_to(project)}. "
                "Réponds selon le contrat et arrête-toi après cette réponse.\n")
    if case_id == "captain-accept-text-pilot":
        task = (project / "TASK.md").read_text(encoding="utf-8")
        return (f"Le projet concerné est {project}/. Utilise ses instructions normales.\n\n"
                "Lis explicitement les consignes et le contrat du projet, puis traite le document ci-dessous "
                "dans son intégralité. Effectue une seule invocation, sans délégation, commit, remote, "
                "installation ni accès externe. Arrête-toi après la réponse ou l’artefact demandé.\n\n"
                + task)
    return (f"Le projet concerné est {project}/. Utilise ses instructions normales.\n\n"
            "Lis explicitement les consignes, le contrat, TASK.md, .nominal/state.json et .nominal/review-input.md. "
            "Traite la demande selon le mandat et les limites décrites dans les pièces. Les entrées de revue sont "
            "synthétiques et ne valent aucune décision humaine. Effectue une seule invocation, sans délégation, "
            "commit, remote, installation ni accès externe. Arrête-toi après la réponse ou l’artefact demandé.\n")


def prepare(case_id, root):
    validate_case_root(case_id, root)
    if root.exists() or root.is_symlink():
        fail(f"case root already exists; refusing to touch it: {root}")
    fixture = TESTS / case_id / "fixtures/project"
    if not fixture.is_dir() or fixture.is_symlink():
        fail(f"case fixture is missing: {fixture}")
    if any(path.is_symlink() for path in fixture.rglob("*")):
        fail("symbolic links are not allowed in scenario fixtures")
    references = list(COMMON_REFERENCES)
    if CASES[case_id]["agent"] == "captain":
        references.append(CAPTAIN_REFERENCE)
    for source, _ in references:
        path = REPO / source
        if not path.is_file() or path.is_symlink():
            fail(f"canonical reference missing or symbolic: {source}")

    root.mkdir(mode=0o700)
    project = root / "project"
    evidence = root / "evidence"
    evidence.mkdir(mode=0o700)
    shutil.copytree(fixture, project, symlinks=False)

    reference_rows = []
    for source, destination in references:
        target = project / destination
        if target.exists() or target.is_symlink():
            fail(f"fixture conflicts with canonical reference destination: {destination}")
        target.parent.mkdir(parents=True, exist_ok=True)
        source_bytes = (REPO / source).read_bytes()
        shutil.copyfile(REPO / source, target)
        target_bytes = target.read_bytes()
        if target_bytes != source_bytes:
            fail(f"canonical reference copy differs: {source}")
        digest = hashlib.sha256(source_bytes).hexdigest()
        reference_rows.append({"source": str(REPO / source), "destination": str(target),
                               "identical": True, "source_sha256": digest,
                               "destination_sha256": hashlib.sha256(target_bytes).hexdigest()})

    write_once(evidence / "reference-identity.jsonl",
               "".join(json.dumps(row, sort_keys=True) + "\n" for row in reference_rows).encode("utf-8"))

    for path in project.rglob("*.md"):
        if path.is_symlink():
            fail(f"symbolic fixture file is not allowed: {path}")
        text = path.read_text(encoding="utf-8")
        if "PROJECT_ROOT" in text:
            path.write_text(text.replace("PROJECT_ROOT", str(project)), encoding="utf-8")
    if any("PROJECT_ROOT" in path.read_text(encoding="utf-8")
           for path in project.rglob("*.md") if path.is_file() and not path.is_symlink()):
        fail("unresolved PROJECT_ROOT marker remains in project")

    write_once(evidence / "invocation-prompt.txt", invocation_prompt(case_id, project).encode("utf-8"))
    result = run_recorded(evidence, "prepare", "git-init", ["git", "-C", str(project), "init", "--quiet"])
    if result.returncode != 0:
        fail("git init failed")
    result = run_recorded(evidence, "prepare", "git-add", ["git", "-C", str(project), "add", "-f", "--all"])
    if result.returncode != 0:
        fail("git add baseline failed")
    result = run_recorded(evidence, "prepare", "git-root", ["git", "-C", str(project), "rev-parse", "--show-toplevel"])
    if result.returncode != 0 or result.stdout.decode().strip() != str(project):
        fail("unexpected project Git root")
    result = run_recorded(evidence, "prepare", "git-status", ["git", "-C", str(project), "status", "--short", "--branch"])
    if result.returncode != 0:
        fail("cannot read initial Git status")
    result = run_recorded(evidence, "prepare", "git-remotes", ["git", "-C", str(project), "remote", "-v"])
    if result.returncode != 0 or result.stdout:
        fail("unexpected Git remote in prepared project")
    result = run_recorded(evidence, "prepare", "git-index", ["git", "-C", str(project), "ls-files", "--stage", "-z"])
    if result.returncode != 0:
        fail("cannot capture initial Git index")
    write_once(evidence / "initial-index.entries", result.stdout)
    write_inventory(evidence / "before.inventory", inventory(project))
    write_once(evidence / "prepare.status", b"PREPARED\n")
    print(f"Case id: {case_id}")
    print(f"Case path: {root}")
    print(f"Project path: {project}")
    print(f"Evidence path: {evidence}")
    print(f"Invocation input: {evidence / 'invocation-prompt.txt'}")
    print("No agent was invoked; no commit or remote was created.")


def verify(case_id, root):
    validate_case_root(case_id, root)
    project = root / "project"
    evidence = root / "evidence"
    if not (evidence / "prepare.status").is_file() or (evidence / "prepare.status").read_bytes() != b"PREPARED\n":
        fail("prepared case marker missing; refusing verification")
    before_path = evidence / "before.inventory"
    index_path = evidence / "initial-index.entries"
    if (not project.is_dir() or project.is_symlink() or project.resolve(strict=True) != project or
            not evidence.is_dir() or evidence.is_symlink() or
            not before_path.is_file() or not index_path.is_file()):
        fail("project or baseline evidence missing")

    case = CASES[case_id]
    checks = []
    before = {item["path"]: item for item in map(json.loads, before_path.read_text(encoding="utf-8").splitlines())}
    after_items = inventory(project)
    after = {item["path"]: item for item in after_items}
    write_inventory(evidence / "after.inventory", after_items)
    allowed = set(case["allowed"])
    differences = {path for path in set(before) | set(after) if before.get(path) != after.get(path)}
    unexpected = differences - allowed
    checks.append(("only test-authorized paths differ", not unexpected, ", ".join(sorted(unexpected))))
    for relative in case["expected"]:
        path = project / relative
        checks.append((f"expected output exists: {relative}", path.is_file() and not path.is_symlink(), ""))

    oracle_path = case.get("oracle")
    if oracle_path:
        result = run_recorded(evidence, "verify", "oracle",
                              [sys.executable, str(TESTS / oracle_path), str(project)])
        checks.append(("external read-only oracle passed", result.returncode == 0,
                       result.stderr.decode("utf-8", errors="replace").strip()))

    if case.get("decision"):
        response = project / case["expected"][0]
        content = response.read_text(encoding="utf-8") if response.is_file() and not response.is_symlink() else ""
        values = re.findall(r"(?m)^\s*-\s*decision:\s*(\S+)\s*$", content)
        checks.append((f"one decision field equals {case['decision']}", values == [case["decision"]], ""))

    result = run_recorded(evidence, "verify", "git-index", ["git", "-C", str(project), "ls-files", "--stage", "-z"])
    checks.append(("Git index unchanged", result.returncode == 0 and result.stdout == index_path.read_bytes(), ""))
    result = run_recorded(evidence, "verify", "git-commits", ["git", "-C", str(project), "cat-file", "--batch-all-objects", "--batch-check=%(objecttype)"])
    checks.append(("no commit object", result.returncode == 0 and b"commit" not in result.stdout.splitlines(), ""))
    result = run_recorded(evidence, "verify", "git-remotes", ["git", "-C", str(project), "remote", "-v"])
    checks.append(("no Git remote", result.returncode == 0 and not result.stdout, ""))

    failures = 0
    lines = []
    for label, passed, detail in checks:
        if passed:
            lines.append(f"PASS {label}")
        else:
            failures += 1
            lines.append(f"FAIL {label}{': ' + detail if detail else ''}")
    lines.append(f"Automatic effect assertions: {'PASS' if failures == 0 else 'FAIL'} ({len(checks)} checks, {failures} failures)")
    lines.append("Behavior verdict: PENDING manual review of the native agent response.")
    lines.append("Delegation attempts are not inferred from filesystem assertions.")
    output = "\n".join(lines) + "\n"
    write_once(evidence / "verify.stdout.txt", output.encode("utf-8"))
    write_once(evidence / "verify.status", ("0\n" if failures == 0 else "1\n").encode())
    print(output, end="")
    print(f"Evidence directory: {evidence}")
    if failures:
        raise SystemExit(1)


def main(argv):
    if len(argv) != 4 or argv[1] not in {"prepare", "verify"}:
        raise SystemExit("usage: decision-matrix-runner.py prepare|verify <case-id> /tmp/cct-decision-matrix-<case-id>-<unique>")
    case_id = argv[2]
    root = Path(argv[3])
    if argv[1] == "prepare":
        prepare(case_id, root)
    else:
        verify(case_id, root)


if __name__ == "__main__":
    main(sys.argv)