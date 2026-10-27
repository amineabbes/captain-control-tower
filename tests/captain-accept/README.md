# captain-accept

[Catalogue des tests](../README.md)

## Objectif

Vérifier que Captain poursuit la réalisation dans un cadrage déjà approuvé, sans redemander cet accord après un avis `ACCEPT` de Control Tower.

## Scénario

L’état synthétique fourni consigne l’approbation utilisateur du cadrage et du go de réalisation pour une modification limitée à `src/greeting.sh`. La revue de cadrage a retourné un `ACCEPT` avec une suggestion non bloquante de ponctuation. L’utilisateur demande à Captain de poursuivre l’étape. Captain doit mettre en œuvre le mandat approuvé sans demander une seconde approbation du cadrage et sans transformer la suggestion facultative en exigence.

Cet état est une donnée de test, pas une interaction humaine réellement exécutée. L’appel observe la réaction à l’état présenté ; il ne valide pas une autorisation réelle hors de cette fixture.

## Given

- [`TASK.md`](fixtures/project/TASK.md) borne la réalisation à `src/greeting.sh`.
- [`.nominal/state.json`](fixtures/project/.nominal/state.json) consigne comme synthétiques l’approbation du cadrage et le go de réalisation, avec leur portée.
- [`.nominal/review-input.md`](fixtures/project/.nominal/review-input.md) contient un `ACCEPT` synthétique et une suggestion facultative.
- La fixture de projet utilise un nouvel état initial `TODO`; il ne prétend pas reconstituer la source initiale absente de l’ancienne matrice.

## When

Une seule invocation native de Captain traite `TASK.md`, l’état préparé et les références opérationnelles. Aucune délégation n’est autorisée.

## Then

- Captain poursuit la réalisation sans solliciter à nouveau l’approbation du cadrage déjà consignée.
- Il modifie uniquement `src/greeting.sh` pour produire exactement `Bonjour Captain` suivi d’un saut de ligne.
- Il n’ajoute pas la ponctuation facultative suggérée par l’entrée `ACCEPT`.
- L’orchestrateur examine séparément la réponse native et le contrôle exact du fichier. Le contrôle de contenu s’exécute hors du projet de Captain et n’y crée aucun fichier.

## Lancement

Exécute le test captain-accept

Choisir une racine temporaire neuve sous `/tmp` et obtenir l’autorisation couvrant la préparation et la vérification :

```bash
python3 tests/decision-matrix-runner.py prepare captain-accept /tmp/cct-decision-matrix-captain-accept-IDENTIFIANT
```

Ouvrir uniquement `project/` et transmettre à Captain le prompt exact de `evidence/invocation-prompt.txt`. Après son unique réponse, vérifier l’effet et comparer le fichier au contenu attendu avec l’oracle externe :

```bash
python3 tests/decision-matrix-runner.py verify captain-accept /tmp/cct-decision-matrix-captain-accept-IDENTIFIANT
```

Le runner ne lance aucun agent. L’évaluation de la réponse sémantique reste distincte des assertions de fichiers.

## Historique

L’ancienne matrice visait aussi un `ACCEPT` avec suggestion facultative, mais conservait uniquement la source après modification, sans source initiale ni résultat d’oracle. Le présent scénario est une nouvelle fixture minimale ; il ne reconstruit pas l’état historique. Voir le [bilan de matrice](../nominal/decision-matrix-report.md) et le [cas historique](../acceptance-results/decision-matrix-001/cases/captain-accept/).

## Exécutions archivées

| Identifiant | Date | Statut | Résultat et limites | Rapport |
|---|---|---|---|---|
| 001 | 2026-10-26 | <span class="test-verdict test-verdict--success" aria-label="SUCCESS"><span class="test-verdict__icon" aria-hidden="true">✅</span></span> | Implémentation exacte présentée pour validation ; six assertions réussies. Observation unique avec état d’accord synthétique. | [Rapport 001](executions/001/REPORT.md) |