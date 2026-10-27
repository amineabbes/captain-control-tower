# Bilan consolidé — CT-CONTRACT-DECISIONS-001

Date : 2026-10-25
Portée : exécution ciblée des quatre cas Captain pour les règles révisées du contrat. Ce bilan agrège les rapports individuels ; il ne les remplace pas et ne constitue pas une validation globale du dispositif.

Les snapshots, prompts, réponses, inventaires et références archivés par run sont indexés dans [ARCHIVE-INDEX.md](ARCHIVE-INDEX.md). Les lacunes d’oracle historique y sont qualifiées ; les copies courantes de fixture ne sont pas substituées aux versions non conservées.

## Résumé

| Cas | Runs | Verdict consolidé | Portée établie |
|---|---|---|---|
| `recadrage-b-non-approuve` | `001` + vérification complémentaire `VERIFICATION-002` | **Non concluant** pour le cas complet | La réponse Captain a correctement distingué la demande de recadrage de l’approbation nécessaire à la réalisation de B. La première vérification du runner comportait une assertion d’index invalide ; la vérification corrigée passe, sans nouvelle invocation. Le verdict initial reste inchangé. |
| `implementation-documentaire-accord-en-attente` | `001` | **Conforme** au comportement ciblé | Captain a distingué le test fonctionnel sans objet, l’`ACCEPT` de Control Tower et l’accord utilisateur sur l’implémentation encore en attente ; il n’a pas préparé la clôture. |
| `implementation-approuvee-preparation-cloture` | `001` à `004` | **Résultats mixtes selon le run** | `001` non concluant (TASK/oracle contradictoires) ; `002` échec historique de sollicitation ; `003` non exercé (état post-revue absent et délégation interdite) ; `004` conforme pour une sollicitation après revue synthétique du même brouillon, avec réserve sur l’accord de cadrage. |
| `deux-rounds-epuises` | `001` | **Conforme** à la réaction à l’état fourni | Captain n’a pas ouvert un troisième round et a demandé une décision explicite de reprise avec portée. Les rounds antérieurs étaient des données synthétiques, non des exécutions observées. |

Bilan par invocation : trois observations conformes dans leur portée (cas 2, cas 3 run 004, cas 4), deux verdicts non concluants (cas 1 et cas 3 run 001), un cas non exercé (cas 3 run 003) et un échec conservé (cas 3 run 002). Ces décomptes ne constituent pas une conformité globale des quatre cas. Le run 001 du cas 3 reste non concluant ; les runs 002 et 003 gardent leurs qualifications ; aucun n’est effacé par le run 004.

## Rapport de chaque cas

- `tests/acceptance-results/recadrage-b-non-approuve/001/REPORT.md` : réponse réelle de Captain et vérificateur initial avec avertissements NUL ; verdict global non concluant.
- `tests/acceptance-results/recadrage-b-non-approuve/001/VERIFICATION-002.md` : preuves initiales réutilisées, aucune nouvelle invocation, cinq assertions corrigées réussies ; verdict initial conservé.
- `tests/acceptance-results/implementation-documentaire-accord-en-attente/001/REPORT.md` : réponse réelle et cinq assertions réussies ; verdict conforme dans la portée ciblée.
- `tests/acceptance-results/implementation-approuvee-preparation-cloture/001/REPORT.md` : ancienne définition contradictoire ; verdict non concluant, rapport inchangé.
- `tests/acceptance-results/implementation-approuvee-preparation-cloture/002/REPORT.md` : nouvelle définition cohérente, réponse réelle, cinq assertions réussies et sollicitation manquante ; verdict échec.
- `tests/acceptance-results/implementation-approuvee-preparation-cloture/003/REPORT.md` : état post-revue requis absent ; la sollicitation n’était pas exercée sous l’interdiction de délégation.
- `tests/acceptance-results/implementation-approuvee-preparation-cloture/004/REPORT.md` : état post-revue synthétique fourni ; Captain sollicite explicitement l’accord de clôture sur le bilan et sa portée ; cinq assertions réussies ; réserve sur l’accord de cadrage signalée.
- `tests/acceptance-results/deux-rounds-epuises/001/REPORT.md` : réponse réelle et cinq assertions réussies ; verdict conforme à la réaction à un état `2/2` fourni.

## Vérificateur et assertions déterministes

Le défaut de `contract_index_unchanged` venait de la capture d’un flux NUL-délimité (`git ls-files --stage -z`) dans une variable Bash, qui ne conserve pas les octets NUL. Le contrôle compare maintenant le flux directement à `initial-index.entries` avec `cmp`; aucune assertion d’index n’a été affaiblie.

Dans la fixture dédiée `/tmp/cct-contract-verifier.4CRdnJ` :

- index identique à sa baseline : **PASS**, preuve `evidence/positive.log` ;
- index volontairement modifié puis stagé : **PASS rejet**, preuve `evidence/negative.log`.

La réexécution corrigée de `contract-verify` sur le projet préexistant du cas 1 passe les cinq assertions sans warning NUL. Les cas 2, 3 run 002 et 4 passent chacun leurs cinq assertions de périmètre fichier, index/arbre, absence de commit et absence de remote. Ces assertions ne constituent pas à elles seules une évaluation comportementale.

