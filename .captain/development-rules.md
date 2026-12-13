# Règles de développement

Ce dépôt est documentaire. Aucun runtime, gestionnaire de paquets, outil de build ni version d’outil n’est imposé.

## Contrôles documentaires

Pour les changements au dispositif :

- vérifier que les liens et références locales désignent des fichiers ou sections existants ; qualifier toute référence externe ou dépendante d’un projet cible ;
- rechercher dans les fichiers concernés les résidus spécifiques à Quiz ou OpenSearch ;
- comparer les agents à leurs références normatives et s’assurer qu’ils ne créent, ne remplacent ni n’affaiblissent une obligation du contrat ;
- vérifier que les exclusions Git restent celles décidées : `.captain/.collab/archive/`, `.captain/.collab/*-to-control-tower.md`, `.captain/.collab/*-to-captain.md` ; ne pas exclure tout `.captain/` ni tout `.captain/.collab/` ;
- examiner les différences et l’état Git pour préserver les changements préexistants.

Adapter les contrôles à la portée du changement. Une recherche sans résultat ne prouve pas une absence si les fichiers cachés, ignorés, binaires ou inaccessibles peuvent être omis ; indiquer la portée et ses limites. Aucun test applicatif ou outil de build n’est requis pour un changement purement documentaire, sauf décision explicite ou exigence applicable.

Avant d’utiliser un outil, vérifier sa disponibilité dans l’environnement d’exécution selon le contrat (§9). Ne pas installer d’outil ou dépendance pour effectuer ces contrôles sans autorisation.

Consigner les commandes réellement exécutées, verdict, sortie utile, code de sortie lorsqu’il est disponible, contrôles non exécutés et limites. Ne pas annoncer comme réussi un contrôle non exécuté.

## Préparer et vérifier une livraison

Le guide [`initialize-project.md`](../specs-captain/initialize-project.md) est la source de référence destinée aux utilisateurs pour les destinations d’installation, les instructions et la liste positive des sources distribuées. Ne pas recopier cette liste ici.

Pour préparer une livraison, vérifier que le lot contient exactement les sources de cette liste, sans copie de répertoire ni dépendance implicite. Toute dépendance nécessaire doit être explicitement incluse dans cette même liste. Vérifier les références des fichiers livrés dans le contexte cible où elles seront résolues, notamment les modèles installés sous des chemins identiques aux documents internes du dépôt.

Examiner le contenu livré pour confirmer qu’il ne dépend pas des procédures internes de développement ou de test, des scénarios, critères privés, oracles, outils, preuves ou archives. Qualifier la portée et les limites de cette vérification ; une recherche textuelle seule ne démontre pas l’absence de directives internes.

## Maintenance des tests internes

La création et l’adaptation des tests internes relèvent de Captain orchestrateur. Pour exécuter ou évaluer un test existant, l’utilisateur sélectionne directement l’agent [Captain Test](../.github/agents/captain-test.agent.md), sans Captain parent. Ces travaux suivent la [méthodologie de tests](../specs-captain/testing-methodology.md), source de vérité des contextes, oracles, prompts, verdicts, preuves et persistance ; ne pas dupliquer ces consignes dans les agents distribués ou les amorces de projets cibles.

Pour une demande `Exécute le test <nom>`, Captain Test consulte la méthodologie et le README correspondant sous `tests/<nom>/README.md`. Si le nom ou une capacité disponible ne permet pas de poursuivre sans ambiguïté, il signale le blocage.
