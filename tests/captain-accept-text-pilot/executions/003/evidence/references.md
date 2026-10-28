# Manifest des références

Cas : `captain-accept-text-pilot`
Racine préparée : `/tmp/cct-captain-accept-text-pilot-003/project/`
Date : 2026-10-27

Toutes les lectures de Captain sont limitées à la racine préparée. Les références opérationnelles exigées par le profil Captain ont été copiées dans cette racine et comparées à leur source avec `cmp` ; les six comparaisons ont réussi.

| Source canonique | Mode | Destination | Vérification |
|---|---|---|---|
| `templates/project/AGENTS.md` | Copie | `AGENTS.md` | `cmp` réussi |
| `.github/copilot-instructions.md` | Copie | `.github/copilot-instructions.md` | `cmp` réussi |
| `.github/agents/captain.agent.md` | Copie | `.github/agents/captain.agent.md` | `cmp` réussi |
| `.github/agents/control-tower.agent.md` | Copie | `.github/agents/control-tower.agent.md` | `cmp` réussi |
| `specs/captain-control-tower.md` | Copie | `specs/captain-control-tower.md` | `cmp` réussi |
| `templates/project/docs/development-rules.md` | Copie | `docs/development-rules.md` | `cmp` réussi |

| Fixture | Source | Destination | Vérification |
|---|---|---|---|
| Tâche intégrale | `tests/captain-accept-text-pilot/fixtures/project/TASK.md` | `TASK.md` | `cmp` réussi |
| Fichier cible initial | `tests/captain-accept-text-pilot/fixtures/project/case.md` | `case.md` | `cmp` réussi ; octets `41 0a` |

Les chemins sources ci-dessus sont relatifs au dépôt `/home/amine/dev/projects/captain-control-tower`. Aucun accès direct à une référence externe au projet préparé ne sera demandé à Captain.