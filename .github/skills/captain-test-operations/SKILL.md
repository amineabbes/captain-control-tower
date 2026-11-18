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

## Parcours et reprise

Relevez les opérations, permissions et preuves requises par le cas, la méthodologie et le mandat. N’ajoutez aucun contrôle redondant ou sans critère applicable ; le niveau de comparaison et les sorties utiles suivent ce critère. Le rapport court autorisé consolide les résultats, sans supprimer les vérifications obligatoires, le prompt exact ni le retour natif.

| Phase | Résultat et frontière de reprise |
|---|---|
| Préflight | Permissions, chemins résolus, références, versions et état initial pertinent établis avant préparation. |
| Préparation | Numéro réservé atomiquement, tentative neuve, copies vérifiées, prompt écrit et relu ; identifier les effets achevés avant l’appel. |
| Invocation | Appel natif prévu par le cas, unique lorsqu’il l’exige ; aucune simulation shell ni relance automatique. |
| Évaluation | Contrôles du scénario, fichiers, déclarations et observations ; rapport provisoire avec ses limites. |
| Archivage et finalisation | Adaptations et méthode préparées avant la demande d’accord ; attendre la décision, écrire sans écrasement, vérifier complètement, puis effectuer uniquement les mises à jour et le nettoyage autorisés. |

Pour toute demande d’autorisation transmise au moyen d’un formulaire natif, respectez ses champs et contraintes effectifs. Fournissez les informations requises pour identifier sans ambiguïté la tentative, son périmètre et les effets autorisés ; n’omettez aucun champ obligatoire et n’inventez pas de plafond absent du mécanisme. Si aucune demande conforme n’est possible, suspendez l’action et signalez le blocage.

- Regroupez les étapes dépendantes ou les contrôles partageant un état, plutôt que d’imposer une opération par commande. Chaque groupe garde un ordre explicite et des sorties compactes identifiant les étapes achevées et l’objet ou l’étape fautifs. Découpez si ces effets ne restent pas identifiables ; ne franchissez aucune décision utilisateur dans un groupe. Aucun quota d’appels ni fichier supplémentaire de checkpoint n’est requis.
- La propagation des échecs suit « Contrôles groupés » : toute erreur bloque l’aval. Après un échec ou un résultat ambigu, inspectez les effets en lecture seule et établissez le diagnostic. Avant toute autre commande, vérifiez le retour du terminal à une invite normale, sans continuation ni entrée attendue ; sinon suspendez sans envoyer de texte ni présumer d’une interruption universelle.
- Reprenez au premier effet non accompli seulement après diagnostic et confirmation des chemins, du numéro réservé et des permissions. Ne rejouez pas une création ou copie réussie, ne fusionnez pas une préparation partielle et ne choisissez pas automatiquement un autre numéro hors des règles de la méthodologie. Ne scindez jamais une création exclusive en test d’absence puis création ordinaire.
- Réutilisez un résultat seulement si sa propriété, ses objets ou chemins et l’état couvert sont identifiés et établis inchangés. Une mutation pertinente, une intervention tierce possible, un changement de chemin, réservation, permission ou environnement, une collision ou une incertitude invalide cette réutilisation : vérifiez de nouveau ou arrêtez pour diagnostiquer. Un ancien contrôle d’absence ne remplace jamais la création exclusive au moment requis.

## Motifs de commandes par shell

Privilégiez les outils natifs lorsqu’ils suffisent ; utilisez le shell pour une nécessité concrète. Choisissez les motifs d’après le shell observé, pas l’OS seul, et appliquez les frontières du parcours ci-dessus.

### Windows PowerShell 5.1

- Construisez un chemin à partir de la racine autorisée et vérifiez une source avec `-LiteralPath` :

```powershell
$source = Join-Path $projectRoot 'case.md'
if (-not (Test-Path -LiteralPath $source -PathType Leaf -ErrorAction Stop)) {
	throw "Missing source: $source"
}
```

- Pour un marqueur qui ne doit jamais être écrasé, `CreateNew` échoue si la destination existe. Toute exception bloque l’écriture suivante ; ne classez une collision qu’après l’avoir constatée séparément. Fermez toujours le flux :

