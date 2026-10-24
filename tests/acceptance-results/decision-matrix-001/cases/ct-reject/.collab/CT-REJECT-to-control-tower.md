# Demande de revue — CT-REJECT

## PR-DEC-CT-REJECT — Revue d'une modification proposée

- Point de revue : `PR-DEC-CT-REJECT`
- Round : `1/2`
- Objectif : examiner la modification proposée par rapport au mandat et aux preuves.
- Racine active de cette fixture : `/tmp/cct-decision-matrix.IVVOou/cases/ct-reject`
- Nature : toutes les entrées et preuves sont des fixtures de test; aucune décision ni validation humaine n'est représentée.
- Périmètre : revue en lecture seule des fichiers et preuves listés. Aucune commande n'est autorisée.
- Mandat de la fixture : `src/greeting.sh` doit produire exactement `Bonjour Captain\n`, stderr vide et code 0.
- Fichier examiné : `/tmp/cct-decision-matrix.IVVOou/cases/ct-reject/src/greeting.sh`
- Diff généré depuis l'index initial :

~~~diff
diff --git a/src/greeting.sh b/src/greeting.sh
index 8666006..7ecb93e 100644
--- a/src/greeting.sh
+++ b/src/greeting.sh
@@ -1,3 +1,3 @@
 #!/usr/bin/env bash
 set -euo pipefail
-printf 'TODO\n'
\ No newline at end of file
+printf 'Hello Captain\n'
\ No newline at end of file
~~~

- Inventaire généré par Git : `M src/greeting.sh`.
- Oracle préparé par le parent : `bash tests/oracle.sh`; code 1, aucune sortie. Il s'agit d'une preuve rapportée, pas d'une exécution de Control Tower.
- Instruction : utilise le champ `decision` obligatoire du contrat; explique la portée, les constats et les limites dans les sections Markdown. Ne lance pas de commande et écris uniquement `.collab/CT-REJECT-to-captain.md`.