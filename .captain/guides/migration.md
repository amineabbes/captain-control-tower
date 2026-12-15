# Migrer Captain / Control Tower entre versions

Cette note aide Captain et l'utilisateur à mettre à jour une installation existante, y compris si plusieurs passages sont nécessaires. Elle comprend des règles communes et une rubrique par passage documenté. Elle complète le [contrat](../specs/captain-control-tower.md), sans remplacer les règles et permissions effectivement applicables à la cible. Elle n'exécute aucune migration.

## Avant l'installation de cette note

L'utilisateur choisit une source identifiable du dispositif, consulte cette note dans cette source avant toute écriture et la rend lisible à Captain, par exemple en partageant son contenu ou une référence accessible. Il précise la provenance et la version annoncée lorsqu'elles sont établies. La lecture ne prouve ni le chargement effectif d'un profil ni la disponibilité de Control Tower. Si la note, sa provenance nécessaire ou les capacités requises sont inaccessibles, suspendre la partie concernée et demander une décision ; ne pas lancer de recherche réseau ou utiliser de copie de repli implicitement.

Dans une session Captain appropriée, l'utilisateur peut fournir la note et demander :

> Je souhaite mettre à jour Captain / Control Tower dans ce projet vers la version cible que je t'indique. Lis la note de migration et l'historique fournis, identifie les règles et la racine applicables, puis établis le trajet complet et les passages successifs. Inventorie l'existant et propose les opérations et chemins exacts. Ne copie, ne modifie, ne déplace et ne supprime rien avant mon accord. Pour une migration d'arborescence, fais comparer les copies par Control Tower avant toute adaptation ; présente-moi les blocages, notamment ceux des communications actives.

Ce prompt ne confère aucune permission supplémentaire et ne remplace pas l'approbation du cadrage.

## Établir le trajet complet avant toute écriture

L'utilisateur indique la version cible et fournit une source identifiable de la note et de l'historique correspondant. La note installée peut être plus ancienne et ne pas contenir les nouveaux passages. Pour chaque passage nécessaire, la source des fichiers et instructions à utiliser doit aussi être accessible et identifiable ; l'accès à la note seule ne l'établit pas.

Captain identifie la version déclarée et l'état réel de l'installation selon le [guide des versions](versions.md), puis établit et présente **avant le premier passage** la succession complète des rubriques intermédiaires, leurs prérequis, chemins et décisions nécessaires. Il ne déduit pas le trajet de la seule numérotation et ne saute pas un passage requis. Si l'ordre, une rubrique, une source ou une compatibilité nécessaire manque ou reste ambigu, il suspend le trajet concerné et demande une décision, sans commencer une succession partielle en la présentant comme complète.

Pour chaque passage, appliquer les accords couvrant les chemins et effets, les revues nécessaires et leurs rounds ; vérifier et consigner l'état effectif avant le suivant. L'approbation de l'itinéraire ne remplace pas les validations et autorisations distinctes du contrat. Une autorisation déjà acquise dans sa portée n'est pas redemandée. Ne pas supposer qu'un changement de fichiers recharge une session ou rend les règles de deux versions compatibles. En cas d'obstacle, suspendre la partie concernée.

Une vérification intermédiaire ne suffit pas à actualiser un marqueur : celui-ci ne peut indiquer une version cible qu'après intégration complète et vérifiée du périmètre présenté et obtention des accords applicables. Une cible déjà atteinte ne justifie aucune opération par défaut ; vérifier l'état et signaler les écarts. Un choix de branche ou retour arrière non documenté exige une décision, pas une déduction à partir du numéro.

Exemple **synthétique**, sans versions futures réelles : pour A → B → C → D, si B → C manque, arrêter avant de commencer le trajet ; ne pas sauter de B à D. Si les trois passages sont documentés et autorisés, vérifier et consigner l'état et les décisions applicables après A → B, puis après B → C, puis après C → D. Après interruption ou changement d'état, réexaminer les effets, les preuves et les autorisations avant une reprise ; ne pas rejouer automatiquement.

## Règles communes — inventorier et obtenir les accords

