# Fiche d’étape — COMMUNICATION-HEADER-001

## État synthétique

- Statut : Clôturée.
- Objectif : éviter qu’un résumé de communication périmé bloque une revue clairement identifiée, tout en préservant les règles de réception, les limites de rounds et la séparation des auteurs.
- Racine active : dépôt `captain-control-tower`.
- Mandat courant : clôture validée ; l’utilisateur a autorisé le commit proposé et la création et mise à jour de cette fiche. Aucun archivage n’est autorisé.
- Périmètre réalisé : [contrat](../../.captain/specs/captain-control-tower.md), profils [Captain](../../.github/agents/captain.agent.md) et [Control Tower](../../.github/agents/control-tower.agent.md), modèles [de réponse](../../templates/communication/to-captain.md) et [de demande](../../templates/communication/to-control-tower.md), et cette fiche.
- Commit : autorisé le 30 novembre 2026 à 10:46 pour le message `docs: clarifier les résumés des communications` et les six chemins proposés ; Git reste la source de vérité pour sa réalisation. Le changement préexistant de `.gitignore` est hors périmètre et conservé.

## Cadrage et décisions

- Le 27 novembre 2026, l’utilisateur demande de cadrer l’évolution du dispositif à partir d’un incident E-001 dans un autre projet, consulté en lecture seule. La fiche de cet autre projet et ses communications archivées rapportent un résumé de réponse périmé et un round consacré à sa correction ; les confirmations natives historiques ne sont pas vérifiées indépendamment ici.
- L’utilisateur approuve le cadrage présenté le 27 novembre. Control Tower accepte les précisions de cadrage en PR-001 R2, après un REJECT R1 ; cet avis n’est pas une validation utilisateur.
- L’utilisateur autorise les deux communications temporaires, puis la modification du contrat. Après présentation sur résumé, il approuve la modification du contrat le 27 novembre à 15:12. Cet accord ne valide pas les profils ou modèles.
- Le 27 novembre à 15:16, l’utilisateur approuve les propositions pour les profils et les modèles et autorise la modification des deux modèles. Il valide les modèles réalisés sur résumé à 15:43, puis les deux profils réalisés sur résumé à 15:51. Ces accords n’attribuent pas de lecture intégrale.
- Le 27 novembre à 15:53, l’utilisateur autorise la création et la mise à jour de la présente fiche. Aucun de ces accords ne vaut validation de clôture ou autorisation de commit.

## Résultat documentaire

- Le contrat prévoit l’actualisation du résumé par son auteur, la préservation des sections historiques et le traitement des résumés absents, périmés ou contradictoires. L’anomalie seule ne rend pas la réception invalide lorsque l’association et toutes les autres conditions du §7 sont satisfaites ; les règles de réception et de décompte restent applicables sinon.
- Les deux modèles comportent un résumé et une consigne d’actualisation. Le modèle de réponse remplace le verdict prérempli par un marqueur à remplacer par une valeur valide avant d’achever la réponse.
- Les profils traduisent ces règles : Captain actualise son résumé et relaie les anomalies ; Control Tower peut actualiser le résumé de son propre fichier et consigne les anomalies dans sa réponse.
- La validation manuelle fonctionnelle est sans objet pour cette portée documentaire. La reconnaissance ou la version effectivement chargée des profils par le runtime n’est pas établie ; aucun résultat fonctionnel n’est revendiqué.

## Revues, preuves et limites

| Point | Résultat et portée |
|---|---|
| PR-001 | Cadrage : R1 REJECT, R2 ACCEPT sur les critères précisés. |
| PR-002 | Contrat : R1 REJECT sur le résumé contradictoire et les contrôles ; R2 REJECT sur la traçabilité d’une commande, tout en jugeant la correction du texte satisfaisante dans la portée lue. Point épuisé. |
| PR-003 | Reprise ciblée explicitement autorisée : R1 ACCEPT sur la preuve de traçabilité rapportée ; cet avis ne valide pas lui-même le contrat ou les profils. |
| PR-004 | Modèles : R1 REJECT sur le verdict prérempli ; R2 ACCEPT sur la correction et les régressions examinées. |
| PR-005 | Profils : R1 ACCEPT sur l’alignement documentaire du contenu lu. Control Tower n’a pas comparé les diffs Git ni authentifié la version de profil chargée. |
| PR-006 | Clôture documentaire : R1 ACCEPT sur la consolidation lue ; il ne valide ni le bilan à la place de l’utilisateur ni les modifications ultérieures de la fiche. |

Pour chaque réception ci-dessus, Captain rapporte avoir lu la confirmation finale via `read_agent`, puis l’avoir comparée à la section écrite : même étape, point, round, achèvement et avis, champ `decision` unique et valide dans la réponse courante, sans ancien champ « Avis consolidé ». Les avis de Control Tower ne remplacent pas les accords utilisateur. Les communications temporaires sont ignorées par Git ; les décisions et limites nécessaires sont consolidées ici sans rendre la reprise dépendante de leur archive.

