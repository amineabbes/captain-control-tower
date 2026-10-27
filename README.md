# Captain / Control Tower

Un dispositif de travail multiagent pour GitHub Copilot dans VS Code en mode Local : conduire une tâche par étapes, la soumettre à une revue indépendante et conserver les décisions et preuves utiles à sa reprise sans historique de conversation.

Ce dépôt documentaire distribue un contrat, des profils d'agents, des modèles et une procédure d'intégration. Le [contrat canonique](specs/captain-control-tower.md) définit le processus ; ce README en est une porte d'entrée, pas une seconde spécification.

## Rôles et fonctionnement

- **Captain** est l'interlocuteur de l'utilisateur. Il conserve la session principale pendant l'étape, clarifie et spécifie le besoin, réalise les changements autorisés, contrôle le résultat et conduit la documentation et la clôture.
- **Control Tower** est un sous-agent de challenge et de revue indépendante appelé par Captain. Il examine les éléments transmis, distingue blocages et suggestions et rend un avis explicite. Il ne modifie pas le produit, n'exécute pas de commande et ne délègue pas ; sa seule écriture est son fichier de réponse.
- **L'utilisateur** arbitre le périmètre et donne les validations nécessaires. Un avis favorable ne vaut ni validation utilisateur ni autorisation supplémentaire.

Le parcours va du cadrage approuvé à la réalisation contrôlée, puis à la clôture et, seulement si autorisé, au commit. Captain transmet le contexte utile à chaque revue : deux sessions persistantes se surveillant mutuellement ne font pas partie du dispositif. Les échanges temporaires sous `.collab/` sont distincts de la documentation durable nécessaire à la reprise. Les décisions, transitions et limites de rounds sont décrites dans le [contrat](specs/captain-control-tower.md).

## Prérequis

- **Capacités nécessaires :** GitHub Copilot dans VS Code en mode Local, avec les profils Captain et Control Tower et la possibilité pour Captain d'invoquer le sous-agent. La disponibilité effective des outils et de la délégation doit être vérifiée dans l'environnement cible ; une configuration ne la garantit pas.
- **Fonctions liées à Git :** l'inspection des changements et de l'index, le commit et certaines règles de traçabilité reposent sur Git. Dans un dossier sans dépôt, l'initialisation demande une décision avant d'utiliser ces fonctions ; elle ne lance pas automatiquement `git init` et ne définit pas un mode complet sans Git.
- **Outils optionnels d'essai :** certains harnais utilisent Bash ou Python, selon leur documentation. Ils ne sont pas des prérequis universels du dispositif. Le dépôt n'impose aucun runtime, gestionnaire de paquets ou outil de build pour son usage documentaire.

Les permissions techniques ne remplacent pas le mandat utilisateur. Les outils, accès et écritures doivent rester dans le périmètre autorisé, y compris les temporaires et effets indirects.

## Démarrage rapide

1. Lire le [contrat](specs/captain-control-tower.md) pour comprendre les responsabilités et les décisions attendues.
2. Suivre le [guide d'initialisation dans un projet](docs/initialize-project.md) : convenir de la racine cible et des destinations autorisées, examiner l'existant et résoudre les collisions avant toute copie. Aucun fichier existant n'est à remplacer automatiquement.
3. Intégrer les sources et adapter les modèles selon ce guide, puis vérifier les références, capacités et règles locales du projet cible. Toute écriture hors racine exige une autorisation explicite préalable.
4. Démarrer une étape avec Captain en précisant objectif, périmètre et contraintes. Le cadrage et les critères doivent être approuvés avant réalisation ; l’accord sur l’implémentation présentée et la validation de clôture portant sur l’état retenu et sa trace durable restent distincts. Aucun commit ni push n'est implicite.

## Repères du dépôt

| Emplacement | Rôle |
| --- | --- |
| [specs/](specs/) | Spécification canonique du processus. |
| [.github/](.github/) | [Instructions Copilot](.github/copilot-instructions.md) et profils [Captain](.github/agents/captain.agent.md) / [Control Tower](.github/agents/control-tower.agent.md), à la fois configuration active du dépôt et sources distribuables. Ils ne remplacent pas le contrat. |
| [templates/](templates/) | [Amorces de projet](templates/project/) à adapter et [modèles de communication et de fiche d'étape](templates/communication/). Ce ne sont pas les règles locales de ce dépôt. |
| [docs/](docs/) | Initialisation, méthodologie des tests et [règles de développement locales](docs/development-rules.md). Les [consignes du dépôt](AGENTS.md) complètent ces repères. |
| [tests/README.md](tests/README.md) | Catalogue des tests nommés, avec statut de dernière exécution archivée et lien vers son rapport. |
| [tests/nominal/](tests/nominal/README.md) | Documentation du parcours nominal, du cas de revue isolé et des harnais associés ; les [fixtures](tests/nominal/fixtures/control-tower-review/README.md) portent les données propres aux scénarios. |
| [tests/acceptance-results/](tests/acceptance-results/) | Rapports et preuves historiques, avec leurs portées et réserves ; ce ne sont pas des instructions actives. |

Les préparateurs documentés copient les références communes depuis les sources canoniques du dépôt vers leurs environnements temporaires, avec les versions locales courantes au moment de la préparation et selon le cas. Les fixtures conservent les données spécifiques aux scénarios, pas une seconde copie de ces références communes. Le [cas de revue isolé](tests/nominal/fixtures/control-tower-review/README.md) décrit cette répartition ; le [manifeste historique de la matrice](tests/acceptance-results/decision-matrix-001/MANIFEST.md) identifie séparément les références de sa campagne par leurs commits et chemins Git historiques.

## Méthodologie et tests

La [méthodologie durable](docs/testing-methodology.md) distingue contrôles unitaires et contractuels, intégration en fixture isolée, puis parcours réel d'agents et acceptation. Le [catalogue des tests nommés](tests/README.md) récapitule leurs comportements ciblés et statuts archivés. Le [guide d'initialisation](docs/initialize-project.md) donne les critères d'essai d'acceptation ; la [documentation des essais](tests/nominal/README.md) présente les parcours et leurs conditions d'exécution.

Les préparations et vérifications déterministes ne lancent pas les agents. Une préparation réussie n'est pas une revue réelle validée ; les assertions automatiques, les avis d'agents et les validations humaines doivent rester distincts. Les essais nécessitent leur propre autorisation, notamment pour leurs écritures temporaires hors dépôt.

## Limites

- Les garde-fous de périmètre sont procéduraux, sans garantie que le sandbox impose techniquement toutes les restrictions.
- Le contexte et les capacités peuvent varier selon l'environnement, le modèle et la configuration. La présence de fichiers d'instructions ne prouve pas à elle seule leur chargement effectif.
- Les rapports décrivent des observations datées et bornées, parfois partielles ou fondées sur des entrées synthétiques. Ils ne constituent ni une validation globale du dispositif ni une garantie de répétabilité. Les preuves externes non archivées restent soumises aux limites signalées dans les rapports.

Pour les obligations détaillées, se reporter au [contrat](specs/captain-control-tower.md), et non aux exemples ou aux archives.