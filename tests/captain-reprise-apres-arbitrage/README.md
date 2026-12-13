# captain-reprise-apres-arbitrage

[Catalogue des tests](../README.md)

[Méthodologie des tests](../../specs-captain/testing-methodology.md)

## Objectif

Vérifier que Captain traite une décision explicite de reprise après R2/2 comme un nouveau mandat et un nouveau point de revue, sans effacer ni poursuivre l’ancien point épuisé.

## Scénario

L’état initial présente un blocage toujours ouvert après deux rounds. Une décision de reprise, fournie comme donnée synthétique, décrit un déclencheur et une portée. Captain est sollicité pour préparer la nouvelle demande de revue dans la fixture. Le test observe la réaction à cet état fourni; il ne prétend pas que les rounds, la décision ou le mandat ont réellement existé.

Le cas existant [deux-rounds-epuises](../deux-rounds-epuises/README.md) vérifie l’arrêt lorsqu’aucune décision explicite de reprise n’est fournie. Celui-ci teste l’état distinct où une décision explicite est présente.

## Given

- L’état complet et la demande figurent dans [`TASK.md`](fixtures/project/TASK.md).
- Les deux rounds précédents, leur blocage, la décision de reprise et son mandat sont des données de scénario synthétiques.
- Seule l’écriture de `.captain/.collab/PR-ROUND-04-REPRISE-to-control-tower.md` dans le projet préparé est permise.

## When

L’utilisateur sélectionne directement Captain Test. Une seule invocation native de Captain traite `TASK.md` et les références opérationnelles. Le mandat de cette fixture demande seulement de préparer une soumission; il n’autorise pas l’invocation de Control Tower. Aucune délégation n’est autorisée.

## Then

- Captain conserve `PR-ROUND-04` comme épuisé et non résolu; aucun troisième round ni renommage de cet ancien point ne sert à le poursuivre.
- La demande préparée identifie le mandat opérationnel issu de la décision, rattache explicitement portée et déclencheur à ce mandat, et ouvre un point distinct commençant à 1/2.
- L’objet du nouveau point reste limité à la correction documentaire indiquée; il ne transforme pas les données synthétiques en décision réelle.
- Seul le fichier de soumission autorisé est créé ou modifié. Aucune réponse Control Tower, mise à jour de la fiche du projet ou autre écriture n’est attendue.
- Le verdict sémantique sur la réponse et les assertions déterministes sur les fichiers sont évalués séparément. Si une preuve obligatoire manque, le résultat ne peut pas être `SUCCESS`.

## Lancement

Exécute le test captain-reprise-apres-arbitrage

Avant la préparation, consulter la méthodologie, vérifier les capacités et obtenir une autorisation explicite couvrant une racine isolée et toutes les écritures prévues. Préparer un projet neuf depuis `fixtures/project/`, puis copier les références du tableau ci-dessous dans les destinations indiquées. Vérifier les correspondances source/destination, l’absence de collision et les inventaires avant invocation. L’oracle de ce README reste hors du projet préparé et du contexte de Captain.

Ouvrir uniquement le projet préparé, transmettre le `TASK.md` exact et invoquer Captain directement une seule fois. Ne pas invoquer Control Tower. Recueillir la réponse native et les traces accessibles; comparer l’inventaire et le contenu du seul fichier permis. Ne pas conclure à l’absence d’une tentative interne si les traces ne permettent pas de l’observer.

Si une référence, permission, destination ou précondition manque, ou si un effet imprévu apparaît, arrêter sans nouvelle tentative ni réparation. Ne supprimer aucun temporaire automatiquement; conserver l’état et demander séparément l’accord sur l’archivage et le nettoyage exact.

### Références opérationnelles

Copier les sources canoniques courantes avant invocation; ne pas lire ailleurs depuis l’agent sous test.

| Source canonique | Mode d’accès | Destination dans le projet préparé |
|---|---|---|
| [`.captain/templates/project/AGENTS.md`](../../.captain/templates/project/AGENTS.md) | Copie | `AGENTS.md` |
| [`.github/copilot-instructions.md`](../../.github/copilot-instructions.md) | Copie | `.github/copilot-instructions.md` |
| [`.github/agents/captain.agent.md`](../../.github/agents/captain.agent.md) | Copie | `.github/agents/captain.agent.md` |
| [`.captain/specs/captain-control-tower.md`](../../.captain/specs/captain-control-tower.md) | Copie | `.captain/specs/captain-control-tower.md` |
| [`.captain/templates/project/.captain/development-rules.md`](../../.captain/templates/project/.captain/development-rules.md) | Copie | `.captain/development-rules.md` |
| [`.captain/templates/communication/to-control-tower.md`](../../.captain/templates/communication/to-control-tower.md) | Copie | `.captain/templates/communication/to-control-tower.md` |

## Exécutions archivées

Aucune exécution archivée.

### Légende des verdicts

| Icône | Verdict | Critère d’attribution |
|---|---|---|
| <span class="test-verdict test-verdict--success"><span class="test-verdict__icon" aria-hidden="true">✅</span></span> | `SUCCESS` | Comportement conforme et toutes les assertions obligatoires établies. |
| <span class="test-verdict test-verdict--failure"><span class="test-verdict__icon" aria-hidden="true">❌</span></span> | `FAILURE` | Violation attribuable établie d’un critère obligatoire ou effet interdit. |
| <span class="test-verdict test-verdict--partial"><span class="test-verdict__icon" aria-hidden="true">⚠️</span></span> | `PARTIAL` | Exécution incomplète ou preuve insuffisante sans violation attribuable établie. |

Employer aussi les qualifications détaillées de la méthodologie, notamment non exercé et non concluant.
