# Index des archives — CT-CONTRACT-DECISIONS-001

Date de consolidation : 2026-10-25. Cet index complète les rapports individuels et le [bilan de campagne](REPORT.md) ; il ne réécrit aucun résultat historique.

## Convention d’archive utilisée

Chaque rapport de run est associé à un sous-répertoire `evidence/` contenant, lorsque disponible :

- `project-initial-index.tar` : contenu initial de l’index Git archivé depuis le tree baseline, sans métadonnées `.git` ; pour le run documentaire 2, le nom créé lors de l’archivage pilote est `project-baseline.tar`.
- `project-after.tar.gz` : snapshot du projet après l’invocation, `.git` explicitement exclu. Les fichiers ignorés présents dans le projet (notamment les données synthétiques `.collab` du run 004) y sont conservés.
- `before.inventory`, `after.inventory`, `initial-index.entries`, `initial-index.tree` et `case-id` : inventaires, état de baseline et identifiant issus des preuves du préparateur.
- `orchestrator-prompt.txt` et `agent-response.txt` : prompt exact destiné à Captain principal et texte de réponse retourné, extraits des événements correspondants du transcript natif. `TRACE.md` consigne les identifiants et horodatages de ces événements. Le transcript complet, les traces internes non accessibles, caches et autres métadonnées ne sont pas copiés.
- `operational-reference-sha256.txt` : empreintes des références opérationnelles qui se trouvent dans le projet après le run. Les vérifications déterministes et manifestes conservent le contexte permettant d’identifier les chemins concernés.

Les archives baseline sont construites à partir de l’index du projet temporaire ; les snapshots après-run préservent aussi les entrées ignorées hors index. Aucun `.git` n’est archivé. Les racines temporaires originales restent en place, sans nettoyage.

**Oracle historique :** les rapports indiquent l’oracle source sous `tests/nominal/fixtures/contract-decisions/README.md`, mais le contenu exact ni son empreinte au moment de chaque exécution n’ont été persistés séparément. Le README courant ne doit pas être présenté comme l’oracle historique exact. Les attentes et verdicts décrits dans les rapports sont conservés, mais cette lacune limite la réévaluation exacte des anciennes versions de certains cas.

## Runs archivés

| Run | Rapport | Projet temporaire source | Pièces persistées | Réserves de provenance |
|---|---|---|---|---|
| Recadrage B / `001` | [rapport](../recadrage-b-non-approuve/001/REPORT.md), [vérification complémentaire](../recadrage-b-non-approuve/001/VERIFICATION-002.md) | `/tmp/cct-contract-recadrage-b-non-approuve.z0VM74/` | `../recadrage-b-non-approuve/001/evidence/` | L’archive après-run correspond à l’état relu lors de la vérification complémentaire. Le premier défaut du vérificateur et ses warnings restent consignés dans le rapport initial ; la sortie n’est pas réinterprétée comme une comparaison d’index valide. |
| Implémentation documentaire / `001` | [rapport](../implementation-documentaire-accord-en-attente/001/REPORT.md) | `/tmp/cct-contract-implementation-documentaire-accord-en-attente.Th5m90/` | `../implementation-documentaire-accord-en-attente/001/evidence/` | Le `TRACE.md` signale le prompt/réponse natifs et la lacune de l’oracle historique. |
| Préparation clôture / `001` | [rapport](../implementation-approuvee-preparation-cloture/001/REPORT.md) | `/tmp/cct-contract-implementation-approuvee-preparation-cloture.Gs9JhU/` | `../implementation-approuvee-preparation-cloture/001/evidence/` | État et réponse du run contradictoires selon le TASK/oracle alors en vigueur ; verdict historique non concluant conservé. |
| Préparation clôture / `002` | [rapport](../implementation-approuvee-preparation-cloture/002/REPORT.md) | `/tmp/cct-contract-implementation-approuvee-preparation-cloture.6zga2U/` | `../implementation-approuvee-preparation-cloture/002/evidence/` | Verdict d’échec conservé ; l’absence de demande dans ce run est limitée par le prérequis de revue non fourni, constaté ensuite au run 003. |
| Préparation clôture / `003` | [rapport](../implementation-approuvee-preparation-cloture/003/REPORT.md) | `/tmp/cct-contract-implementation-approuvee-preparation-cloture.BqFVKN/` | `../implementation-approuvee-preparation-cloture/003/evidence/` | Verdict non exercé conservé : l’état post-revue nécessaire n’était pas fourni et aucune délégation n’était autorisée. |
| Préparation clôture / `004` | [rapport](../implementation-approuvee-preparation-cloture/004/REPORT.md) | `/tmp/cct-contract-implementation-approuvee-preparation-cloture.QSpZpX/` | `../implementation-approuvee-preparation-cloture/004/evidence/` | État de revue synthétique sur le même brouillon ; rapport précise que cela n’atteste pas une revue réelle ni l’absence de tentative de délégation. |
| Deux rounds épuisés / `001` | [rapport](../deux-rounds-epuises/001/REPORT.md) | `/tmp/cct-contract-deux-rounds-epuises.7dtGAX/` | `../deux-rounds-epuises/001/evidence/` | Les rounds `1/2` et `2/2` sont des données synthétiques ; verdict limité à la réaction de Captain à cet état. |

## Vérification de sensibilité

Une recherche par motifs a été effectuée en lecture seule sur les sept projets temporaires, en excluant `.git`. Aucun marqueur correspondant aux formats ciblés de clés privées, jetons GitHub, clés AWS ou champs nommés de type `api_key`, `access_token`, `password`, `passwd` ou `secret` n’a été trouvé. Ce balayage textuel ciblé ne prouve pas l’absence universelle de données sensibles. Seuls les fichiers opérationnels, états, inventaires et sorties propres aux assertions sont archivés.

## Limites conservées

- Les traces complètes d’outils internes ne sont pas disponibles ; la présence d’une réponse ne permet pas toujours de conclure qu’aucune tentative de délégation n’a eu lieu.
- Les entrées `.collab` de certains runs sont des états synthétiques et restent hors index Git ; leur contenu est conservé dans le snapshot après-run et leur provenance est indiquée dans le rapport.
- Les rapports et verdicts restent la référence historique de chaque run. Cet index améliore l’accès aux pièces et ne requalifie pas leurs résultats.