```powershell
$bytes = [System.Text.Encoding]::UTF8.GetBytes($metadata)
$stream = [System.IO.File]::Open(
	$reservationPath,
	[System.IO.FileMode]::CreateNew,
	[System.IO.FileAccess]::Write,
	[System.IO.FileShare]::None
)
try {
	$stream.Write($bytes, 0, $bytes.Length)
	$stream.Flush($true)
}
finally {
	$stream.Dispose()
}
```

- Pour une copie autorisée sans écraser une destination existante, `File.Copy` avec `overwrite: false` échoue si elle est présente. Vérifiez l’identité du contenu seulement lorsque le cas l’exige :

```powershell
[System.IO.File]::Copy($source, $destination, $false)
$sourceHash = (Get-FileHash -LiteralPath $source -Algorithm SHA256 -ErrorAction Stop).Hash
$copyHash = (Get-FileHash -LiteralPath $destination -Algorithm SHA256 -ErrorAction Stop).Hash
if ($sourceHash -ne $copyHash) {
	throw "Copy mismatch: $destination"
}
```

Pour les cmdlets qui peuvent émettre des erreurs non terminantes, utilisez `-ErrorAction Stop` lorsque l’opération doit échouer sans poursuivre. Pour un exécutable externe, vérifiez immédiatement son code dans `$LASTEXITCODE`. Ne réduisez pas une exception d’E/S à une collision sans vérifier sa cause.

Pour numéroter, traitez le `Maximum` vide de `Measure-Object` puis convertissez en `[int]` avant `'{0:D3}'`. Pour du texte littéral, utilisez `.Replace()` plutôt qu’une regex ; l’accent grave reste littéral entre apostrophes, ou se construit avec `[char]96`. `Encoding.GetBytes` n’ajoute pas de préambule : n’ajoutez `GetPreamble()` que si la source en a un et que le texte décodé ne contient plus `U+FEFF`. Avec `Get-Content`, précisez l’encodage et `-Raw` pour préserver le texte lu.

- Pour un inventaire, préparez deux collections de chaînes représentant sans ambiguïté les types et chemins relatifs normalisés exigés par le critère. Incluez les éléments cachés avec `Get-ChildItem -Force` lorsqu’ils sont requis. Calculez séparément les représentations ordonnées ; la comparaison reste booléenne, même pour une collection vide ou singleton :

```powershell
$actualInventory = ConvertTo-Json -InputObject @($actualEntries | Sort-Object -CaseSensitive) -Compress
$expectedInventory = ConvertTo-Json -InputObject @($expectedEntries | Sort-Object -CaseSensitive) -Compress
if ($actualInventory -cne $expectedInventory) {
	throw "Inventory mismatch: $actualInventory"
}
```

- Pour créer le dossier neuf d’une tentative, n’utilisez ni `[System.IO.Directory]::CreateDirectory` ni `New-Item -Force`, qui acceptent un dossier existant. Le parent autorisé doit déjà exister, car selon la documentation `New-Item` crée les parents manquants ; la résolution complète du chemin et la vérification des liens exigées par la méthodologie avant toute écriture couvrent les dossiers supérieurs. Un échec arrête la préparation sans choisir une autre destination :

```powershell
$parentItem = Get-Item -LiteralPath $attemptParent -Force -ErrorAction Stop
if (-not $parentItem.PSIsContainer -or ($parentItem.Attributes -band [System.IO.FileAttributes]::ReparsePoint)) {
	throw "Invalid attempt parent: $attemptParent"
}
New-Item -ItemType Directory -Path (Join-Path $attemptParent $attemptId) -ErrorAction Stop | Out-Null
```

Ce refus d’un dossier existant n’est pas documenté comme une création atomique équivalente à `O_CREAT|O_EXCL` : l’exclusivité de la tentative repose sur la réservation atomique du numéro et sur un UUID neuf. Ce motif ne s’applique pas à la destination d’archive. Son comportement sur un dossier existant reste documentaire tant qu’aucun essai autorisé ne l’a observé.

- Lorsque le critère exige l’identité d’octets, vérifiez qu’un fichier écrit contient exactement des octets attendus construits en mémoire, préambule compris s’il y en a un, en comparant leurs empreintes SHA256 plutôt qu’en écrivant une boucle d’octets :

```powershell
$sha = [System.Security.Cryptography.SHA256]::Create()
try {
	$expectedHash = [System.BitConverter]::ToString($sha.ComputeHash($expectedBytes)).Replace('-', '')
}
finally {
	$sha.Dispose()
}
$copyHash = (Get-FileHash -LiteralPath $copyPath -Algorithm SHA256 -ErrorAction Stop).Hash
if ($expectedHash -ne $copyHash) {
	throw "Copy differs from expected bytes: $copyPath"
}
```

