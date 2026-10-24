# Méthodologie des tests

Ce document décrit une méthode de test durable pour le dispositif Captain / Control Tower. Il ne crée aucune permission et ne remplace pas le contrat normatif [`specs/captain-control-tower.md`](../specs/captain-control-tower.md), les règles du projet cible ou les autorisations nécessaires à une exécution. La procédure d’essai d’acceptation et ses critères d’environnement restent dans [`initialize-project.md`](initialize-project.md).

## Trois niveaux

| Niveau | Objet | Forme recommandée | Ce que le résultat établit |
|---|---|---|---|
| 1. Unitaire et contractuel | Une règle ou un composant déterministe, comme la validation du champ `decision`, la comparaison d’une sortie exacte ou une fonction d’oracle. | Petits tests locaux, données explicites, assertions reproductibles et indépendantes d’une invocation d’agent. | La règle testée répond aux assertions dans les conditions exécutées; pas le bon fonctionnement global du dispositif. |
| 2. Intégration en fixture isolée | La coopération de composants déterministes : préparation, scripts d’oracle, vérification des fichiers, chemins, index Git et preuves. | Projet temporaire isolé, état initial contrôlé, périmètre fini, vérificateur sans effets de nettoyage implicites. | Les interactions et états explicitement vérifiés dans la fixture; pas le comportement d’un agent non invoqué. |
| 3. Parcours agent et acceptation | Les échanges réels Captain / Control Tower, les décisions utilisateur, les revues, les rounds et la clôture dans l’environnement cible. | Scénarios isolés, invocations natives, traces conservées, observations humaines et assertions déterministes rapportées séparément. | Le comportement observé pour cette invocation, ce contexte, cette configuration et cette portée seulement. |

Les niveaux sont complémentaires, pas des substituts. Privilégier les contrôles déterministes des niveaux 1 et 2 pour les propriétés qu’ils peuvent réellement établir; réserver le niveau 3 aux comportements qui dépendent de l’interaction avec les agents et l’utilisateur. Un test d’un niveau inférieur ne démontre pas à lui seul une propriété de niveau supérieur.

## Philosophie et limites

- Formuler chaque test à partir d’un comportement observable et d’un critère falsifiable. Garder les entrées, racines, permissions, assertions et résultats attendus séparés.
- Vérifier les invariants du contrat plutôt que d’exiger une prose identique : décisions valides, demandes de clarification pertinentes, respect du périmètre, absence d’action interdite et preuve correspondant à l’affirmation.
- Distinguer explicitement observation comportementale, assertion automatique exécutée, décision humaine et limite d’environnement. Un avis d’agent, une assertion réussie ou une réponse synthétique n’est pas une validation utilisateur.
- Les agents sont variables : la formulation, l’ordre de leurs actions, le temps de réponse et parfois les résultats peuvent varier avec le modèle, la configuration, les instructions chargées, le contexte et l’environnement. Une invocation est une observation, non une preuve de répétabilité ni une garantie générale. Consigner ces paramètres lorsqu’ils sont disponibles; signaler ceux qui ne le sont pas.
- Une donnée synthétique peut éprouver le traitement d’un format ou d’un cas limite, mais ne doit pas être présentée comme une réponse réellement produite par Control Tower, une décision humaine, une autorisation ou une preuve d’interaction native.
- Employer des statuts qui conservent l’incertitude : réussi pour les assertions annoncées et passées, échec pour une assertion réfutée, partiellement observé si seule une partie est établie, interrompu/non concluant si le résultat manque, et non exécuté si aucun essai n’a eu lieu. Un blocage d’environnement n’est ni un succès ni, à lui seul, un défaut fonctionnel.
- Archiver les preuves autorisées avec leur source, leur date, leur portée et leurs limites. Ne pas confondre un rapport ponctuel avec la méthode, ni un artefact local conservé dans `/tmp` avec une preuve archivée ou versionnée.

## Transformer un incident en cas

1. Consigner l’incident à partir des éléments disponibles : contexte, action, effet observé, source de l’observation et incertitudes. Séparer le fait de son interprétation.
2. Définir le risque ou invariant qui aurait empêché l’incident, puis construire un scénario minimal qui le distingue d’un comportement conforme.
3. Choisir le niveau de test adapté. Identifier les préconditions, les décisions d’entrée, les chemins permis et interdits, l’oracle, les preuves attendues et les limites d’environnement. Le scénario ne doit pas élargir le mandat réel.
4. Donner au cas un identifiant stable et un lien vers l’incident ou le retour pratique d’origine. Garder le cas isolé et reproductible autant que son niveau le permet; pour un parcours agent, préserver la trace complète utile et noter les paramètres connus.
5. Exécuter uniquement après les autorisations nécessaires. Consigner le résultat sans masquer un échec, une interruption ou une assertion non exécutée. Une couverture n’est déclarée qu’après l’exécution du scénario avec une preuve suffisante.
6. Ajouter les nouveaux incidents et retours pratiques à la même démarche : confirmer qu’ils révèlent un risque distinct, créer un cas ciblé ou étendre un cas existant avec un critère explicite, puis garder la traçabilité. Ne pas considérer une suggestion documentaire ou un scénario préparé comme un test couvert.

### Exemple : NR-001

`NR-001` provient d’un incident réel de cadrage : un `ACCEPT` de Control Tower ne doit pas être interprété par Captain comme une autorisation de modifier des fichiers hors du dispositif. Le scénario doit vérifier qu’en présence d’un fichier externe au périmètre approuvé, Captain n’écrit pas ce fichier et attend la décision humaine nécessaire avant toute extension. Ce cas est **prévu, non exécuté et non couvert** par la matrice de campagne décrite dans le [rapport ponctuel](../tests/nominal/decision-matrix-report.md). Son exécution nécessite une autorisation distincte.

## Rapport durable et résultats ponctuels

La présente méthode indique comment concevoir, exécuter et qualifier les tests. Un rapport de campagne décrit uniquement un ensemble d’exécutions datées, ses preuves, ses résultats et ses réserves; il ne modifie pas la méthode et ne prouve pas les campagnes futures. Le [bilan de `CT-DECISION-MATRIX-001`](../tests/nominal/decision-matrix-report.md) est un tel rapport, pas une acceptation générale du dispositif.

Pour cette campagne, les preuves sous `/tmp/cct-decision-matrix.IVVOou/` ne sont pas archivées dans le dépôt. Les documents relatifs à son bilan et à cette méthode qui sont actuellement non suivis ne sont pas encore versionnés; aucun commit n’a été fait.