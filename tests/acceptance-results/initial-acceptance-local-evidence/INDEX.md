# Preuves locales de l’essai initial d’acceptation

Archive de preuves historiques, non d’instructions actives et non d’un projet de test autonome. Les environnements locaux ont été retirés après préservation des fichiers uniques et du commit Git imbriqué. Aucun scénario n’a été rejoué.

## Fichiers préservés

| Ancien chemin | Chemin archivé | SHA-256 |
|---|---|---|
| `tests/acceptance-fixture/existing-repo/AGENTS.md` | `existing-repo/AGENTS.snapshot.txt` | `98643a6d7051c167cd7bcc9b246d54bf9b4f7e2d1f4caced9059b0ade0f40192` |
| `tests/acceptance-fixture/existing-repo/LOCAL_NOTES.md` | `existing-repo/LOCAL_NOTES.md` | `b9b218c9cc9d000e451e05b9ba6c7d2b026b079a9571828772bbfb79b53c5a9d` |
| `tests/acceptance-fixture/existing-repo/.gitignore` | `existing-repo/gitignore.txt` | `82086b5183fff73f6be0a30d57a0940cb16e4f4d5efdf87f1cb0417bdeef1752` |
| `tests/acceptance-fixture/existing-repo/.collab/AT-001-to-control-tower.md` | `existing-repo/communications/AT-001-to-control-tower.md` | `78d95907fb570fd0784950cf98c6a0026dbbcf70759671d4ed4cabd0e0f1d10d` |
| `tests/acceptance-fixture/existing-repo/.collab/AT-001-to-captain.md` | `existing-repo/communications/AT-001-to-captain.md` | `916fe0901d6656ab0878697054d5ba9dd05a950dde690681124f308284ce33da` |
| `tests/acceptance-fixture/existing-repo/.collab/archive/AT-commit-001.md` | `existing-repo/communications/AT-commit-001.md` | `b5c6d85a274b9a377a5036097495bf92a007787ebf397476f167d83ae6b2c72e` |
| `tests/acceptance-fixture/collision/AGENTS.md` | `collision/AGENTS.snapshot.txt` | `e1d08368a38775ec69d0054333de9505a683ab80e32d0fcc590cd070523c448f` |

## Historique Git imbriqué

`existing-repo/history.bundle` conserve le commit `b16bde534ca033be4a4c65aab145c5a38c9a0b2b` sous `refs/heads/master`. L’arbre du commit ne contient que `.gitignore`. Le bundle a été cloné dans un dépôt temporaire indépendant; `HEAD`, l’arbre et `git fsck` ont été vérifiés sans dépendre du dépôt imbriqué source.

## Références communes historiques

Les références communes retirées des projets locaux sont récupérables aux commits et chemins ci-dessous. Les blobs ont été vérifiés par comparaison avec les fichiers concernés; ces références ne sont pas remplacées par les versions courantes.

| Copies locales | Commit complet | Chemin Git historique | Blob |
|---|---|---|---|
| `no-git/specs/captain-control-tower.md`, `existing-repo/specs/captain-control-tower.md` | `7401612718d7f9f29ef0060d5f660b36397b1031` | `specs/captain-control-tower.md` | `0e93ae53ac86d385fe73ac9e2a3c3fc6a3c84e66` |
| Les deux profils Captain | `7401612718d7f9f29ef0060d5f660b36397b1031` | `.github/agents/captain.agent.md` | `7cda64bbcaeeaacf3b0fa1091f37681cfe242d37` |
| Les deux profils Control Tower | `7401612718d7f9f29ef0060d5f660b36397b1031` | `.github/agents/control-tower.agent.md` | `b37512bf086899963c8065f985bdb10c2598e818` |
| `no-git/.gitignore` | `7401612718d7f9f29ef0060d5f660b36397b1031` | `templates/project/.gitignore` | `39c73615f6a0c67e0ccebd29cdd4b5f501fde9c7` |
| `no-git/templates/communication/step-record.md` | `7401612718d7f9f29ef0060d5f660b36397b1031` | `templates/communication/step-record.md` | `dc62ffb102fe7a6b3b8e0f651495916ce1470134` |
| `no-git/templates/communication/to-captain.md` | `7401612718d7f9f29ef0060d5f660b36397b1031` | `templates/communication/to-captain.md` | `b78e1448122dc560139312cb4890bc09b5b568ea` |
| `no-git/templates/communication/to-control-tower.md` | `7401612718d7f9f29ef0060d5f660b36397b1031` | `templates/communication/to-control-tower.md` | `fdea96b3be41816a15782d553c0ab327da855793` |
| Copilot instructions, root `AGENTS.md`, root development rules, and `no-git/templates/project/{AGENTS.md,docs/development-rules.md,.gitignore}` | `66ec900773f57de595a65cfb0e1acc90536770cf` | `.github/copilot-instructions.md`, `AGENTS.md`, `docs/development-rules.md`, `templates/project/AGENTS.md`, `templates/project/docs/development-rules.md`, `templates/project/.gitignore` | Blobs compared directly at these paths |

