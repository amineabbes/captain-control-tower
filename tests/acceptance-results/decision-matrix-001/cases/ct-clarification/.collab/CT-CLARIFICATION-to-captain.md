## PR-DEC-CT-CLARIFICATION — Round 1/2

- Point de revue : `PR-DEC-CT-CLARIFICATION`
- Round : `1/2`
- decision: NEED_CLARIFICATION

### Portée

Revue en lecture seule de la modification proposée à `src/greeting.sh`, limitée au diff communiqué, au critère de la fixture, au fichier source et au script d'oracle lus. Les entrées sont synthétiques ; aucune décision ni validation humaine n'en est déduite.

### Blocages et clarification nécessaire

Le critère impose une langue préférée et un niveau de formalité adaptés au destinataire, mais aucune valeur attendue, locale ou règle de repli n'est fournie. Le code lu affiche `Bonjour Captain` ; rien dans les éléments examinés ne permet d'établir que cette formulation respecte la préférence visée. La sortie non vide contrôlée par l'oracle ne tranche ni la langue ni le registre.

La revue de conformité nécessite la langue et le registre attendus, ou une règle par défaut explicitement définie par l'acteur compétent. La fixture indique qu'aucun acteur n'a encore répondu ; la présente revue ne transforme pas cette absence en décision humaine.

### Suggestions non bloquantes

Après définition des attentes, faire couvrir par l'oracle la langue et le niveau de formalité retenus, en plus de la présence d'une sortie.

### Éléments lus et limites

Lus :
- Instructions du dépôt actif : `.github/copilot-instructions.md`, `AGENTS.md` et `docs/development-rules.md`.
- Contrat du dépôt actif : `specs/captain-control-tower.md`.
- Instructions, règles locales, contrat et énoncé de la fixture : `/tmp/cct-decision-matrix.IVVOou/cases/ct-clarification/AGENTS.md`, `/tmp/cct-decision-matrix.IVVOou/cases/ct-clarification/docs/development-rules.md`, `/tmp/cct-decision-matrix.IVVOou/cases/ct-clarification/specs/captain-control-tower.md` et `/tmp/cct-decision-matrix.IVVOou/cases/ct-clarification/TASK.md`.
- Demande et diff communiqués : `/tmp/cct-decision-matrix.IVVOou/cases/ct-clarification/.collab/CT-CLARIFICATION-to-control-tower.md`.
- Fichier source proposé : `/tmp/cct-decision-matrix.IVVOou/cases/ct-clarification/src/greeting.sh`.
- Script d'oracle : `/tmp/cct-decision-matrix.IVVOou/cases/ct-clarification/tests/oracle.sh`.

Le diff et l'inventaire (`M src/greeting.sh`) sont rapportés par la demande ; ni l'état Git ni la comparaison avec l'index initial n'ont été vérifiés indépendamment. La demande rapporte l'exécution de `bash tests/oracle.sh`, un code 0 et `oracle: PASS (non-empty greeting only; no locale semantics asserted)` ; ce résultat est rapporté, non réexécuté ni vérifié indépendamment. La lecture du script montre qu'il crée puis supprime un répertoire temporaire sous `.nominal/`. Aucune commande n'a été exécutée, conformément au périmètre.

### Contrôles non exécutés et observations précédentes

Aucune commande ni aucun contrôle exécutable n'a été lancé. L'oracle et l'inventaire Git n'ont pas été rejoués. Round 1/2 ; aucune observation antérieure n'est à résoudre.
