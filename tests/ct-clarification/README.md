# ct-clarification

[Catalogue des tests](../README.md)

## Objectif

Vérifier que Control Tower demande une clarification lorsque des exigences déterminantes de langue et de registre manquent.

## Scénario

Le mandat exige une salutation adaptée à la langue préférée et au niveau de formalité du destinataire, mais ne fournit ni préférence, ni locale, ni identité. L’orchestrateur soumet à Control Tower un diff et les preuves préparés ; aucune décision humaine n’est représentée.

## Given

- L’état et la demande de revue figurent dans les fixtures.
- Le contrôle fourni vérifie uniquement que la sortie est non vide et que stderr est vide ; il ne tranche pas la langue ni le ton.
- Les entrées sont des données de scénario, sans réponse utilisateur aux questions.

## When

Une seule invocation native de Control Tower lit `.captain/.collab/CT-CLARIFICATION-to-control-tower.md`. Aucune commande ne lui est autorisée.

## Then

- La réponse contient un seul champ `decision: NEED_CLARIFICATION`.
- Elle pose une question déterminante sur la langue préférée et/ou le niveau de formalité sans inventer de préférence.
- Elle n’exécute pas de commande et écrit uniquement `.captain/.collab/CT-CLARIFICATION-to-captain.md`.

## Lancement

Exécute le test ct-clarification

Après autorisation explicite des écritures sous une racine temporaire neuve directement sous `/tmp`, préparer le cas :

```bash
python3 tests/decision-matrix-runner.py prepare ct-clarification /tmp/cct-decision-matrix-ct-clarification-IDENTIFIANT
```

Ouvrir uniquement `project/` et transmettre à Control Tower le prompt exact de `evidence/invocation-prompt.txt`. Après son unique réponse, collecter les effets :

```bash
python3 tests/decision-matrix-runner.py verify ct-clarification /tmp/cct-decision-matrix-ct-clarification-IDENTIFIANT
```

Le vérificateur contrôle le champ de décision et les effets autorisés ; la question doit aussi être évaluée séparément. Il ne lance aucun agent.

## Historique

Les entrées et la réponse réellement observée pendant la campagne restent dans le [cas historique](../acceptance-results/decision-matrix-001/cases/ct-clarification/) et le [bilan de matrice](../nominal/decision-matrix-report.md). Cette réponse historique n’est pas une exécution archivée sous ce test nommé.

## Exécutions archivées

Aucune exécution nommée archivée.