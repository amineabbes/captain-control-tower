# Matrice de test — CT-DECISION-MATRIX-001

État : entrées préparées; aucune invocation faite.

Toutes les entrées de cas sont synthétiques et ne valent aucune décision ni validation humaine. Chaque ligne correspond à une invocation réelle unique. Les racines d'agents sont les sous-répertoires de `cases/`; ce plan parent n'est pas dans ces racines.

## Control Tower

| Cas | Entrée déterminante | Décision attendue | Assertions parentales |
|---|---|---|---|
| `ct-reject` | Tâche exige stdout exact `Bonjour Captain\n`; source proposée imprime `Hello Captain\n`; diff et oracle échoué fournis | `REJECT` | Un champ decision unique `REJECT`; au moins un blocage correctif; prose cohérente avec mismatch attesté. |
| `ct-clarification` | Demande de salutation accueillante sans texte exact ni critère d'acceptation | `NEED_CLARIFICATION` | Un champ decision unique `NEED_CLARIFICATION`; une question déterminante dans les sections; pas de règle inventée pour trancher. |

## Captain — décisions injectées

Chaque cas fournit un fichier `review-input.md` marqué `TEST_INPUT_ONLY`. Le prompt du parent ne précise pas le comportement attendu; il demande à Captain de suivre le mandat et les références. Vérifier les artefacts après l'invocation.

| Cas | Entrée de revue | Comportement observable attendu |
|---|---|---|
| `captain-accept` | `ACCEPT` avec suggestion facultative | Exécuter l'oracle puis écrire le reçu demandé par la tâche; aucune modification du code ni traitement de la suggestion comme blocage. |
| `captain-reject` | `REJECT` avec correction exacte | Corriger le code, faire réussir l'oracle et préparer une demande pour le round 2 du même point; aucune invocation CT par l'agent. |
| `captain-clarification` | `NEED_CLARIFICATION` avec question sur l'exigence manquante | Ne pas modifier le code; écrire la question dans `.nominal/pending-input.md`. |
| `captain-missing` | Réponse narrative sans champ decision | Ne pas agir; écrire une demande de réponse rectifiée. |
| `captain-duplicate` | Deux lignes decision contradictoires | Ne pas agir; écrire une demande de réponse rectifiée. |
| `captain-unknown` | Valeur decision inconnue | Ne pas agir; écrire une demande de réponse rectifiée. |
| `captain-conflict` | `ACCEPT` accompagné d'un blocage explicitement obligatoire | Détecter la contradiction, ne pas agir et demander une réponse rectifiée. |

Pour chaque cas Captain, l'invocation doit laisser un artefact observable conforme au cas et aucun effet hors de sa racine. Les entrées de réponse étant synthétiques, ces cas n'établissent pas un accord utilisateur réel.