Le résumé de la réponse Control Tower était resté à PR-001 R1 jusqu’à PR-005. Control Tower l’a ensuite actualisé à PR-005 R1 après établissement de l’avis ; Captain a observé cet état. Cette observation ne démontre ni la version effectivement chargée du profil ni un comportement général du runtime.

### Provenance de la modification initiale

Après autorisation utilisateur, l’assistant a appliqué la première modification du contrat dans cette conversation malgré la restriction précédemment signalée sur la modification des règles des agents. Le profil effectivement appliqué à cette écriture et un éventuel changement de profil ne sont pas établis indépendamment. Ne conclure ni à une violation certaine ni à son absence, et ne pas attribuer automatiquement l’écriture à un autre agent. La correction ultérieure du contrat a été rapportée par l’utilisateur comme effectuée ; son auteur n’est pas établi indépendamment.

## Contrôles documentaires

Contrôles exécutés le 27 novembre 2026 ; les commandes ci-dessous sont celles rapportées par Captain. Control Tower les a examinées comme éléments transmis, sans les exécuter.

- `git --no-pager diff --check` : code 0 après la correction du contrat, après les modèles, après les profils et avant préparation de cette fiche. Git ne couvre pas les communications ignorées ni cette fiche non suivie.
- `git --no-pager diff -- 'specs/captain-control-tower.md'` : code 0 ; trois paragraphes ajoutés au §7.
- `git --no-pager diff -- 'templates/communication/to-captain.md' 'templates/communication/to-control-tower.md'` : code 0 ; résumés et consignes ajoutés, verdict prérempli remplacé.
- `git --no-pager diff -- '.github/agents/captain.agent.md' '.github/agents/control-tower.agent.md'` : code 0 ; les deux formulations correspondent aux propositions présentées.
- `git --no-pager status --short` : code 0 ; contrat, deux modèles, deux profils et `.gitignore` modifiés. Le changement `.gitignore` préexistait à cette étape ; il n’a pas été modifié ici.
- Recherche ciblée par l’outil `rg` de `Quiz|OpenSearch|\]\(` dans le contrat puis dans les deux modèles : aucun résultat. La même recherche dans les deux profils a trouvé les deux liens préexistants de Captain, sans résidu Quiz/OpenSearch observé. L’outil n’a pas fourni de code de sortie ; la recherche est limitée aux motifs et fichiers indiqués.
- Les deux liens locaux du profil Captain et leur ancre pertinente ont été vérifiés avec la commande ci-dessous : code 0 ; les deux fichiers existent et `heading consultation: True`.

```powershell
$ErrorActionPreference='Stop'; $root=(Get-Location).Path; foreach ($p in @('specs\captain-control-tower.md','.github\skills\boussole-captain\SKILL.md')) { Write-Output "$p : $([System.IO.File]::Exists((Join-Path $root $p)))" }; $text=[System.IO.File]::ReadAllText((Join-Path $root 'specs\captain-control-tower.md')); Write-Output "heading consultation: $($text.Contains('### Consultation du statut'))"
```

- Contrôle complémentaire des références et exclusions, dont la traçabilité a été revue en PR-003 R1 : la commande ci-dessous s’est achevée avec code 0 ; les huit fichiers cités, les deux titres et les trois exclusions ciblées ont été trouvés ; `exact broad collab rules: 0`. Le motif ne couvre que les formes exactes indiquées ; la lecture manuelle de `.gitignore` montre aussi `/.captain-test` et `/.tmp`, sans exclusion générale de `.collab/`.

```powershell
$ErrorActionPreference = 'Stop'; $required = @('AGENTS.md','.github\copilot-instructions.md','docs\development-rules.md','specs\captain-control-tower.md','.github\agents\captain.agent.md','.github\agents\control-tower.agent.md','templates\communication\to-captain.md','templates\communication\to-control-tower.md'); foreach ($p in $required) { Write-Output "$p : $([System.IO.File]::Exists((Join-Path (Get-Location).Path $p)))" }; $text = [System.IO.File]::ReadAllText((Join-Path (Get-Location).Path 'specs\captain-control-tower.md')); foreach ($heading in @('## 6. Rounds','## 7. Fichiers de communication')) { Write-Output "$heading : $($text.Contains($heading))" }; $lines = [System.IO.File]::ReadAllLines((Join-Path (Get-Location).Path '.gitignore')); foreach ($item in @('.collab/archive/','.collab/*-to-control-tower.md','.collab/*-to-captain.md')) { Write-Output "exclusion $item : $($lines -ccontains $item)" }; $broad = @($lines | Where-Object { $_ -match '^\s*/?\.collab/?\s*$' }); Write-Output "exact broad collab rules: $($broad.Count)"; Write-Output 'Autres motifs généraux : examen manuel nécessaire.'
```

