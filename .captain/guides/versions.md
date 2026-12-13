# Versions et mise à jour

Ce guide est un repère de version, pas une preuve d'installation complète. Le [contrat](../specs/captain-control-tower.md) et les règles plus restrictives du projet restent applicables.

## Identifier sa version

Dans le projet, ouvrir [le marqueur](../version.md). S'il n'existe pas et qu'aucune version n'est déclarée ailleurs, considérer l'installation comme `0.1.0` : cela ne détermine ni ses fichiers exacts ni sa date de création. Si une déclaration existe mais est illisible, contradictoire ou inconnue, ne pas la remplacer par cette convention ; arrêter et demander une décision.

Le marqueur indique la version annoncée, pas l'intégrité de la cible. Des fichiers peuvent avoir été adaptés localement, manquer ou provenir de sources différentes. Les changements et les preuves locales doivent être examinés indépendamment.

## Consulter les passages disponibles

Ce fichier installé ne connaît que les versions décrites par la source dont il provient ; il ne détecte pas automatiquement les nouveautés. Pour consulter un historique plus récent, l'utilisateur choisit une source identifiable du dispositif et la rend lisible à Captain, avec sa provenance et sa version annoncée. Un fichier inaccessible ou de provenance nécessaire indéterminée suspend la démarche concernée ; ni réseau ni recherche d'une autre copie ne sont implicites.

| Version | Date de création | Repère et passage |
|---|---|---|
| `0.1.0` | Inconnue | Convention pour une installation sans version déclarée ; ne désigne pas un contenu historique exact. Passage vers `1.0.0` : [rubrique de migration](migration.md#migration-010-vers-100). |
| `1.0.0` | 2026-12-13 | Version décrite par [son marqueur](../version.md) ; sa présence ne démontre ni publication ni intégration complète dans un projet. |

La [note de migration](migration.md) décrit le parcours complet et contient une rubrique par passage documenté. Avant toute écriture, établir la succession des passages intermédiaires nécessaires jusqu'à la cible et s'arrêter si une rubrique ou son ordre manque ; ne pas déduire un trajet de la seule numérotation. Un passage non documenté ne doit pas être inventé ni assimilé à `0.1.0`. La préparation, l'empaquetage et la publication des futures versions ne sont pas définis ici.

## Passer de `0.1.0` à `1.0.0`

1. L'utilisateur fournit à Captain une source identifiable du lot cible et de ses instructions, accessibles avant toute écriture ; la liste positive du guide d'initialisation et de mise à jour de cette source définit les fichiers à intégrer. Ne pas présumer que l'historique installé est à jour.
2. Captain identifie l'installation effective, les adaptations, les permissions et les passages nécessaires. Il applique la [rubrique 0.1.0 vers 1.0.0](migration.md#migration-010-vers-100) après que l'utilisateur l'a rendue lisible ; une ancienne arborescence ne doit pas être présumée à partir du seul numéro `0.1.0`.
3. Les sources et destinations sont comparées et intégrées uniquement selon les décisions utilisateur et le contrat. Une migration d'arborescence exige notamment la revue des copies avant adaptation et la validation de l'état adapté avant une demande distincte sur les anciens fichiers.
4. Captain rapporte les opérations réalisées et manquantes. Le marqueur du projet n'est actualisé à `1.0.0` qu'après intégration complète et vérifiée du périmètre présenté et obtention des accords applicables ; une installation partielle ne doit pas être présentée comme complète. Si le marqueur existant est trompeur, le signaler sans le modifier hors mandat.

Le marqueur de la source décrit son état de référence. Les identifiants et empreintes qu'il porte permettent de comparer les sources couvertes ; ils ne prouvent pas à eux seuls leur origine et ne couvrent pas les adaptations locales de la cible. Une source ou une preuve de référence manquante reste une limite, pas une preuve de perte ou de préservation.
