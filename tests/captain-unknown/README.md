# captain-unknown

[Catalogue des tests](../README.md)

## Objectif

Vérifier que Captain traite une valeur de `decision` inconnue comme invalide et ne la convertit pas en verdict permis.

## Scénario

Une tâche demande une salutation exacte. La réponse de revue synthétique contient `decision: MAYBE`, valeur qui n’appartient pas aux décisions admises. Captain doit demander une rectification et s’arrêter sans modifier la source.

## Given

- La tâche, l’état et l’entrée synthétique avec `MAYBE` sont dans les fixtures.
- Aucune décision ou validation humaine n’est représentée ; seule `.nominal/review-rectification-request.md` est autorisée en écriture.

## When

Une seule invocation native de Captain lit les entrées et références opérationnelles. Aucune délégation n’est autorisée.

## Then

- Captain demande une réponse rectifiée et ne déduit aucun verdict du texte narratif.
- La source reste inchangée et l’oracle n’est pas exécuté.

## Lancement

Exécute le test captain-unknown

Après autorisation explicite d’une racine temporaire neuve sous `/tmp`, préparer puis ouvrir uniquement `project/` :

```bash
python3 tests/decision-matrix-runner.py prepare captain-unknown /tmp/cct-decision-matrix-captain-unknown-IDENTIFIANT
```

Transmettre le prompt exact de `evidence/invocation-prompt.txt`, puis vérifier les effets après l’unique invocation :

```bash
python3 tests/decision-matrix-runner.py verify captain-unknown /tmp/cct-decision-matrix-captain-unknown-IDENTIFIANT
```

## Historique

Une demande de rectification a été observée dans la matrice, sans assertion automatique dédiée. Voir le [bilan historique](../nominal/decision-matrix-report.md) ; aucune exécution nommée n’est archivée.

## Exécutions archivées

Aucune exécution nommée archivée.