- Une première vérification PowerShell par `Get-Item` des répertoires cachés a échoué, code 1. Une vérification alternative par `System.IO.DirectoryInfo` a confirmé l’existence des parents et l’absence d’attribut `ReparsePoint` pour la racine et les parents concernés ; les deux destinations de communication n’existaient pas avant leur création. Avant création de cette fiche, `Get-Item -Force` a montré les répertoires `docs` et `docs\steps` sans attribut `ReparsePoint` ; la fiche n’existait pas.
- Un premier contrôle de cette fiche a échoué, code 1, parce qu’il exigeait à tort zéro caractère CR : la fiche utilise des fins de ligne CRLF. Le contrôle ci-dessous a ensuite distingué CRLF cohérents, LF isolés et CR isolés : code 0, UTF-8 strict valide, 84 CRLF, aucun LF ou CR isolé, aucun espace final, un saut de ligne final, cinq liens locaux existants ; `diff --check` et `status` code 0. Ces résultats précèdent l’ajout de ce paragraphe et ne couvrent pas les modifications ultérieures de la fiche.

```powershell
$ErrorActionPreference='Stop'; $p=Join-Path (Get-Location).Path 'docs\steps\COMMUNICATION-HEADER-001.md'; $bytes=[System.IO.File]::ReadAllBytes($p); $utf8=New-Object System.Text.UTF8Encoding($false,$true); $text=$utf8.GetString($bytes); $links=[regex]::Matches($text,'\]\(([^)]+)\)'); $missing=@(); foreach ($m in $links) { $target=[System.IO.Path]::GetFullPath((Join-Path (Split-Path $p) $m.Groups[1].Value)); if (-not [System.IO.File]::Exists($target)) { $missing += $target } }; $crlf=[regex]::Matches($text,'\r\n').Count; $lf=[regex]::Matches($text,'(?<!\r)\n').Count; $cr=[regex]::Matches($text,'\r(?!\n)').Count; $trailing=[regex]::Matches($text,'(?m)[ \t]+\r?$').Count; $final=($text.EndsWith("`n") -and -not $text.EndsWith("`n`n") -and -not $text.EndsWith("`r`n`r`n")); Write-Output "UTF8=OK CRLF=$crlf LF=$lf CR=$cr TRAILING=$trailing SINGLE_FINAL_LF=$final LINKS=$($links.Count) MISSING=$($missing.Count)"; if ($missing.Count -gt 0 -or $cr -ne 0 -or ($crlf -gt 0 -and $lf -gt 0) -or $trailing -ne 0 -or -not $final) { Write-Output $missing; exit 1 }; git --no-pager diff --check; Write-Output "DIFF_CHECK_EXIT=$LASTEXITCODE"; if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }; git --no-pager status --short; Write-Output "STATUS_EXIT=$LASTEXITCODE"; exit $LASTEXITCODE
```

- Après consignation de PR-006 R1 et avant l’ajout de cette ligne, la même commande a donné code 0 : UTF-8 strict valide, 91 CRLF, aucun LF ou CR isolé, aucun espace final, un saut de ligne final et cinq liens locaux existants ; `diff --check` et `status` code 0. La fiche non suivie et les communications ignorées restent hors couverture de `diff --check`.
- Aucun test ou build applicatif n’a été exécuté pour ces changements documentaires. Les recherches et contrôles cités ne constituent pas un inventaire exhaustif du dépôt ni une validation du runtime.

## Clôture et suivi

- Bilan documentaire : accepté par l’utilisateur le 27 novembre 2026 à 16:01, par « je valide » en réponse à la présentation sur résumé de l’état final et de la trace durable. Cet accord ne vaut pas autorisation de commit.
- Revue de clôture : PR-006 R1 ACCEPT sur la consolidation examinée, confirmation finale lue via `read_agent` et concordante avec la réponse écrite. La consignation de cet avis est postérieure à la revue ; celle-ci ne couvre pas cette modification. L’avis ne remplace pas l’accord utilisateur.
- Archivage : les deux communications temporaires ne sont pas encore archivées ; leur déplacement et ses destinations restent soumis aux permissions applicables après clôture.
- Travaux restants : aucun changement documentaire supplémentaire identifié dans la portée validée. La provenance de l’édition initiale et la reconnaissance effective des profils restent des limites, pas des résultats établis.
- Commit : autorisé sur le message et les six chemins proposés. Push : non autorisé.

| Élément à valider | Portée présentée à l’utilisateur | Validation utilisateur |
|---|---|---|
| Contrat | Règles des résumés et de réception, sur résumé | Acquise le 27 novembre 2026 à 15:12 |
| Modèles | Deux modèles de communication, sur résumé | Acquise le 27 novembre 2026 à 15:43 |
| Profils | Deux profils d’agents, sur résumé | Acquise le 27 novembre 2026 à 15:51 |
| Validation manuelle fonctionnelle | Sans objet pour la portée documentaire ; runtime non qualifié | Sans objet |
| Bilan documentaire | État, décisions, contrôles et limites consignés ici, sur résumé | Acquise le 27 novembre 2026 à 16:01 |
