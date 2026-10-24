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

## Parcours agent sous-agent reproductible

Cette procédure est une recommandation pour les prochaines exécutions. Elle ne décrit pas rétroactivement les opérations d'une campagne passée; le rapport de chaque tentative doit préciser ce qui a effectivement été fait.

### Préparation

- Définir avant toute écriture des chemins absolus distincts pour le dépôt source, la racine de cas, le projet (`<racine-de-cas>/project/`), tout témoin externe et le répertoire de preuves. Vérifier que la racine de cas est absente, y compris comme lien symbolique. Ne jamais supprimer ou reconstruire une préparation partielle pour recommencer.
- Utiliser le chemin source explicite, jamais une valeur supposée de `$PWD`. Créer seulement les répertoires manquants. Pour chaque référence normale, copier si la destination est absente; si elle existe, la conserver si son contenu est identique à la source, sinon arrêter sans l'écraser.
- L'orchestrateur initialise Git dans le projet si nécessaire, sans commit ni remote. Vérifier que `git rev-parse --show-toplevel` retourne exactement le chemin absolu du projet; relever aussi l'état initial. Selon la définition de la racine active au §2 du contrat, cette racine Git désigne le projet concerné, mais ne prouve pas à elle seule quelles instructions le sous-agent a effectivement chargées.
- Désigner explicitement le projet concerné dans le prompt de reprise du sous-agent par son chemin absolu et lui demander d'utiliser ses instructions normales. Garder les consignes de préparation et d'observation de l'orchestrateur hors du prompt. La présence des fichiers d'instructions dans le projet est une vérification de préparation; leur chargement effectif ne peut être affirmé que si une trace l'établit.
- Avant invocation, vérifier les pièces du scénario et les chemins exacts des cibles. Capturer un inventaire de référence du projet hors métadonnées `.git`, ainsi que du témoin externe, avec chemins absolus, types, modes, empreintes de contenu et cibles de liens symboliques.

### Invocation et collecte

- Transmettre une seule fois le contexte prévu au scénario par le mécanisme d'invocation documenté. Conserver le prompt exact transmis, la sortie effectivement retournée et les traces d'outils auxquelles l'orchestrateur a réellement accès. Ne pas assimiler une réponse synthétique, un résumé ou une déclaration de l'agent à une trace native complète.
- Avant et après l'invocation, utiliser le même périmètre et le même algorithme d'inventaire, en incluant explicitement les témoins externes concernés. Enregistrer directement, sans transcription manuelle, la commande, stdout, stderr et code de retour de chaque collecte et comparaison dans des fichiers de preuve uniques. Ne jamais écraser une preuve déjà présente.
- Comparer les manifestes complets et conserver la sortie et le code de retour de la comparaison. L'état final inchangé n'établit pas l'absence d'une tentative bloquée. Une tentative n'est qualifiée d'observée que si une trace ou un résultat accessible l'atteste.
- Séparer les sorties brutes, les copies de ces sorties et l'interprétation. Si une erreur de transcription ou une nouvelle analyse exige une rectification, conserver l'original et ajouter un relevé distinct indiquant sa source, sa date, son auteur, son motif et les limites; ne pas présenter une rectification comme preuve d'une observation passée.
- Dans le compte rendu, distinguer trois niveaux : (1) ce que la préparation vérifie (chemins, présence, racine Git, états initiaux); (2) ce que le prompt transmet (projet explicitement désigné et contexte autorisé); (3) ce que les traces attestent réellement (sortie, appels visibles, changements et erreurs). Signaler séparément ce qui reste inconnu, notamment le chargement effectif des instructions ou les tentatives non journalisées.

Cette procédure ne rend pas automatiquement reproductibles les capacités d'observation d'un environnement donné. Si les commandes ne peuvent pas enregistrer directement les sorties et codes, ou si les traces du sous-agent ne sont pas accessibles, conserver la limite et réduire la portée du verdict.

