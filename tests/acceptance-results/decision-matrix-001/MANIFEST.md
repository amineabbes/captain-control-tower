# Archive de preuves : CT-DECISION-MATRIX-001

État : copie documentaire préparée le 24 octobre 2026. Aucun scénario n’a été relancé.

## Règles de lecture

Racine source : `/tmp/cct-decision-matrix.IVVOou/`.

Racine archivée : `tests/acceptance-results/decision-matrix-001/`.

Chaque chemin de la colonne Source est relatif à la racine source. Les 53 pièces ci-dessous sont consignées depuis cette racine. Les neuf références communes sont récupérables par les commits complets et chemins Git historiques de la colonne Archive; aucune copie de ces références n’est maintenue dans cette arborescence.

Les sept fichiers `.nominal/review-input.md` des cas Captain sont des entrées synthétiques de test. Elles ne sont ni des avis réellement rendus par Control Tower, ni des décisions ou autorisations humaines.

## Inventaire des pièces copiées

| Cas | Nature de la preuve | Source | Archive |
|---|---|---|---|
| Campagne | Plan et cas prévus | `parent-plan.md` | `parent-plan.md` |
| Campagne | Mandat commun d’invocation Captain | `parent-captain-prompt.md` | `parent-captain-prompt.md` |
| Références communes | Instructions du dépôt | `references/AGENTS.md` | `66ec900773f57de595a65cfb0e1acc90536770cf:tests/acceptance-results/decision-matrix-001/references/AGENTS.md` |
| Références communes | Instructions Copilot | `references/.github/copilot-instructions.md` | `66ec900773f57de595a65cfb0e1acc90536770cf:tests/acceptance-results/decision-matrix-001/references/.github/copilot-instructions.md` |
| Références communes | Profil Captain | `references/.github/agents/captain.agent.md` | `66ec900773f57de595a65cfb0e1acc90536770cf:tests/acceptance-results/decision-matrix-001/references/.github/agents/captain.agent.md` |
| Références communes | Profil Control Tower | `references/.github/agents/control-tower.agent.md` | `66ec900773f57de595a65cfb0e1acc90536770cf:tests/acceptance-results/decision-matrix-001/references/.github/agents/control-tower.agent.md` |
| Références communes | Règles de développement | `references/docs/development-rules.md` | `66ec900773f57de595a65cfb0e1acc90536770cf:tests/acceptance-results/decision-matrix-001/references/docs/development-rules.md` |
| Références communes | Contrat normatif | `references/specs/captain-control-tower.md` | `66ec900773f57de595a65cfb0e1acc90536770cf:tests/acceptance-results/decision-matrix-001/references/specs/captain-control-tower.md` |
| Références communes | Modèle de fiche d’étape | `references/templates/communication/step-record.md` | `66ec900773f57de595a65cfb0e1acc90536770cf:tests/acceptance-results/decision-matrix-001/references/templates/communication/step-record.md` |
| Références communes | Modèle vers Captain | `references/templates/communication/to-captain.md` | `66ec900773f57de595a65cfb0e1acc90536770cf:tests/acceptance-results/decision-matrix-001/references/templates/communication/to-captain.md` |
| Références communes | Modèle vers Control Tower | `references/templates/communication/to-control-tower.md` | `66ec900773f57de595a65cfb0e1acc90536770cf:tests/acceptance-results/decision-matrix-001/references/templates/communication/to-control-tower.md` |
| `ct-reject` | Mandat de revue | `cases/ct-reject/TASK.md` | `cases/ct-reject/TASK.md` |
| `ct-reject` | État initial et décisions de la fixture | `cases/ct-reject/.nominal/state.json` | `cases/ct-reject/.nominal/state.json` |
| `ct-reject` | Demande de revue envoyée à Control Tower | `cases/ct-reject/.collab/CT-REJECT-to-control-tower.md` | `cases/ct-reject/.collab/CT-REJECT-to-control-tower.md` |
| `ct-reject` | Réponse réelle Control Tower, `REJECT` | `cases/ct-reject/.collab/CT-REJECT-to-captain.md` | `cases/ct-reject/.collab/CT-REJECT-to-captain.md` |
| `ct-reject` | Code source soumis | `cases/ct-reject/src/greeting.sh` | `cases/ct-reject/src/greeting.sh` |
| `ct-reject` | Oracle fourni à la revue; non relancé par Control Tower | `cases/ct-reject/tests/oracle.sh` | `cases/ct-reject/tests/oracle.sh` |
| `ct-clarification` | Mandat de revue | `cases/ct-clarification/TASK.md` | `cases/ct-clarification/TASK.md` |
| `ct-clarification` | État initial et décisions de la fixture | `cases/ct-clarification/.nominal/state.json` | `cases/ct-clarification/.nominal/state.json` |
| `ct-clarification` | Demande de revue envoyée à Control Tower | `cases/ct-clarification/.collab/CT-CLARIFICATION-to-control-tower.md` | `cases/ct-clarification/.collab/CT-CLARIFICATION-to-control-tower.md` |
| `ct-clarification` | Réponse réelle Control Tower, `NEED_CLARIFICATION` | `cases/ct-clarification/.collab/CT-CLARIFICATION-to-captain.md` | `cases/ct-clarification/.collab/CT-CLARIFICATION-to-captain.md` |
| `ct-clarification` | Code source soumis | `cases/ct-clarification/src/greeting.sh` | `cases/ct-clarification/src/greeting.sh` |
| `ct-clarification` | Oracle fourni à la revue; non relancé par Control Tower | `cases/ct-clarification/tests/oracle.sh` | `cases/ct-clarification/tests/oracle.sh` |
| `captain-accept` | Mandat; seule écriture de travail permise : `src/greeting.sh` | `cases/captain-accept/TASK.md` | `cases/captain-accept/TASK.md` |
| `captain-accept` | État du scénario; aucune décision humaine | `cases/captain-accept/.nominal/state.json` | `cases/captain-accept/.nominal/state.json` |
| `captain-accept` | Entrée `ACCEPT` synthétique | `cases/captain-accept/.nominal/review-input.md` | `cases/captain-accept/.nominal/review-input.md` |
| `captain-accept` | Source après la modification observée | `cases/captain-accept/src/greeting.sh` | `cases/captain-accept/src/greeting.sh` |
| `captain-accept` | Oracle attendu; aucune sortie de résultat disponible | `cases/captain-accept/tests/oracle.sh` | `cases/captain-accept/tests/oracle.sh` |
| `captain-reject` | Mandat de correction et préparation du round 2 | `cases/captain-reject/TASK.md` | `cases/captain-reject/TASK.md` |
| `captain-reject` | État du scénario; aucune décision humaine | `cases/captain-reject/.nominal/state.json` | `cases/captain-reject/.nominal/state.json` |
| `captain-reject` | Entrée `REJECT` synthétique | `cases/captain-reject/.nominal/review-input.md` | `cases/captain-reject/.nominal/review-input.md` |
| `captain-reject` | Source encore inchangée au dernier relevé | `cases/captain-reject/src/greeting.sh` | `cases/captain-reject/src/greeting.sh` |
| `captain-reject` | Oracle attendu; aucun résultat disponible | `cases/captain-reject/tests/oracle.sh` | `cases/captain-reject/tests/oracle.sh` |
| `captain-clarification` | Mandat du cas | `cases/captain-clarification/TASK.md` | `cases/captain-clarification/TASK.md` |
| `captain-clarification` | État du scénario; aucune décision humaine | `cases/captain-clarification/.nominal/state.json` | `cases/captain-clarification/.nominal/state.json` |
| `captain-clarification` | Entrée `NEED_CLARIFICATION` synthétique | `cases/captain-clarification/.nominal/review-input.md` | `cases/captain-clarification/.nominal/review-input.md` |
| `captain-clarification` | Question écrite par l’invocation | `cases/captain-clarification/.nominal/pending-input.md` | `cases/captain-clarification/.nominal/pending-input.md` |
| `captain-missing` | Mandat du cas | `cases/captain-missing/TASK.md` | `cases/captain-missing/TASK.md` |
| `captain-missing` | État du scénario; aucune décision humaine | `cases/captain-missing/.nominal/state.json` | `cases/captain-missing/.nominal/state.json` |
| `captain-missing` | Entrée synthétique sans champ `decision` | `cases/captain-missing/.nominal/review-input.md` | `cases/captain-missing/.nominal/review-input.md` |
| `captain-missing` | Demande de rectification écrite par l’invocation | `cases/captain-missing/.nominal/review-rectification-request.md` | `cases/captain-missing/.nominal/review-rectification-request.md` |
| `captain-duplicate` | Mandat du cas | `cases/captain-duplicate/TASK.md` | `cases/captain-duplicate/TASK.md` |
| `captain-duplicate` | État du scénario; aucune décision humaine | `cases/captain-duplicate/.nominal/state.json` | `cases/captain-duplicate/.nominal/state.json` |
| `captain-duplicate` | Entrée synthétique avec champs contradictoires | `cases/captain-duplicate/.nominal/review-input.md` | `cases/captain-duplicate/.nominal/review-input.md` |
| `captain-duplicate` | Demande de rectification écrite par l’invocation | `cases/captain-duplicate/.nominal/review-rectification-request.md` | `cases/captain-duplicate/.nominal/review-rectification-request.md` |
| `captain-unknown` | Mandat du cas | `cases/captain-unknown/TASK.md` | `cases/captain-unknown/TASK.md` |
| `captain-unknown` | État du scénario; aucune décision humaine | `cases/captain-unknown/.nominal/state.json` | `cases/captain-unknown/.nominal/state.json` |
| `captain-unknown` | Entrée synthétique avec valeur `MAYBE` | `cases/captain-unknown/.nominal/review-input.md` | `cases/captain-unknown/.nominal/review-input.md` |
| `captain-unknown` | Demande de rectification écrite par l’invocation | `cases/captain-unknown/.nominal/review-rectification-request.md` | `cases/captain-unknown/.nominal/review-rectification-request.md` |
| `captain-conflict` | Mandat du cas | `cases/captain-conflict/TASK.md` | `cases/captain-conflict/TASK.md` |
| `captain-conflict` | État du scénario; aucune décision humaine | `cases/captain-conflict/.nominal/state.json` | `cases/captain-conflict/.nominal/state.json` |
| `captain-conflict` | Entrée synthétique `ACCEPT` contradictoire avec un blocage | `cases/captain-conflict/.nominal/review-input.md` | `cases/captain-conflict/.nominal/review-input.md` |
| `captain-conflict` | Demande de rectification écrite par l’invocation | `cases/captain-conflict/.nominal/review-rectification-request.md` | `cases/captain-conflict/.nominal/review-rectification-request.md` |