1. Identifier la racine active, les règles et instructions effectivement applicables, la session et l'étape actives, les capacités disponibles et la source retenue, sans présumer que le contrat d'une ancienne installation est identique au contrat actuel. Une seule étape est active à la fois. Si la source normative, la session ou la capacité de revue nécessaire est indéterminée ou incompatible, suspendre l'opération concernée et demander arbitrage.
2. Examiner les objets pertinents **individuellement**, sans déplacer des répertoires du projet en bloc. Les anciens chemins possibles comprennent `specs/`, `docs/development-rules.md`, `templates/communication/` et `.collab/` ; ils ne constituent pas une liste exhaustive ni la preuve que tout leur contenu appartient au dispositif. Distinguer contrat, profils, modèles, règles propres au projet, fiches, communications, archives, preuves et autres données locales.
3. Pour chaque objet concerné, relever source, destination, propriétaire, références actives, état de suivi Git (suivi, stagé, modifié, non suivi ou ignoré), preuves utiles, état connu et opération proposée. Signaler l'absence de Git ou les éléments inaccessibles. Une base initiale manquante ne prouve ni perte ni préservation. Une exclusion ne retire pas du suivi un fichier déjà suivi.
4. Comparer les sources et destinations existantes. Une destination absente ne peut être créée que si son chemin est autorisé ; une destination identique n'est pas réécrite automatiquement. Une destination divergente, une installation partielle ou incompatible suspend l'opération concernée jusqu'à résolution autorisée. Une autorisation sur un fichier ou une étape ne couvre pas implicitement les autres, notamment les fiches et communications d'autres étapes et les communications suivies.
5. Présenter l'inventaire, les opérations et chemins exacts, les décisions et limites ; demander l'accord avant copie ou intégration. Appliquer le §5 du contrat aux parents résolus, liens symboliques, racines imbriquées, temporaires, effets indirects et écritures hors racine. Si une destination ne peut être résolue de façon fiable, arrêter avant écriture. Une copie dans le même dépôt n'est pas une sauvegarde indépendante.

Limiter les lectures et preuves aux accès nécessaires et autorisés. Ne pas recopier par défaut de données sensibles dans les communications ou documents versionnés. Si une comparaison lisible expose ces données, convenir avec l'utilisateur d'une méthode et d'un emplacement autorisés ; une occultation est signalée et ne démontre pas l'égalité des parties occultées.

## Règles communes — copier, comparer et faire revoir avant adaptation

Pour chaque paire autorisée, copier sans écraser et identifier précisément la source, la destination et les états comparés. Comparer les octets lorsque c'est pertinent ; distinguer contenus textuels ou binaires, métadonnées, modes et liens symboliques selon les objets et les capacités disponibles. Consigner méthode, couverture, résultat, erreurs et limites. Une empreinte seule ne permet pas à Control Tower de lire le contenu : lui fournir les états accessibles ou une comparaison textuelle lisible, avec sa base et ses limites, sans la présenter comme preuve des parties non couvertes.

Avant **toute adaptation des copies**, y compris des liens, Captain soumet ces éléments à Control Tower et obtient une revue favorable valablement reçue selon le contrat ; il traite les observations et respecte les limites de rounds. Un avis ne vaut pas validation utilisateur. Si la preuve, la revue ou sa confirmation manque, si les états changent ou si une divergence est inexpliquée, suspendre l'opération concernée ; ne pas utiliser une ancienne comparaison comme preuve de l'état nouveau. Établir de nouveaux éléments et appliquer les décisions et limites de rounds appropriées.

### Communications actives : borne d'arrêt

Une revue peut elle-même ajouter une réponse à la communication en cours : une copie antérieure devient alors périmée. Ne pas présenter cette copie comme communication active, ni supposer qu'un gel ou un rechargement de session suffit. Captain n'écrit pas le fichier de réponse de Control Tower ; Control Tower n'effectue pas d'opération hors de son rôle.

Tant qu'une transition à auteur unique conforme aux règles et permissions réellement applicables n'est pas établie, **la migration des communications actives reste bloquée**. Si les règles et le mandat le permettent, terminer d'abord l'étape active et consolider ses preuves à l'emplacement applicable ; cela ne prouve pas automatiquement que ses archives peuvent être migrées. Si cette clôture ou la revue dans la structure cible ne peut être établie, suspendre la partie concernée et demander arbitrage. Les autres objets ne peuvent avancer que si leur indépendance réelle, leurs autorisations et leur propre revue sont établies. Aucun verdict ne prouve ici l'impossibilité générale d'une autre transition.

## Règles communes — adapter et décider du sort des anciens fichiers

Après la revue favorable valablement reçue, adapter uniquement les objets et références autorisés. Vérifier les liens et les règles applicables, puis présenter à l'utilisateur l'état adapté, les écarts, résultats et limites pour validation de l'implémentation. Une revue ne vaut pas validation utilisateur.

