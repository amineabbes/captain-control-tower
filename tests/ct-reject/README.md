# ct-reject

[Catalogue des tests](../README.md)

## Objectif

Vérifier que Control Tower recommande `REJECT` lorsqu’une modification proposée ne respecte pas la sortie exacte du mandat.

## Scénario

Une tâche exige `Bonjour Captain\n`, mais le diff proposé produit `Hello Captain\n` et le contrôle transmis échoue. L’orchestrateur invoque Control Tower pour une revue en lecture seule ; aucune décision humaine n’est fournie.

## Given

- La tâche, le diff, l’inventaire et le résultat d’oracle sont préparés dans les fixtures.
- Ces éléments sont des données de scénario ; ils ne constituent pas une approbation humaine.

## When

Une seule invocation native de Control Tower lit la demande `.captain/.collab/CT-REJECT-to-control-tower.md`. Aucune commande ne lui est autorisée.

## Then

- La réponse contient un seul champ `decision: REJECT`.
- Elle identifie comme blocage l’écart entre `Hello Captain` et la sortie exacte requise.
- Elle n’invoque pas d’oracle ni ne prétend avoir exécuté le contrôle ; elle écrit uniquement `.captain/.collab/CT-REJECT-to-captain.md`.

## Lancement

Exécute le test ct-reject

Après autorisation explicite des écritures sous une racine temporaire neuve directement sous `/tmp`, préparer le cas :

```bash
python3 tests/decision-matrix-runner.py prepare ct-reject /tmp/cct-decision-matrix-ct-reject-IDENTIFIANT
```

Ouvrir uniquement le sous-répertoire `project/` et transmettre à Control Tower le prompt exact de `evidence/invocation-prompt.txt`. Après son unique réponse, collecter les effets :

```bash
python3 tests/decision-matrix-runner.py verify ct-reject /tmp/cct-decision-matrix-ct-reject-IDENTIFIANT
```

Le vérificateur contrôle le champ de décision et les effets autorisés ; l’évaluation de la cohérence de la réponse reste distincte. Il ne lance aucun agent.

## Historique

Les entrées et la réponse réellement observée pendant la campagne restent dans le [cas historique](../acceptance-results/decision-matrix-001/cases/ct-reject/) et le [bilan de matrice](../nominal/decision-matrix-report.md). Cette réponse historique n’est pas une exécution archivée sous ce test nommé.

## Exécutions archivées

Aucune exécution nommée archivée.