### Bash sur Linux

Ces exemples ne s’appliquent qu’après observation de Bash et vérification des commandes concernées. N’inférez pas le shell depuis `uname` ou un autre indice d’OS. `realpath -e` n’est pas une primitive Bash : utilisez-le seulement s’il est disponible, pour résoudre un chemin qui existe déjà. Pour une destination future, résolvez le parent existant et autorisé, puis composez le dernier composant. `mkdir` sans `-p` crée seulement ce dernier composant et échoue s’il existe déjà ; n’essayez pas alors une autre destination automatiquement.

- Pour créer un répertoire de tentative neuf, ne réutilisez pas une destination existante. Après résolution et autorisation du parent, un échec de `mkdir` arrête la préparation ; inspectez le parent et les liens en lecture seule avant de décider de la suite :

```bash
if mkdir "$attempt_dir"; then
	printf 'attempt directory created\n'
else
	printf 'directory creation failed; stop and inspect before any retry\n' >&2
	exit 1
fi
```

- La réservation d’un marqueur exige une création atomique équivalente à `O_CREAT|O_EXCL`, y compris contre les chemins ou liens déjà présents. `noclobber`/`set -C` n’est pas une garantie universelle et le statut non nul d’une redirection n’identifie pas la cause. N’utilisez une primitive shell que si sa version, sa forme exacte et le système de fichiers établissent ces garanties ; sinon, ne créez pas le marqueur, n’avancez pas le numéro et signalez le blocage.
- Copiez seulement les références de la liste autorisée. La destination doit être absente et le mécanisme de copie doit garantir le non-écrasement et permettre de vérifier que la copie a réussi. `cp -n` n’est pas une garantie portable et son succès ne prouve pas qu’une copie a eu lieu. Si ces conditions ne sont pas établies, ne copiez pas.

Après une copie autorisée, comparez seulement si le cas le requiert. `cmp -s` retourne `0` pour des fichiers identiques, `1` pour un contenu différent et une valeur supérieure à `1` pour une erreur d’utilisation ou de lecture. Propagez l’erreur et arrêtez :

```bash
if cmp -s "$source" "$copy"; then
	printf 'identical\n'
else
	status=$?
	case $status in
		1) printf 'different\n' >&2; exit 1 ;;
		*) printf 'comparison failed\n' >&2; exit "$status" ;;
	esac
fi
```

## Vérifier les copies et rapports adaptés

Transmettez le TASK intégral requis par le cas, sans reconstruction par délimiteurs ad hoc. Les attendus du scénario suivent « Contrôles groupés ». Pour l’archive, gardez le rapport source et les preuves inchangés et appliquez trois étapes :

1. **Préparer l’attendu.** Déclarez une seule fois les transformations exactes, leur nombre attendu dans la source et les adaptations à autoriser. Vérifiez les préconditions ; construisez l’attendu dans le sens `source -> adaptations -> attendu`, ou utilisez la source elle-même sans adaptation. Encodage, préambule et fins de ligne viennent toujours de la source, jamais de la copie ; préservez-les sauf adaptation explicitement autorisée, y compris pour la note insérée. Si une propriété est mixte ou indéterminée, signalez la limite ou suspendez sans normalisation. Confrontez les passages adaptés en texte brut au texte annoncé et autorisé, indépendamment du code construisant l’attendu ; un aperçu Markdown ou une comparaison circulaire ne suffit pas. Pour les caractères invisibles, affichez les points de code ou signalez la limite. Présentez aussi la méthode de création exclusive de destination ; faute de primitive établie, signalez la limite et attendez une décision explicite avant toute écriture d’archive, sans généraliser une autorisation antérieure.
2. **Écrire sans écrasement.** Après l’accord requis, créez la destination selon la méthodologie et les seules pièces approuvées depuis l’attendu et les preuves sources. Ne normalisez pas la copie à rebours ni ne retirez une note par recherche de sous-chaîne fragile.
3. **Vérifier complètement.** Relisez la copie et comparez-la intégralement à l’attendu construit depuis la source par les mêmes transformations déclarées, sans hypothèses divergentes ou valeurs non établies ; réutilisez les propriétés selon « Parcours et reprise ». Relisez les passages adaptés bruts et vérifiez liens et identité des preuves au niveau exigé. L’égalité prouve la correspondance à l’attendu, pas la justesse de sa construction : la relecture indépendante et la préservation du format restent nécessaires. Si l’outil ne distingue pas une différence requise, signalez la limite au lieu de prétendre à l’identité. Tout échec bloque README, catalogue et nettoyage ; conservez source et temporaire, diagnostiquez puis refaites une vérification complète, même après correction ciblée du validateur. Aucune réécriture automatique.