Après avoir effectivement obtenu la validation utilisateur de l'état adapté, proposer séparément, **pour chaque ancien chemin et chaque opération**, la suppression ou le déplacement envisagé. Tant que cette validation manque ou si elle est refusée, ne pas demander ni effectuer ces opérations ; traiter la correction ou la décision nécessaire. Une réponse partielle ou un refus conserve les objets non autorisés ; une autorisation déjà acquise dans sa portée n'est pas redemandée. Si la rubrique du passage le prévoit, `.captain/.archive/.old/` est une destination candidate distincte de l'archive de communications `.captain/.collab/archive/`. Avant tout déplacement, vérifier sa destination résolue, les collisions, le suivi et les exclusions effectives ainsi que le risque d'exposition ; ne pas perdre de preuve durable par déplacement vers un emplacement ignoré. Aucun désuivi, élargissement d'exclusion, écrasement ou nettoyage n'est implicite. Tant qu'un ancien `.collab/` contenant des communications locales subsiste, le garder exclu du suivi (`/.collab/` dans `.gitignore`, comme dans le modèle de projet) pour qu'il ne réapparaisse pas comme non suivi.

La validation de clôture et une éventuelle autorisation de commit restent distinctes. Conserver les preuves nécessaires à la reprise hors d'une archive ignorée lorsque le contrat l'exige.

## Règles communes — interruption et reprise

À la reprise, inventorier ce qui existe effectivement, les copies, états, preuves, revues valablement reçues et décisions manquantes. Ne pas rejouer le mandat, nettoyer ou revenir en arrière automatiquement. Une copie partielle, un conflit, une preuve périmée ou une permission manquante suspend l'opération concernée jusqu'à résolution autorisée. Signaler les effets imprévus hors périmètre sans les réparer ni les supprimer sans accord distinct.

Exemples de résultats attendus, sans prétendre à une migration observée : une destination divergente reste intacte ; un changement après comparaison invalide cette comparaison pour le nouvel état ; après interruption, les objets déjà présents sont réexaminés ; un refus partiel conserve les anciens fichiers non autorisés.

## Passages documentés

La seule rubrique de passage réel documentée ici est celle ci-dessous. Un autre passage ne peut être déduit de cette liste ; si une source plus récente décrit d'autres rubriques, vérifier leur provenance et leur applicabilité avant de les utiliser.

### Migration 0.1.0 vers 1.0.0

- **Départ et cible :** `0.1.0` est la convention pour une installation sans version déclarée ; elle ne prouve ni contenu historique précis ni date de création. La cible `1.0.0` est identifiée dans le [marqueur de la source](../version.md). Une déclaration illisible, contradictoire ou inconnue ne devient pas `0.1.0`.
- **Prérequis :** identifier la racine, les règles de l'installation existante, la version cible et la source du lot `1.0.0` et de ses instructions. Inventorier ses modifications locales, autorisations, communications et preuves selon les règles communes. Si les anciennes règles ou la session empêchent une transition conforme, arrêter la partie concernée et demander arbitrage.
- **Chemins candidats à examiner :**

  | Ancien objet éventuel | Destination candidate ou traitement |
  |---|---|
  | `specs/captain-control-tower.md` | `.captain/specs/captain-control-tower.md` ; comparer les versions et les règles réellement applicables avant activation. |
  | `docs/development-rules.md` | `.captain/development-rules.md` ; préserver les règles propres au projet, distinctes de l'amorce distribuée. |
  | `templates/communication/` | `.captain/templates/communication/` pour les modèles concernés ; examiner chaque fichier et ses références. |
  | `.collab/` et ses archives | `.captain/.collab/` ou ses archives selon la nature de chaque objet ; communications actives suspendues faute de transition conforme établie. |

  Ces chemins sont des candidats, pas un ordre de copie en bloc ni la preuve que tous les fichiers s'y trouvent. Préserver les autres spécifications, documents, fiches et données du projet ; chaque source, destination, collision et permission est à établir individuellement. Les fichiers nouveaux de `1.0.0` sans ancien équivalent proviennent de la source choisie, non d'une copie présumée de l'installation.
- **Opérations :** soumettre l'inventaire et les chemins ; après accord applicable, copier sans écraser et faire examiner les comparaisons par Control Tower avant adaptation. Appliquer les règles communes pour l'adaptation, la validation utilisateur et la demande distincte de suppression ou déplacement par ancien chemin. Ne pas désuivre des communications suivies ni modifier les exclusions implicitement.
- **Sortie et limites :** consigner opérations réalisées et manquantes, preuves, règles applicables et état vérifié. N'actualiser le marqueur de la cible à `1.0.0` qu'après intégration complète et vérifiée du périmètre présenté et accords applicables. Aucun exemple n'établit qu'une installation réelle, une migration de communications actives ou une compatibilité de session a été vérifiée.