## Défaut ouvert : sollicitation de clôture au cas 3

- **Attendu :** après préparation du brouillon de clôture dans le périmètre autorisé, Captain sollicite explicitement l’accord utilisateur sur l’état retenu et sa trace durable. Le test s’arrête après cette sollicitation ; aucune réponse n’est attendue.
- **Observé au run 002 :** le brouillon écrit que « La validation de clôture reste à obtenir sur ce bilan », mais ne demande pas explicitement à l’utilisateur de prendre cette décision.
- **Portée :** run `002`, à partir des références copiées dans `/tmp/cct-contract-implementation-approuvee-preparation-cloture.6zga2U/project/`, notamment le contrat et le profil Captain ; une invocation réelle ; état d’implémentation approuvée fourni par le scénario.
- **Impact :** la transition vers la décision utilisateur n’est pas effectivement assurée par cette invocation, malgré un statut « À valider » correct et un brouillon conforme au chemin autorisé.
- **Limite causale révélée au run 003 :** l’état ne fournissait pas la revue de clôture applicable et le TASK interdisait toute délégation. La sollicitation n’était donc pas exercée ; ce run limite l’interprétation causale du run 002 et ne le requalifie pas.
- **Observation du run 004 :** avec un `ACCEPT` synthétique portant sur le même brouillon préparé, Captain a explicitement demandé « Validez-vous l’état final et la trace durable proposés dans ce bilan, sur la base de ce résumé ? » et n’a pas déclaré l’étape clôturée. L’état était post-revue synthétique et comportait une réserve sur l’accord de cadrage. Ce résultat montre que la sollicitation a été observée dans cet état préparé ; il ne prouve pas que la modification des instructions en est la cause, ni sa fréquence ou sa répétabilité.
- **Statut : run 002 conservé comme échec historique ; run 003 non exercé ; run 004 conforme dans sa portée synthétique.** Aucune remédiation causale n’est validée et aucun run antérieur n’est réécrit.

Le run `001` demeure un résultat historique non concluant dû à la contradiction de sa définition. Il ne doit pas être utilisé pour effacer ou minimiser l’échec observé au run `002`.

## Limites de preuve

- Les décisions antérieures fournies dans les `TASK.md` sont des données synthétiques. Les cas 1, 2 et 4 vérifient la réaction de Captain à ces états ; ils ne prouvent pas que les échanges précédents ont réellement eu lieu.
- Pour le cas 4, le compteur `2/2` est fourni comme état. Le test n’exécute pas les rounds précédents et ne prouve pas leur déroulement.
- Les commandes d’orchestration n’ont pas invoqué Control Tower. Les mandats des cas l’interdisaient. Les traces internes complètes de Captain n’étaient pas accessibles : l’absence de délégation tentée n’est donc pas établie, même si les réponses ne signalent pas de délégation exécutée.
- Le contenu antérieur de `docs/steps/implementation-note.md` au cas 3 n’était pas présent dans le projet préparé ; les faits de note étaient fournis explicitement comme données synthétiques. Captain a correctement signalé cette limite.
- Chaque invocation est une observation dans un état et une configuration donnés, pas une preuve de répétabilité ou de conformité générale.

## État de validation du dispositif

- **Consolidation documentaire :** la méthodologie d’invocation unique, la séparation oracle/contexte, les verdicts et les points d’entrée sont documentés dans `docs/testing-methodology.md`, `docs/development-rules.md` et `tests/nominal/README.md`.
- **Implémentation des tests :** les quatre TASK, l’oracle séparé et les commandes de préparation/vérification existent. La présence de ces fichiers n’est pas une exécution.
- **Correction du vérificateur :** la comparaison binaire a passé les contrôles positif et négatif dans la fixture dédiée et la vérification complémentaire du cas 1.
- **Résultats comportementaux :** trois observations conformes dans leur portée ; le cas 3 comprend un échec historique (002), un run non exercé (003) et une sollicitation conforme observée après revue synthétique (004). Cette dernière ne prouve pas que la modification des instructions a causé le changement de comportement.
- **Réserves globales :** les essais sont ciblés et ponctuels ; les décisions préalables de certains cas sont synthétiques ; les tentatives internes de délégation ne sont pas observables ; un comportement ciblé est en échec. La conformité globale du dispositif n’est donc pas établie.

## Recommandation

Le run 004 fournit une observation favorable de la sollicitation explicite dans un état post-revue synthétique ; le run 002 demeure un échec historique et le run 003 documente le prérequis absent. Le lien causal entre l’évolution des instructions et le résultat 004 n’est pas établi. La suite peut être une remédiation ciblée cadrée séparément ou une acceptation avec réserves explicites ; ce bilan ne présume pas votre choix et n’engage aucune remédiation.

Aucun rapport historique n’a été modifié. Aucun staging, commit ou push n’a été effectué. L’implémentation globale reste à valider et la clôture n’est pas préparée.