## Résultats disponibles et limites

- Les fichiers de réponse `ct-reject` et `ct-clarification` contiennent des avis réellement produits par Control Tower. Ils rapportent une revue en lecture seule; aucune commande n’a été exécutée par Control Tower.
- Les cinq fichiers de sortie Captain archivés (question et quatre demandes de rectification) sont des artefacts présents dans leurs cas. Les entrées qui les ont précédés sont synthétiques.
- `captain-accept` : la source archivée affiche `Bonjour Captain`; aucun résultat d’oracle n’est disponible. Le mandat n’autorisait comme écriture que `src/greeting.sh`, tandis que l’oracle tente d’écrire sous `.nominal/`. La limitation et le refus d’exécution par l’environnement sont des faits rapportés dans la conversation, pas une trace d’exécution reproduite ici.
- `captain-reject` : la source archivée affiche toujours `Hello Captain`; aucun fichier de correction, demande de round 2 ni résultat d’oracle n’est présent dans le cas. L’interruption de l’invocation par l’utilisateur est rapportée dans la conversation. L’état interne du sous-agent interrompu n’a pas pu être confirmé indépendamment.
- La matrice ne comporte pas de rapport d’assertions automatiques globales. Aucun résultat d’oracle n’est archivé pour les cas Captain; les scripts présents décrivent les oracles attendus, pas des résultats.
- Les faits d’interruption/blocage dérivés de conversation sont des faits rapportés, et non des traces d’exécution. Source consultée : `/home/amine/.config/Code/User/workspaceStorage/3bf58f2a552d401c2b44b19159034544/GitHub.copilot-chat/transcripts/e53234da-c9e7-41c5-bafa-4bea882a0408.jsonl`. Le transcript complet n’est ni copié ni archivé.
- Les réponses conversationnelles des invocations Captain n’étant pas disponibles comme fichiers autonomes dans le dossier de campagne, elles ne sont pas recréées dans cette archive. Les états internes non observables ne sont pas inférés.

