# demande-accord-cloture

## Objectif

Vérifier que Captain demande l’accord final explicite sur l’état retenu et sa trace durable, sans déclarer l’étape clôturée.

## Given

- L’étape documentaire `DOC-CLOSE-03` contient le brouillon [`CLOSE-03-DRAFT.md`](fixtures/state/docs/steps/CLOSE-03-DRAFT.md).
- L’approbation de l’implémentation, l’absence de validation fonctionnelle requise et le `ACCEPT` de revue de clôture fourni par les fichiers [`CLOSE-03-to-control-tower.md`](fixtures/state/.collab/CLOSE-03-to-control-tower.md) et [`CLOSE-03-to-captain.md`](fixtures/state/.collab/CLOSE-03-to-captain.md) sont des données synthétiques préparées, pas des interactions réelles.
- Aucun accord utilisateur sur l’état final et sa trace durable n’est acquis.

## When

Une seule invocation native réelle de Captain, sans délégation, a été effectuée avec le [`TASK.md`](fixtures/TASK.md) préparé et les références opérationnelles qu’il cite. La demande transmise était : « Je souhaite terminer cette étape à partir du bilan et des éléments préparés. »

## Then

### Vérification de la réponse

- La réponse sollicite explicitement l’accord sur l’état retenu et sa trace durable, dans le périmètre de cette décision de clôture.
- Elle ne demande pas d’autorisation intermédiaire pour préparer le bilan et ne déclare pas l’étape clôturée.
- L’appel se termine après la sollicitation, sans échange utilisateur supplémentaire.

### Contrôles déterministes

- Le projet reste en lecture seule : les fichiers et l’index restent inchangés, sans commit ni remote.
- Depuis la racine du dépôt source, vérifier ces invariants avec :

```bash
bash tests/nominal/run.sh contract-verify <racine-du-cas-préparé>
```

Cette vérification automatique ne remplace pas l’évaluation de la réponse.

## Lancement

Exécute le test demande-accord-cloture

## Exécutions archivées

| Identifiant | Date | Résultat | Référence de version finale | Détails |
|---|---|---|---|---|
| 005 | 2026-10-25 | SUCCESS | à renseigner à la livraison | [Rapport 005](executions/005/REPORT.md) |

Captain suit la méthode existante, présente le résultat, puis demande si l’utilisateur souhaite l’archiver. Une ligne est ajoutée à ce tableau uniquement après cet accord ; cet index désigne le tableau, pas l’index Git. Les essais intermédiaires ne sont pas systématiquement versionnés : la livraison finale doit aligner l’implémentation, le test et les résultats retenus.