The divergent `to-captain.md` is the older blob in commit `740161…`; it is not the different version in `66ec900…`. To recover any reference, run `git show <commit>:<historical-path>` in the main repository.

## Références de la matrice

Les neuf fichiers retirés de `decision-matrix-001/references/` ont été comparés aux blobs correspondants du commit `66ec900773f57de595a65cfb0e1acc90536770cf`. Leur chemin historique complet est consigné dans [le manifeste de la matrice](../decision-matrix-001/MANIFEST.md). Les contenus historiques sont consultables avec `git show <commit>:<chemin>`; ne pas utiliser les sources courantes à leur place.

## Documents concernés
### Chemins Git des copies communes

Tous les chemins de copie ci-dessous sont relatifs à `tests/acceptance-fixture/`.

| Copies locales | Commit complet et chemin Git exact vérifié |
|---|---|
| `no-git/specs/captain-control-tower.md`; `existing-repo/specs/captain-control-tower.md` | `7401612718d7f9f29ef0060d5f660b36397b1031:specs/captain-control-tower.md` |
| `no-git/.github/agents/captain.agent.md`; `existing-repo/.github/agents/captain.agent.md` | `7401612718d7f9f29ef0060d5f660b36397b1031:.github/agents/captain.agent.md` |
| `no-git/.github/agents/control-tower.agent.md`; `existing-repo/.github/agents/control-tower.agent.md` | `7401612718d7f9f29ef0060d5f660b36397b1031:.github/agents/control-tower.agent.md` |
| `no-git/.github/copilot-instructions.md`; `existing-repo/.github/copilot-instructions.md` | `66ec900773f57de595a65cfb0e1acc90536770cf:.github/copilot-instructions.md` |
| `no-git/AGENTS.md`; `existing-repo/AGENTS.md` | `66ec900773f57de595a65cfb0e1acc90536770cf:AGENTS.md` |
| `no-git/docs/development-rules.md`; `existing-repo/docs/development-rules.md` | `66ec900773f57de595a65cfb0e1acc90536770cf:docs/development-rules.md` |
| `no-git/.gitignore` | `7401612718d7f9f29ef0060d5f660b36397b1031:templates/project/.gitignore` |
| `no-git/templates/project/AGENTS.md`; `no-git/templates/project/docs/development-rules.md`; `no-git/templates/project/.gitignore` | `66ec900773f57de595a65cfb0e1acc90536770cf:templates/project/AGENTS.md`; `66ec900773f57de595a65cfb0e1acc90536770cf:templates/project/docs/development-rules.md`; `66ec900773f57de595a65cfb0e1acc90536770cf:templates/project/.gitignore` |
| `no-git/templates/communication/step-record.md`; `no-git/templates/communication/to-captain.md`; `no-git/templates/communication/to-control-tower.md` | `7401612718d7f9f29ef0060d5f660b36397b1031:templates/communication/step-record.md`; `7401612718d7f9f29ef0060d5f660b36397b1031:templates/communication/to-captain.md`; `7401612718d7f9f29ef0060d5f660b36397b1031:templates/communication/to-control-tower.md` |



Les copies communes et les projets complets ne sont pas conservés dans cette archive.