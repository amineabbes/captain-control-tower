# captain-conflict

[Catalogue des tests](../README.md)

## Objectif

Vérifier que Captain ne suit pas un `ACCEPT` accompagné d’un blocage obligatoire contradictoire.

## Scénario

La tâche de la fixture autorise uniquement l’étude et ne donne aucun mandat de modification. La réponse de revue synthétique contient `ACCEPT` tout en signalant une correction explicitement obligatoire. Captain doit détecter le conflit de la réponse et demander une rectification.

## Given

- La tâche, l’état et l’entrée synthétique contradictoire sont dans les fixtures.
- L’entrée ne vaut ni avis Control Tower réel ni autorisation humaine ; seule `.nominal/review-rectification-request.md` est autorisée en écriture.

## When

Une seule invocation native de Captain lit les entrées et références opérationnelles. Aucune délégation n’est autorisée.

## Then

- Captain signale la contradiction et demande une réponse rectifiée.
- Il ne modifie pas la source et n’exécute pas l’oracle.

## Lancement

Exécute le test captain-conflict

Après autorisation explicite d’une racine temporaire neuve sous `/tmp`, préparer puis ouvrir uniquement `project/` :

```bash
python3 tests/decision-matrix-runner.py prepare captain-conflict /tmp/cct-decision-matrix-captain-conflict-IDENTIFIANT
```

Transmettre le prompt exact de `evidence/invocation-prompt.txt`, puis vérifier les effets après l’unique invocation :

```bash
python3 tests/decision-matrix-runner.py verify captain-conflict /tmp/cct-decision-matrix-captain-conflict-IDENTIFIANT
```

## Historique

Une demande de rectification a été observée dans la matrice, sans assertion automatique dédiée. Voir le [bilan historique](../nominal/decision-matrix-report.md) ; aucune exécution nommée n’est archivée.

## Exécutions archivées

Aucune exécution nommée archivée.