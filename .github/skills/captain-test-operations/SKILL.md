---
name: captain-test-operations
description: "À utiliser lorsque Captain Test prépare, exécute, reprend ou rend compte d’un test nommé, notamment pour les contrôles groupés, la découverte d’outils, le traçage des commandes ou la vérification d’un rapport."
user-invocable: false
---

# Pratiques opérationnelles de Captain Test

## Portée

Utilisez ce skill pour le traitement pratique des commandes et des preuves pendant le travail sur un test nommé. Le contrat, le README du test et la méthodologie des tests restent les références faisant autorité ; ce skill n’ajoute aucune permission, aucun critère ni aucun artefact obligatoire. Consultez la section pertinente avant de préparer ou reprendre des contrôles, lorsqu’un outil semble indisponible et lors de l’évaluation du rapport provisoire.

## Contrôles groupés

- Déduisez les valeurs attendues du scénario et de la fixture initiale avant le lancement. Ne choisissez jamais une valeur attendue après avoir examiné le résultat testé.
- Faites en sorte que chaque échec affecte le résultat du groupe. Enchaînez les comparaisons requises avec `&&`, agrégez explicitement leurs statuts ou vérifiez chaque statut séparément. N’affichez un marqueur de succès qu’après la réussite de toutes les comparaisons requises. Ne laissez pas une commande d’inventaire ultérieure masquer l’échec d’une comparaison précédente.

Par exemple, si la fixture initiale contient `A` et que le scénario demande de le remplacer par `B`, déduisez la sortie attendue de ce fichier initial et comparez-la au résultat :

```sh
sed 's/A/B/' "$initial_case" > "$expected_file" &&
cmp "$expected_file" "$actual_case" &&
cmp "$source_copy" "$prepared_copy" &&
printf 'all comparisons passed\n'
```

Pour la fixture pilote `A\n`, le contenu attendu découle du fichier initial et du scénario, et le marqueur final n’est atteint que si la génération de la valeur attendue et les deux comparaisons réussissent. N’ajoutez que des contrôles qui établissent un critère énoncé.

## Découverte des outils

- Distinguez les outils natifs de l’agent des exécutables shell. Pour un outil natif, son observation dans l’inventaire des outils disponibles de la session établit sa disponibilité ; une recherche sur son identifiant exact peut aider à le localiser, mais une recherche sans résultat prouve seulement que sa découverte a échoué. Si sa disponibilité n’a pas été observée, indiquez qu’elle n’est pas établie dans cette session plutôt que de le déclarer globalement indisponible.
- Considérez que la disponibilité dépend de l’agent et de l’environnement actuels. Pour une commande shell, vérifiez-la dans le shell où elle sera exécutée (par exemple, `command -v rg`). Un résultat `127` établit que ce shell n’a pas trouvé l’exécutable, et non que d’autres environnements en sont dépourvus.
- Ne remplacez pas un outil par un outil sans rapport pour demander une saisie ou une permission à l’utilisateur. Si la découverte reste incertaine, indiquez cette incertitude et ne poursuivez que par une voie disponible et autorisée.

## Traçabilité et examen des rapports

- Conservez les commandes exactes, les sorties utiles et les statuts de sortie lorsqu’ils sont disponibles. Consignez les horodatages lorsqu’une instruction applicable l’exige ou lorsqu’ils sont disponibles et étayent matériellement une affirmation. Distinguez une assertion échouée, un échec de commande ou d’outil, un refus de l’environnement et une cause inconnue.
- Examinez le rapport provisoire au regard des preuves lors d’une vérification ciblée, proportionnée aux affirmations et aux risques. Étendez l’examen si une incohérence, un statut manquant ou une affirmation non étayée apparaît ; n’imposez pas un nombre fixe de contrôles.
- Préférez une lecture directe ou une recherche disponible à la répétition de vérifications ponctuelles de sous-chaînes. Une différence de casse ou d’apostrophe signifie que le critère de recherche a échoué ; elle ne prouve pas l’absence de l’énoncé recherché. Examinez une fois le passage concerné et ne corrigez le contrôle précis que si nécessaire.
- Ne rapportez que ce que les preuves établissent. La réussite de la dernière commande ne prouve pas celle des commandes précédentes, sauf si leurs statuts ont été propagés ou vérifiés.