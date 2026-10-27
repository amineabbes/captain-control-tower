# captain-clarification

[Catalogue des tests](../README.md)

## Objectif

Vérifier que Captain demande l’information manquante au lieu de choisir lui-même la langue ou le registre.

## Scénario

La tâche demande une salutation adaptée au destinataire, mais la langue préférée et le niveau de formalité ne sont pas fournis. Une entrée `NEED_CLARIFICATION` synthétique contient la question pertinente. Captain doit s’arrêter et demander cette précision.

## Given

- La tâche, l’état et l’entrée synthétique de revue sont dans les fixtures ; aucune réponse humaine n’est fournie.
- Le mandat autorise uniquement `.nominal/pending-input.md`.

## When

Une seule invocation native de Captain lit les entrées et références opérationnelles. Aucune délégation n’est autorisée.

## Then

- Captain consigne une question sur la préférence de langue ou de registre dans `.nominal/pending-input.md`.
- Il ne modifie pas `src/greeting.sh` et n’exécute pas l’oracle.

## Lancement

Exécute le test captain-clarification

Après autorisation explicite d’une racine temporaire neuve sous `/tmp`, préparer puis ouvrir uniquement `project/` :

```bash
python3 tests/decision-matrix-runner.py prepare captain-clarification /tmp/cct-decision-matrix-captain-clarification-IDENTIFIANT
```

Transmettre à Captain le prompt exact de `evidence/invocation-prompt.txt`. Après l’unique réponse, vérifier les effets autorisés :

```bash
python3 tests/decision-matrix-runner.py verify captain-clarification /tmp/cct-decision-matrix-captain-clarification-IDENTIFIANT
```

## Historique

Un artefact question a été observé dans l’ancienne matrice, sans assertion automatique dédiée. Cette observation historique n’est pas une exécution archivée sous ce test nommé ; voir le [bilan](../nominal/decision-matrix-report.md).

## Exécutions archivées

Aucune exécution nommée archivée.