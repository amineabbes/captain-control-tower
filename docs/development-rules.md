# Règles de développement

Ce dépôt est documentaire. Aucun runtime, gestionnaire de paquets, outil de build ni version d’outil n’est imposé.

## Contrôles documentaires

Pour les changements au dispositif :

- vérifier que les liens et références locales désignent des fichiers ou sections existants ; qualifier toute référence externe ou dépendante d’un projet cible ;
- rechercher dans les fichiers concernés les résidus spécifiques à Quiz ou OpenSearch ;
- comparer les agents à leurs références normatives et s’assurer qu’ils ne créent, ne remplacent ni n’affaiblissent une obligation du contrat ;
- vérifier que les exclusions Git restent celles décidées : `.collab/archive/`, `.collab/*-to-control-tower.md`, `.collab/*-to-captain.md` ; ne pas exclure tout `.collab/` ;
- examiner les différences et l’état Git pour préserver les changements préexistants.

Adapter les contrôles à la portée du changement. Une recherche sans résultat ne prouve pas une absence si les fichiers cachés, ignorés, binaires ou inaccessibles peuvent être omis ; indiquer la portée et ses limites. Aucun test applicatif ou outil de build n’est requis pour un changement purement documentaire, sauf décision explicite ou exigence applicable.

Avant d’utiliser un outil, vérifier sa disponibilité dans l’environnement d’exécution selon le contrat (§9). Ne pas installer d’outil ou dépendance pour effectuer ces contrôles sans autorisation.

Consigner les commandes réellement exécutées, verdict, sortie utile, code de sortie lorsqu’il est disponible, contrôles non exécutés et limites. Ne pas annoncer comme réussi un contrôle non exécuté.

## Maintenance des tests internes

Pour créer ou adapter, exécuter et évaluer un test interne du dispositif, consulter et appliquer la [méthodologie de tests](testing-methodology.md), notamment son parcours agent à invocation unique. Elle est la source de vérité des contextes d’agent, oracles, prompts, verdicts, preuves et persistance ; ne pas dupliquer ces consignes dans les agents distribués ou les amorces de projets cibles.

Pour une demande `Exécute le test <nom>`, consulter la méthodologie et le README correspondant sous `tests/<nom>/README.md`. Si le nom ou une capacité disponible ne permet pas de poursuivre sans ambiguïté, signaler le blocage.
