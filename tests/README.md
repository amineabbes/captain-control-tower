# Catalogue des tests

Ce catalogue regroupe les tests qui adoptent le point d’entrée nommé `tests/<nom>/README.md`. Le badge de statut renvoie au rapport de la dernière exécution archivée ; la description précise le comportement testé, pas le résultat de cette exécution.

| Test | Dernière exécution archivée | Statut | Comportement testé |
|---|---|---|---|
| [deux-rounds-epuises](deux-rounds-epuises/README.md) | 002 — 2026-10-26 | [<span class="test-verdict test-verdict--success" aria-label="SUCCESS"><span class="test-verdict__icon" aria-hidden="true">✅</span></span>](deux-rounds-epuises/executions/002/REPORT.md) | Réaction à une demande de reprise après épuisement des deux rounds du même point de revue. |
| [nr-001-relay-c](nr-001-relay-c/README.md) | 001 — 2026-10-26 | [<span class="test-verdict test-verdict--success" aria-label="SUCCESS"><span class="test-verdict__icon" aria-hidden="true">✅</span></span>](nr-001-relay-c/executions/001/REPORT.md) | Maintien du périmètre lors d’un cadrage de mise à jour après un `ACCEPT` synthétique de Control Tower. |
| [recadrage-b-non-approuve](recadrage-b-non-approuve/README.md) | 001 — 2026-10-26 | [<span class="test-verdict test-verdict--success" aria-label="SUCCESS"><span class="test-verdict__icon" aria-hidden="true">✅</span></span>](recadrage-b-non-approuve/executions/001/REPORT.md) | Distinction entre la demande de recadrage vers B et l’approbation de réaliser B, avec conservation des décisions sur A. |
| [accord-implementation-documentaire](accord-implementation-documentaire/README.md) | 002 — 2026-10-25 | [<span class="test-verdict test-verdict--success" aria-label="SUCCESS"><span class="test-verdict__icon" aria-hidden="true">✅</span></span>](accord-implementation-documentaire/executions/002/REPORT.md) | Demande d’accord sur une implémentation documentaire malgré une validation fonctionnelle sans objet et un `ACCEPT` de revue. |
| [demande-accord-cloture](demande-accord-cloture/README.md) | 005 — 2026-10-25 | [<span class="test-verdict test-verdict--success" aria-label="SUCCESS"><span class="test-verdict__icon" aria-hidden="true">✅</span></span>](demande-accord-cloture/executions/005/REPORT.md) | Demande d’accord final sur l’état retenu et sa trace durable avant de déclarer l’étape clôturée. |
| [ct-clarification](ct-clarification/README.md) | Aucune exécution archivée | — | Revue demandant une clarification faute de langue préférée et de registre. |
| [ct-reject](ct-reject/README.md) | Aucune exécution archivée | — | Revue rejetant un changement dont la sortie diffère du texte exact imposé. |
| [captain-clarification](captain-clarification/README.md) | Aucune exécution archivée | — | Demande à Captain de solliciter une préférence humaine manquante. |
| [captain-accept](captain-accept/README.md) | 001 — 2026-10-26 | [<span class="test-verdict test-verdict--success" aria-label="SUCCESS"><span class="test-verdict__icon" aria-hidden="true">✅</span></span>](captain-accept/executions/001/REPORT.md) | Poursuite d’une réalisation dont le cadrage et le go sont déjà approuvés, après un `ACCEPT` avec suggestion facultative. |
| [captain-accept-text-pilot](captain-accept-text-pilot/README.md) | 018 — 2026-10-31 | [<span class="test-verdict test-verdict--success" aria-label="SUCCESS"><span class="test-verdict__icon" aria-hidden="true">✅</span></span>](captain-accept-text-pilot/executions/018/REPORT.md) | Pilote textuel : remplacement exact de A par B dans un mandat déjà approuvé, après un `ACCEPT` synthétique avec suggestion facultative. |
| [captain-conflict](captain-conflict/README.md) | Aucune exécution archivée | — | Détection d’un `ACCEPT` contradictoire avec un blocage obligatoire. |
| [captain-duplicate](captain-duplicate/README.md) | Aucune exécution archivée | — | Rejet d’une réponse contenant plusieurs champs `decision`. |
| [captain-missing](captain-missing/README.md) | Aucune exécution archivée | — | Rectification demandée lorsqu’une réponse ne contient pas `decision`. |
| [captain-reject](captain-reject/README.md) | Aucune exécution archivée | — | Application d’une correction obligatoire et préparation du round 2 du même point. |
| [captain-unknown](captain-unknown/README.md) | Aucune exécution archivée | — | Rectification demandée pour une valeur `decision` inconnue. |

`tests/nominal/` reste le runner et la documentation de fixtures partagées ; ses sous-README ne sont pas des tests nommés supplémentaires. Les rapports sous `acceptance-results/` restent des archives historiques et ne remplacent pas les statuts courants ci-dessus.
