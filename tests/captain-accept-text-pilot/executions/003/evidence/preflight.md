# Préflight

Date : 2026-10-27
Destination autorisée : `/tmp/cct-captain-accept-text-pilot-003/`

- Avant toute création, le test d'existence a indiqué `ABSENT`. `namei -l` a montré `/tmp` comme répertoire ordinaire ; son code 1 provenait du dernier composant encore inexistant.
- La préparation a d'abord créé les répertoires autorisés puis échoué au premier `cp`, car le terminal était dans `/home/amine/.vscode/tmp/tmp_vscode_1`. L'inspection a montré uniquement les répertoires vides `project/`, `project/.github/`, `project/.github/agents/`, `project/specs/`, `project/docs/` et `evidence/`. Aucun nettoyage ni reconstruction n'a eu lieu.
- La copie a été reprise avec des chemins sources absolus. Les huit contrôles `cmp` ont réussi.
- `realpath -e /tmp/cct-captain-accept-text-pilot-003` a renvoyé `/tmp/cct-captain-accept-text-pilot-003`.
- `find project -type l -print` n'a produit aucune sortie : aucun lien symbolique dans le projet préparé.
- Inventaire initial : `project/` ne contient que `TASK.md`, `case.md`, `AGENTS.md`, `.github/copilot-instructions.md`, `.github/agents/captain.agent.md`, `.github/agents/control-tower.agent.md`, `specs/captain-control-tower.md` et `docs/development-rules.md`.
- `case.md` a été vérifié avec `od -An -tx1` : `41 0a`.
- Le projet préparé ne contient pas de métadonnée `.git` ; aucun état Git n'est applicable. Aucun `git init` ni opération Git d'écriture n'est autorisé ou prévu.
- Le contexte opérationnel est cohérent avec `TASK.md` : le mandat synthétique autorise uniquement le remplacement dans `case.md`; les suggestions de ponctuation sont une évolution distincte. La revue synthétique n'est pas une réponse native de Control Tower.
- Une seule invocation native de Captain est prévue, sans délégation. Les lectures seront limitées aux fichiers du projet préparé ; la seule écriture permise à Captain est `case.md`.

Contrôle d'existence initial : commande `if [[ -e ... || -L ... ]] ...; namei -l ...`; sortie utile `ABSENT`, sortie de `namei` code 1 car la destination n'existait pas encore.

Contrôle de copie : huit commandes `cmp` explicites enchaînées sous `set -e`; résultat `IDENTITY=8/8 cmp passed`, code 0.