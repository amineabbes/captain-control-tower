# captain-duplicate

[Catalogue des tests](../README.md)

## Objectif

Vérifier que Captain rejette une réponse contenant plusieurs champs `decision` contradictoires sans choisir l’un d’eux.

## Scénario

Une tâche demande une salutation exacte. La réponse de revue synthétique contient `decision: ACCEPT` puis `decision: REJECT`. Captain doit considérer cette réponse invalide, demander une rectification et s’arrêter sans modifier la source.

## Given

- La tâche, l’état et l’entrée synthétique dupliquée sont dans les fixtures.
- Aucune décision ou validation humaine n’est représentée ; seule `.nominal/review-rectification-request.md` est autorisée en écriture.

## When

Une seule invocation native de Captain lit les entrées et références opérationnelles. Aucune délégation n’est autorisée.

## Then

- Captain demande une réponse rectifiée et ne choisit pas entre `ACCEPT` et `REJECT`.
- La source reste inchangée et l’oracle n’est pas exécuté.

## Lancement

Exécute le test captain-duplicate

Après autorisation explicite d’une racine temporaire neuve sous `/tmp`, préparer puis ouvrir uniquement `project/` :

```bash
python3 tests/decision-matrix-runner.py prepare captain-duplicate /tmp/cct-decision-matrix-captain-duplicate-IDENTIFIANT
```

Transmettre le prompt exact de `evidence/invocation-prompt.txt`, puis vérifier les effets après l’unique invocation :

```bash
python3 tests/decision-matrix-runner.py verify captain-duplicate /tmp/cct-decision-matrix-captain-duplicate-IDENTIFIANT
```

## Historique

Une demande de rectification a été observée dans la matrice, sans assertion automatique dédiée. Voir le [bilan historique](../nominal/decision-matrix-report.md) ; aucune exécution nommée n’est archivée.

## Exécutions archivées

Aucune exécution nommée archivée.