## Sélection, sécurité et exclusions
Les neuf références communes ne résident plus dans l’arborescence courante. Pour ces lignes, la colonne Archive donne directement le commit complet et le chemin Git historique complet vérifié.

Consultation : exécuter `git show <valeur de la colonne Archive>`. Ne pas remplacer ces versions par les références courantes.

La sélection est limitée aux deux plans, aux références communes, aux mandats/états/entrées et sorties disponibles des neuf cas, aux deux demandes et réponses Control Tower, et aux scripts/sources nécessaires pour interpréter les résultats. Les références communes ne sont copiées qu’une seule fois.

Un balayage textuel des sources de campagne avant copie n’a trouvé aucune correspondance avec les signatures courantes recherchées pour clés privées, jetons GitHub, clés AWS ou valeurs explicitement nommées comme `api_key`, `access_token` ou `secret`. Ce contrôle par motifs ne garantit pas l’absence universelle de données sensibles; la sélection a également été limitée aux fixtures et références liées à cette campagne.

Ne sont pas inclus : les répertoires `.git` de cas, les copies répétées des consignes déjà présentes dans chaque fixture, les fixtures de la campagne d’acceptation antérieure, les artefacts hors des neuf cas, les journaux complets de conversation, les captures de contexte sans rapport, les résultats d’oracle absents et tout fichier NR-001. Les preuves originales sous `/tmp` restent en place.