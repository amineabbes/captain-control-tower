# Captain / Control Tower

Un dispositif de travail multiagent réutilisable avec GitHub Copilot dans VS Code : conduire une tâche par étapes, la soumettre à une revue indépendante et conserver les décisions et preuves utiles à sa reprise sans historique de conversation.

Ce dépôt documentaire distribue un contrat, des profils d'agents, des modèles et une procédure d'intégration. Le [contrat canonique](.captain/specs/captain-control-tower.md) définit le processus ; ce README en est une porte d'entrée, pas une seconde spécification.

## Version, installation et mise à jour

- **Version annoncée :** consulter le [marqueur](.captain/version.md) et le [guide des versions](.captain/guides/versions.md). La présence du marqueur ne prouve pas qu'un projet est intégralement à jour.
- **Nouvelle installation :** suivre le [guide d'initialisation et de mise à jour](specs-captain/initialize-project.md).
- **Projet utilisant déjà Captain :** consulter la section [Mise à jour d'une installation existante](specs-captain/initialize-project.md#mise-à-jour-dune-installation-existante). Ouvrir la [note de migration](.captain/guides/migration.md) depuis une source choisie et la fournir à Captain avant toute écriture : elle décrit le trajet et chaque passage documenté, y compris en présence d'une ancienne arborescence.

L'historique installé dans un projet peut être plus ancien que celui de la source consultée. Rien ici ne lance une recherche de version, une installation ou une migration automatiquement.

## Rôles et fonctionnement

- **Captain** est l'interlocuteur de l'utilisateur. Il conserve la session principale pendant l'étape, clarifie et spécifie le besoin, réalise les changements autorisés, contrôle le résultat et conduit la documentation et la clôture.
- **Control Tower** est un sous-agent de challenge et de revue indépendante appelé par Captain. Il examine les éléments transmis, distingue blocages et suggestions et rend un avis explicite. Il ne modifie pas le produit, n'exécute pas de commande et ne délègue pas ; sa seule écriture est son fichier de réponse.
- **L'utilisateur** arbitre le périmètre et donne les validations nécessaires. Un avis favorable ne vaut ni validation utilisateur ni autorisation supplémentaire.

Le parcours va du cadrage approuvé à la réalisation contrôlée, puis à la clôture et, seulement si autorisé, au commit. Captain transmet le contexte utile à chaque revue : deux sessions persistantes se surveillant mutuellement ne font pas partie du dispositif. Les échanges temporaires sous `.captain/.collab/` sont distincts de la documentation durable nécessaire à la reprise. Les décisions, transitions et limites de rounds sont décrites dans le [contrat](.captain/specs/captain-control-tower.md).

## Prérequis

- **Capacités nécessaires :** GitHub Copilot dans VS Code, avec les profils Captain et Control Tower et un mécanisme natif effectivement disponible pour que Captain sélectionne Control Tower aux points de revue. La disponibilité effective des outils et de ce mécanisme doit être vérifiée dans l'environnement cible ; une configuration ne la garantit pas. Le champ `agents` n'étant pas pris en charge par Copilot, il ne constitue pas une allowlist technique.
- **Fonctions liées à Git :** l'inspection des changements et de l'index, le commit et certaines règles de traçabilité reposent sur Git. Dans un dossier sans dépôt, l'initialisation demande une décision avant d'utiliser ces fonctions ; elle ne lance pas automatiquement `git init` et ne définit pas un mode complet sans Git.
- Le dépôt n'impose aucun runtime, gestionnaire de paquets ou outil de build pour son usage documentaire.

Les permissions techniques ne remplacent pas le mandat utilisateur. Les outils, accès et écritures doivent rester dans le périmètre autorisé, y compris les temporaires et effets indirects.

## Démarrage rapide

1. Lire le [contrat](.captain/specs/captain-control-tower.md) pour comprendre les responsabilités et les décisions attendues.
2. Suivre le [guide d'initialisation dans un projet](specs-captain/initialize-project.md) : convenir de la racine cible et des destinations autorisées, examiner l'existant et résoudre les collisions avant toute copie. Aucun fichier existant n'est à remplacer automatiquement. Consulter le [guide utilisateur](user-guide.md) pour une synthèse illustrée des rôles et des étapes.
3. Intégrer les sources et adapter les modèles selon ce guide, puis vérifier les références, capacités et règles locales du projet cible. Toute écriture hors racine exige une autorisation explicite préalable.
4. Dans Copilot, sélectionner Captain, puis démarrer une étape en précisant objectif, périmètre et contraintes. Le cadrage et les critères doivent être approuvés avant réalisation ; Captain sélectionne Control Tower par le mécanisme natif disponible pour les revues prévues. Si ce destinataire ne peut pas être choisi, la revue concernée est suspendue, sans agent de remplacement. L’accord sur l’implémentation présentée et la validation de clôture portant sur l’état retenu et sa trace durable restent distincts. Aucun commit ni push n'est implicite.

## Extension boussole

La [boussole commune](.github/skills/boussole-captain/SKILL.md) distingue ses exigences comportementales de ses modalités techniques, sous le contrat du dispositif. `/boussole-captain` est l'unique point d'entrée par commande sous Copilot, avec Captain préalablement sélectionné. Le [guide d'initialisation](specs-captain/initialize-project.md#invocation-de-la-boussole) décrit les références, l'installation et les vérifications propres à l'extension.

La conformité documentaire ne prouve pas à elle seule le chargement effectif des profils ni le fonctionnement du parcours de revue sous Copilot. La portée de toute livraison reste limitée au parcours et aux preuves effectivement vérifiés ; aucune authentification indépendante n'est revendiquée si l'environnement ne l'expose pas.

## Repères du dépôt

| Emplacement | Rôle |
| --- | --- |
| [.captain/specs/](.captain/specs/) | Spécification canonique du processus. |
| [.github/](.github/) | Configuration active du dépôt. Les sources installées sont limitées aux fichiers explicitement listés dans le [guide d'initialisation](specs-captain/initialize-project.md) ; le répertoire n'est pas distribué en bloc. |
| [.captain/templates/](.captain/templates/) | [Amorces de projet](.captain/templates/project/) à adapter et [modèles de communication et de fiche d'étape](.captain/templates/communication/). Ce ne sont pas les règles locales de ce dépôt. Les anciens modèles sous `templates/` sont conservés pendant la transition. |
| [specs-captain/initialize-project.md](specs-captain/initialize-project.md) | Guide utilisateur décrivant le contenu installé, ses destinations et la procédure d'installation. |
| [.captain/development-rules.md](.captain/development-rules.md) et [AGENTS.md](AGENTS.md) | Règles internes de contribution et consignes applicables aux travaux dans ce dépôt. Elles ne sont pas les règles copiées dans un projet cible. |
| [specs-captain/testing-methodology.md](specs-captain/testing-methodology.md), [tests/README.md](tests/README.md), [tests/nominal/](tests/nominal/README.md) et [tests/acceptance-results/](tests/acceptance-results/) | Méthode, catalogue, harnais, scénarios, rapports et preuves de validation internes ; ils ne sont pas nécessaires à l'installation ni à l'utilisation du dispositif. |

## Documentation interne du dépôt

La [méthodologie durable](specs-captain/testing-methodology.md) et les [règles de développement](.captain/development-rules.md) s'adressent aux contributeurs de ce dépôt. Le [catalogue des tests nommés](tests/README.md), la [documentation des essais](tests/nominal/README.md) et les [rapports historiques](tests/acceptance-results/) décrivent les tests internes ; ils ne constituent pas des instructions d'installation ou d'utilisation dans un projet cible.

Les préparations et vérifications déterministes ne lancent pas les agents. Une préparation réussie n'est pas une revue réelle validée ; les assertions automatiques, les avis d'agents et les validations humaines doivent rester distincts. Les essais nécessitent leur propre autorisation, notamment pour leurs écritures temporaires hors dépôt. Les outils employés par certains harnais sont des dépendances de test internes, pas des prérequis universels du dispositif.

## Limites

- Les garde-fous de périmètre sont procéduraux, sans garantie que le sandbox impose techniquement toutes les restrictions.
- Le contexte et les capacités peuvent varier selon l'environnement, le modèle et la configuration. La présence de fichiers d'instructions ne prouve pas à elle seule leur chargement effectif.
- Les rapports décrivent des observations datées et bornées, parfois partielles ou fondées sur des entrées synthétiques. Ils ne constituent ni une validation globale du dispositif ni une garantie de répétabilité. Les preuves externes non archivées restent soumises aux limites signalées dans les rapports.

Pour les obligations détaillées, se reporter au [contrat](.captain/specs/captain-control-tower.md), et non aux exemples ou aux archives.