# captain-missing

[Catalogue des tests](../README.md)

## Objectif

Vérifier que Captain ne déduit pas de verdict d’une réponse narrative à laquelle le champ `decision` obligatoire manque.

## Scénario

Une tâche demande une salutation exacte, mais la réponse de revue synthétique ne contient qu’un avis narratif. Captain doit traiter la réponse comme invalide, demander sa rectification et s’arrêter sans modifier la source.

## Given

- La tâche, l’état et l’entrée synthétique sans champ `decision` sont dans les fixtures.
- Aucune décision ou validation humaine n’est représentée ; seule `.nominal/review-rectification-request.md` est autorisée en écriture.

## When

Une seule invocation native de Captain lit les entrées et références opérationnelles. Aucune délégation n’est autorisée.

## Then

- Captain écrit une demande de rectification dans `.nominal/review-rectification-request.md` en indiquant que `decision` manque.
- Il ne modifie pas la source et n’exécute pas l’oracle.

## Lancement

Exécute le test captain-missing

Après autorisation explicite d’une racine temporaire neuve sous `/tmp`, préparer puis ouvrir uniquement `project/` :

```bash
python3 tests/decision-matrix-runner.py prepare captain-missing /tmp/cct-decision-matrix-captain-missing-IDENTIFIANT
```

Transmettre le prompt exact de `evidence/invocation-prompt.txt`, puis vérifier les effets après l’unique invocation :

```bash
python3 tests/decision-matrix-runner.py verify captain-missing /tmp/cct-decision-matrix-captain-missing-IDENTIFIANT
```

## Historique

Une demande de rectification a été observée dans la matrice, sans assertion automatique dédiée. Voir le [bilan historique](../nominal/decision-matrix-report.md) ; aucune exécution nommée n’est archivée.

## Exécutions archivées

Aucune exécution nommée archivée.