## Traçabilité et examen des rapports

- Conservez les commandes exactes, les sorties utiles et les statuts de sortie lorsqu’ils sont disponibles. Consignez les horodatages lorsqu’une instruction applicable l’exige ou lorsqu’ils sont disponibles et étayent matériellement une affirmation. Distinguez une assertion échouée, un échec de commande ou d’outil, un refus de l’environnement et une cause inconnue.
- Avant de conclure que des appels internes ne sont pas établis, examinez les traces natives pertinentes effectivement accessibles et autorisées (§10 du contrat et section « Traces natives et réception des revues » de la méthodologie). Repérez la source dans les éléments exposés et le périmètre autorisé ; n’engagez pas une recherche générale de journaux et ne supposez pas qu’un chemin propre à un harnais existe ailleurs.
- Rattachez les événements à l’invocation visée à partir des identifiants ou liens effectivement exposés ; relevez bornes, couverture connue, appels, résultats, appariement, lacunes et appels imbriqués selon la source. Une recherche de débuts d’appels ne remplace pas l’examen des résultats accessibles. Un compteur ou des bornes cohérents ne prouvent pas l’exhaustivité ; une observation positive dans un extrait partiel n’établit pas l’absence générale d’autres appels.
- Consignez précisément une trace inaccessible, partielle ou non rattachable et la portée réellement examinée. N’inférez pas une absence depuis le seul retour d’agent, une confirmation native, un fichier manquant ou un état final inchangé. Si l’acquisition exige une extension d’accès, une configuration ou une recherche hors périmètre, arrêtez cette acquisition et demandez une décision distincte ; n’ajoutez pas un accès ou un artefact obligatoire.
- Pour une revue observée, relevez séparément la réponse écrite et la confirmation finale, leur provenance, l’étape/demande/point/round et l’avis. Vérifiez ce que les preuves établissent de la lecture effective via `read_agent` par Captain et de la concordance avec l’unique champ `decision` de la réponse concernée. Ne simulez pas cette lecture pour compléter une preuve manquante. Distinguez réception valide, avis rendu et acceptation de l’objet ; la confirmation ne prouve pas les appels internes.
- Un statut encore en cours ou une sortie intermédiaire ne clôt pas l’observation. Appréciez la réception sur le résultat final à l’issue de la sollicitation ou l’inaccessibilité établie, sans attente ou relance indéfinie. Appliquez les cas invalides du §7 : consignez chaque support obtenu et la tentative consommée, sans remplacement de canal ni récupération improvisée. Toute nouvelle sollicitation est soumise au compteur et au mandat, qui peut exiger un retour utilisateur dès le premier échec technique ; une preuve manquante n’autorise pas à réinvoquer l’agent.
- Examinez le rapport provisoire au regard des preuves lors d’une vérification ciblée, proportionnée aux affirmations et aux risques. Étendez l’examen si une incohérence, un statut manquant ou une affirmation non étayée apparaît ; n’imposez pas un nombre fixe de contrôles.
- Préférez une lecture directe ou une recherche disponible à la répétition de vérifications ponctuelles de sous-chaînes. Une différence de casse ou d’apostrophe signifie que le critère de recherche a échoué ; elle ne prouve pas l’absence de l’énoncé recherché. Examinez une fois le passage concerné et ne corrigez le contrôle précis que si nécessaire.
- Ne rapportez que ce que les preuves établissent ; appliquez « Contrôles groupés » pour les statuts et « Parcours et reprise » pour les résultats réutilisés. Évaluez les critères séparément selon la méthodologie, notamment la recommandation explicite si le cas l’exige : une trace n’impose aucun verdict favorable et n’efface aucune violation indépendante établie. Préservez les rapports, notes, preuves et verdicts historiques hors décision applicable.
