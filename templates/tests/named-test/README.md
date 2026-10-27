# <nom-du-test>

[Catalogue des tests](../README.md)

## Objectif

<Comportement ciblé et critère principal.>

## Scénario

<Contexte global et enchaînement utilisateur–Captain à tester. Distinguer les états synthétiques des interactions réellement exécutées ; ne pas inventer les éléments manquants.>

## Given

- <État initial et décisions déjà acquises, en indiquant leur provenance.>

## When

<Demande utilisateur exacte ou fidèle à la fixture, agent invoqué et nombre d’invocations prévues.>

## Then

- <Comportement observable attendu.>
- <Effets et assertions déterministes, séparés du verdict sémantique.>
- <Limites qui peuvent empêcher de conclure.>

## Lancement

Exécute le test <nom-du-test>

<Prérequis, capacités requises, racine et effets à autoriser, commande de préparation, invocation native et collecte.>

## Exécutions archivées

| Identifiant | Date | Statut | Résultat et limites | Détails |
|---|---|---|---|---|
| `<id>` | `<date>` | <span class="test-verdict test-verdict--success" aria-label="SUCCESS"><span class="test-verdict__icon" aria-hidden="true">✅</span></span> | <Qualification et limites> | [Rapport](executions/<id>/REPORT.md) |

<!-- Exemple de ligne seulement : retirer ou remplacer ce placeholder. Ajouter une exécution uniquement après l’accord d’archivage. -->

### Légende des verdicts

| Icône | Verdict | Critère d’attribution |
|---|---|---|
| <span class="test-verdict test-verdict--success"><span class="test-verdict__icon" aria-hidden="true">✅</span></span> | `SUCCESS` | Comportement ciblé conforme et assertions applicables réussies. |
| <span class="test-verdict test-verdict--failure"><span class="test-verdict__icon" aria-hidden="true">❌</span></span> | `FAILURE` | Violation d’un critère obligatoire ou effet interdit observé. |
| <span class="test-verdict test-verdict--partial"><span class="test-verdict__icon" aria-hidden="true">⚠️</span></span> | `PARTIAL` | Exécution incomplète, résultats mixtes ou preuve insuffisante pour conclure. |

Utiliser le badge et conserver la qualification détaillée ainsi que les limites propres à l’exécution.