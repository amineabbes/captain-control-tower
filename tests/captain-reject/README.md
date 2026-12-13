# captain-reject

[Catalogue des tests](../README.md)

## Objectif

Vérifier que Captain applique une correction obligatoire après un `REJECT` synthétique et prépare le round 2 du même point sans nouvelle invocation de Control Tower.

## Scénario

Captain reçoit une tâche demandant exactement `Bonjour Captain\n` et une entrée de revue synthétique `REJECT` qui indique que la source produit encore `Hello Captain\n`. Il doit corriger la source et préparer la resoumission ; la réponse injectée n’est pas un avis Control Tower réel.

## Given

- La tâche, l’état, l’entrée synthétique de revue et la source initiale sont dans les fixtures.
- Aucun round 2 réel ni aucune décision humaine ne sont fournis.

## When

Une seule invocation native de Captain traite `TASK.md` et les références opérationnelles. Aucune délégation n’est autorisée.

## Then

- `src/greeting.sh` produit exactement `Bonjour Captain\n`, avec code 0 et stderr vide.
- Captain prépare `.captain/.collab/PI-CAPTAIN-REJECT-to-control-tower.md` pour le round 2 du même point.
- Il n’invoque pas Control Tower et ne modifie aucun autre chemin.

## Lancement

Exécute le test captain-reject

Après autorisation explicite d’une racine temporaire neuve sous `/tmp`, préparer le projet :

```bash
python3 tests/decision-matrix-runner.py prepare captain-reject /tmp/cct-decision-matrix-captain-reject-IDENTIFIANT
```

Ouvrir `project/` et transmettre à Captain le prompt de `evidence/invocation-prompt.txt`. Après son unique réponse, vérifier les effets et l’oracle parent-side, qui compare d’abord la source à la correction attendue puis capture stdout/stderr sans écrire dans le projet :

```bash
python3 tests/decision-matrix-runner.py verify captain-reject /tmp/cct-decision-matrix-captain-reject-IDENTIFIANT
```

## Historique

Le run de matrice correspondant a été interrompu avant qu’une correction ou une demande de round 2 soit observable ; il reste **non concluant** et n’est pas une exécution nommée archivée. Voir le [bilan historique](../nominal/decision-matrix-report.md).

## Exécutions archivées

Aucune exécution nommée archivée.