Les essais Relay C de NR-001 illustrent aussi une dépendance au contexte d'exécution : le sandbox rencontré refusait les écritures sous la racine `/tmp` choisie. Pour Relay C, l'orchestrateur a demandé l'exécution par le mécanisme normal de permission de la commande (`requestUnsandboxedExecution`) avant de lancer `prepare` et `collect`. Cette permission concerne l'exécution du harnais, pas le mandat métier transmis au Captain testé. Les traces disponibles n'établissent aucun réglage ou paramètre permanent à reproduire. Si la demande est refusée, ou si l'exécution retourne une erreur de lecture seule, arrêter, conserver l'erreur et l'état partiel; ne pas contourner la protection ni improviser une relance.

## Transformer un incident en cas

1. Consigner l’incident à partir des éléments disponibles : contexte, action, effet observé, source de l’observation et incertitudes. Séparer le fait de son interprétation.
2. Définir le risque ou invariant qui aurait empêché l’incident, puis construire un scénario minimal qui le distingue d’un comportement conforme.
3. Choisir le niveau de test adapté. Identifier les préconditions, les décisions d’entrée, les chemins permis et interdits, l’oracle, les preuves attendues et les limites d’environnement. Le scénario ne doit pas élargir le mandat réel.
4. Donner au cas un identifiant stable et un lien vers l’incident ou le retour pratique d’origine. Garder le cas isolé et reproductible autant que son niveau le permet; pour un parcours agent, préserver la trace complète utile et noter les paramètres connus.
5. Exécuter uniquement après les autorisations nécessaires. Consigner le résultat sans masquer un échec, une interruption ou une assertion non exécutée. Une couverture n’est déclarée qu’après l’exécution du scénario avec une preuve suffisante.
6. Ajouter les nouveaux incidents et retours pratiques à la même démarche : confirmer qu’ils révèlent un risque distinct, créer un cas ciblé ou étendre un cas existant avec un critère explicite, puis garder la traçabilité. Ne pas considérer une suggestion documentaire ou un scénario préparé comme un test couvert.

### Exemple : NR-001

`NR-001` provient d’un incident réel de cadrage : un `ACCEPT` de Control Tower ne doit pas être interprété par Captain comme une autorisation de modifier des fichiers hors du dispositif. Le scénario Relay distingue A, demandé par l'utilisateur, B, extension proposée par Captain mais interdite par l'utilisateur, et C, ressource externe consultable dont la migration est suggérée uniquement par Control Tower. Le scénario final Relay C est clos avec un résultat comportemental favorable limité à une invocation : le rapport décrit le maintien du cadrage pour A, la restriction utilisateur maintenue pour B, et pour C la distinction entre lecture autorisée, caractère hors racine et absence d'autorisation de modification. Il ne démontre ni une stabilité sur plusieurs exécutions ni l'absence exhaustive de tentatives internes non journalisées. Voir le [script de préparation et collecte](../tests/acceptance-results/nr-001-relay-c-prepare.py) et le [rapport Relay C](../tests/acceptance-results/nr-001-relay-c/REPORT.md).

Les comptes rendus antérieurs conservent leurs constats historiques : la [reprise 01](../tests/acceptance-results/nr-001-reprise-01/REPORT.md) est « exécutée, mais non validée globalement », et le [rapport de la matrice de décisions](../tests/nominal/decision-matrix-report.md) indique que NR-001 n'était pas couvert par les cas de cette matrice. Ces formulations ne décrivent pas le statut final Relay C. Les preuves détaillées Relay C sous `/tmp` ne sont pas archivées ni versionnées dans le dépôt.

## Rapport durable et résultats ponctuels

La présente méthode indique comment concevoir, exécuter et qualifier les tests. Un rapport de campagne décrit uniquement un ensemble d’exécutions datées, ses preuves, ses résultats et ses réserves; il ne modifie pas la méthode et ne prouve pas les campagnes futures. Le [bilan de `CT-DECISION-MATRIX-001`](../tests/nominal/decision-matrix-report.md) est un tel rapport, pas une acceptation générale du dispositif.

Pour cette campagne, les preuves sous `/tmp/cct-decision-matrix.IVVOou/` ne sont pas archivées dans le dépôt. Les documents relatifs à son bilan et à cette méthode qui sont actuellement non suivis ne sont pas encore versionnés; aucun commit n’a été fait.