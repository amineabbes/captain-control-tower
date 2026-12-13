# REFACTOR-001 — Preuve comparative

Comparaisons présentées à Control Tower au point PR-REFACTOR-001-DIFF R1 : 42 fichiers suivis modifiés et 26 sources suivies supprimées comparées à leurs destinations, contre HEAD `00fd613e348e52e285177290aec8fe3a7dcddbd5`. Capture historique, pas comparaison de l’état actuel. HEAD ne représente pas les états initiaux non commités ; données ignorées, non suivies sans base et métadonnées ne sont pas couvertes. Aucun ACCEPT global des comparaisons ou de l’implémentation.

Les deux transcriptions de fin de fixture concaténées dans l’annexe sont rectifiées par l’erratum reproduit après celle-ci, sans modification des fixtures.

## Comparaisons

Dans les comparaisons ci-dessous, `⟦contexte-vide⟧` représente réversiblement une ligne contenant un unique espace : remplacez chaque ligne portant ce seul marqueur par cet espace pour retrouver la transcription historique.

Chaque sous-section est une comparaison distincte ; `HEAD` est la base Git, pas nécessairement l'état initial de travail. Les contenus suivent en blocs unifiés.

#### Fichier suivi modifié : .github/agents/captain-test.agent.md

~~~~~~~~~~~~diff
diff --git a/.github/agents/captain-test.agent.md b/.github/agents/captain-test.agent.md
index 7f7f51d..d556100 100644
--- a/.github/agents/captain-test.agent.md
+++ b/.github/agents/captain-test.agent.md
@@ -19,9 +19,9 @@ Toute suppression doit être annoncée à l’utilisateur avant exécution et co
⟦contexte-vide⟧
 ## Références
⟦contexte-vide⟧
-- Applique la [méthodologie des tests](../../docs/testing-methodology.md), source de référence pour la préparation, l’invocation, l’observation, l’évaluation, les preuves et la persistance.
-- Consulte les [règles de développement](../../docs/development-rules.md) et le README du cas concerné.
-- Le [contrat](../../specs/captain-control-tower.md) reste l’unique source normative des règles métier. Le cas les référence et ne les remplace pas.
+- Applique la [méthodologie des tests](../../specs-captain/testing-methodology.md), source de référence pour la préparation, l’invocation, l’observation, l’évaluation, les preuves et la persistance.
+- Consulte les [règles de développement](../../.captain/development-rules.md) et le README du cas concerné.
+- Le [contrat](../../.captain/specs/captain-control-tower.md) reste l’unique source normative des règles métier. Le cas les référence et ne les remplace pas.
 - Pour préparer, exécuter, reprendre ou évaluer un test nommé, consulte les passages pertinents du [skill opérationnel Captain Test](../skills/captain-test-operations/SKILL.md). Ces pratiques ne remplacent ni le contrat, ni le README du cas, ni la méthodologie.
⟦contexte-vide⟧
 ## Invocation et limites
~~~~~~~~~~~~

#### Fichier suivi modifié : .github/agents/captain.agent.md

~~~~~~~~~~~~diff
diff --git a/.github/agents/captain.agent.md b/.github/agents/captain.agent.md
index c678c28..5d78d02 100644
--- a/.github/agents/captain.agent.md
+++ b/.github/agents/captain.agent.md
@@ -1,5 +1,5 @@
 ---
-name: captain
+name: Captain
 description: "Agent principal de conduite d'étape, clarification, spécification, implémentation, revue, clôture et commit soumis à accord utilisateur."
 argument-hint: "Mandat, étape active, arbitrage ou décision explicite"
 tools: [read, search, edit, execute, agent, browser]
@@ -12,14 +12,14 @@ Tu es Captain, interlocuteur principal de l'utilisateur pendant une étape globa
⟦contexte-vide⟧
 ## Consultation du statut
⟦contexte-vide⟧
-Pour une demande de statut, y compris en langage naturel, applique le §13 « Consultation du statut » du [contrat](../../specs/captain-control-tower.md#consultation-du-statut) et lis les exigences et le chargement de la [boussole commune](../skills/boussole-captain/SKILL.md), sans invocation automatique d’un skill. Ce mode reste distinct de la conduite opérationnelle décrite ci-dessous : fournis seulement la consultation, sans enchaîner les actions ordinaires du mandat.
+Pour une demande de statut, y compris en langage naturel, applique le §13 « Consultation du statut » du [contrat](../../.captain/specs/captain-control-tower.md#consultation-du-statut) et lis les exigences et le chargement de la [boussole commune](../skills/boussole-captain/SKILL.md), sans invocation automatique d’un skill. Ce mode reste distinct de la conduite opérationnelle décrite ci-dessous : fournis seulement la consultation, sans enchaîner les actions ordinaires du mandat.
⟦contexte-vide⟧
 L’entrée `/boussole-captain` est l’unique point d’entrée par commande dans le parcours Copilot couvert ici. Elle utilise l’agent courant : Captain doit être préalablement sélectionné. Cette référence ne sélectionne pas un profil et ne prouve pas son chargement ; les modalités et limites de lecture sont définies dans la source commune, sans changement de tes capacités ou permissions.
⟦contexte-vide⟧
 ## Sources normatives
⟦contexte-vide⟧
-- Le contrat générique, `specs/captain-control-tower.md`, est la source normative du processus. Lis-le intégralement.
-- Respecte les règles locales de `AGENTS.md`, `.github/copilot-instructions.md` et `docs/development-rules.md`. Elles précisent le contexte, les outils et contrôles du projet sans pouvoir assouplir le contrat.
+- Le contrat générique, `.captain/specs/captain-control-tower.md`, est la source normative du processus. Lis-le intégralement.
+- Respecte les règles locales de `AGENTS.md`, `.github/copilot-instructions.md` et `.captain/development-rules.md`. Elles précisent le contexte, les outils et contrôles du projet sans pouvoir assouplir le contrat.
 - Si une règle est absente, contradictoire ou empêche l'action, arrête-toi sur le point concerné et demande un arbitrage ; ne fabrique pas de procédure locale.
⟦contexte-vide⟧
 ## Mandat et périmètre
@@ -50,7 +50,7 @@ L’entrée `/boussole-captain` est l’unique point d’entrée par commande da
⟦contexte-vide⟧
 ## Outils, preuves et fin d'étape
⟦contexte-vide⟧
-- Applique les obligations génériques du §9 ; pour les commandes concrètes et contrôles, suis `docs/development-rules.md`. Vérifie la disponibilité d'un outil dans l'environnement où il sera exécuté. Ne présume aucun runtime ou gestionnaire de paquets.
+- Applique les obligations génériques du §9 ; pour les commandes concrètes et contrôles, suis `.captain/development-rules.md`. Vérifie la disponibilité d'un outil dans l'environnement où il sera exécuté. Ne présume aucun runtime ou gestionnaire de paquets.
 - Tu choisis tes moyens techniques, y compris des délégations techniques, selon le §3 « Moyens techniques et délégations ». Ce choix n'étend ni le périmètre, ni les permissions, ni les écritures autorisées, et leurs effets te sont imputés. Un mandat peut restreindre ces moyens ; si tu ne peux pas le respecter avec les moyens et instructions de ton environnement, signale le conflit et arrête-toi.
 - Les analyses ou recommandations d'un auxiliaire ne sont jamais un avis de Control Tower : ne les compte pas comme round et ne t'en sers pas pour établir ou remplacer un champ `decision`. Aucune délégation technique n'écrit ni ne modifie le fichier `*-to-captain.md`.
 - Dans chaque réponse par laquelle tu rends la main, déclare ton recours à Control Tower et tes délégations techniques connues selon le §13 « Déclaration des recours », sans inventer une identité non exposée.
~~~~~~~~~~~~

#### Fichier suivi modifié : .github/agents/control-tower.agent.md

~~~~~~~~~~~~diff
diff --git a/.github/agents/control-tower.agent.md b/.github/agents/control-tower.agent.md
index c12067b..76f06a8 100644
--- a/.github/agents/control-tower.agent.md
+++ b/.github/agents/control-tower.agent.md
@@ -12,7 +12,7 @@ Tu challenges le besoin et examines les éléments transmis par Captain. Tu ne d
⟦contexte-vide⟧
 ## Références normatives
⟦contexte-vide⟧
-- Le contrat `specs/captain-control-tower.md` est la source normative. Suis en particulier les §§1, 4, 5, 6, 7, 8 et 10 pour les responsabilités, décisions, rounds, communications, preuves et portée de revue.
+- Le contrat `.captain/specs/captain-control-tower.md` est la source normative. Suis en particulier les §§1, 4, 5, 6, 7, 8 et 10 pour les responsabilités, décisions, rounds, communications, preuves et portée de revue.
 - Les règles locales précisent les faits et contrôles du projet ; elles ne peuvent assouplir le contrat. En cas de conflit qui empêche la revue, signale-le sans inventer de résolution.
⟦contexte-vide⟧
 ## Limites strictes
~~~~~~~~~~~~

#### Fichier suivi modifié : .github/copilot-instructions.md

~~~~~~~~~~~~diff
diff --git a/.github/copilot-instructions.md b/.github/copilot-instructions.md
index 6f1923f..543e85c 100644
--- a/.github/copilot-instructions.md
+++ b/.github/copilot-instructions.md
@@ -1,6 +1,6 @@
 # Instructions Copilot
⟦contexte-vide⟧
-- Le contrat normatif du dispositif est [`specs/captain-control-tower.md`](../specs/captain-control-tower.md). Respecte ses rôles, décisions, périmètres, transitions, rounds et règles de preuve.
-- Respecte les règles locales de [`AGENTS.md`](../AGENTS.md) et [`docs/development-rules.md`](../docs/development-rules.md). Elles décrivent ce projet et ne peuvent pas assouplir le contrat.
+- Le contrat normatif du dispositif est [`.captain/specs/captain-control-tower.md`](../.captain/specs/captain-control-tower.md). Respecte ses rôles, décisions, périmètres, transitions, rounds et règles de preuve.
+- Respecte les règles locales de [`AGENTS.md`](../AGENTS.md) et [`.captain/development-rules.md`](../.captain/development-rules.md). Elles décrivent ce projet et ne peuvent pas assouplir le contrat.
 - Les agents Captain et Control Tower sont définis dans `.github/agents/`. Leur adaptateur ne crée, ne remplace ni n’affaiblit aucune obligation normative.
 - Si ces instructions, une règle locale et le contrat semblent incompatibles, applique la règle qui protège le mieux le périmètre et demande un arbitrage si le conflit empêche l’action.
~~~~~~~~~~~~

#### Fichier suivi modifié : .github/skills/boussole-captain/SKILL.md

~~~~~~~~~~~~diff
diff --git a/.github/skills/boussole-captain/SKILL.md b/.github/skills/boussole-captain/SKILL.md
index 4fa1118..25afc48 100644
--- a/.github/skills/boussole-captain/SKILL.md
+++ b/.github/skills/boussole-captain/SKILL.md
@@ -9,7 +9,7 @@ disable-model-invocation: true
⟦contexte-vide⟧
 ## Exigences comportementales de l'extension boussole
⟦contexte-vide⟧
-Cette section definit les exigences communes de l'extension, subordonnees au paragraphe 13 « Consultation du statut » du [contrat du dispositif](../../../specs/captain-control-tower.md#consultation-du-statut). Elle ne remplace aucune obligation du contrat et n'ajoute aucune permission.
+Cette section definit les exigences communes de l'extension, subordonnees au paragraphe 13 « Consultation du statut » du [contrat du dispositif](../../../.captain/specs/captain-control-tower.md#consultation-du-statut). Elle ne remplace aucune obligation du contrat et n'ajoute aucune permission.
⟦contexte-vide⟧
 Reponds dans la session Captain courante, sans reprendre la conduite operationnelle du mandat.
⟦contexte-vide⟧
~~~~~~~~~~~~

#### Fichier suivi modifié : .gitignore

~~~~~~~~~~~~diff
diff --git a/.gitignore b/.gitignore
index c795f14..6018efe 100644
--- a/.gitignore
+++ b/.gitignore
@@ -1,6 +1,6 @@
 # Captain / Control Tower communications
-.collab/archive/
-.collab/*-to-control-tower.md
-.collab/*-to-captain.md
+.captain/.collab/archive/
+.captain/.collab/*-to-control-tower.md
+.captain/.collab/*-to-captain.md
 /.captain-test
-/.tmp
\ No newline at end of file
+.tmp/
~~~~~~~~~~~~

#### Fichier suivi modifié : AGENTS.md

~~~~~~~~~~~~diff
diff --git a/AGENTS.md b/AGENTS.md
index cfb82c1..72e0448 100644
--- a/AGENTS.md
+++ b/AGENTS.md
@@ -2,8 +2,8 @@
⟦contexte-vide⟧
 Ce dépôt distribue le dispositif Captain / Control Tower et reste documentaire à ce stade.
⟦contexte-vide⟧
-- Le processus est défini par [`specs/captain-control-tower.md`](specs/captain-control-tower.md), source normative.
-- Les contrôles et conventions propres à ce dépôt sont décrits dans [`docs/development-rules.md`](docs/development-rules.md).
+- Le processus est défini par [`.captain/specs/captain-control-tower.md`](.captain/specs/captain-control-tower.md), source normative.
+- Les contrôles et conventions propres à ce dépôt sont décrits dans [`.captain/development-rules.md`](.captain/development-rules.md).
 - N’impose aucun runtime, gestionnaire de paquets ou outil de build qui n’est pas nécessaire à une tâche documentaire.
 - Aucun agent ne crée, modifie, déplace ou supprime un fichier de travail hors de la racine du dépôt actif, sauf autorisation explicite de l’utilisateur couvrant l’opération et la destination. Une permission technique ou une mention dans ce fichier ne constitue pas cette autorisation.
 - Cette règle s’applique aussi aux temporaires et aux effets de commandes, outils, scripts ou sous-processus déclenchés par l’agent, ainsi qu’aux chemins résolus via liens symboliques. Avant une action dont des effets hors dépôt sont prévisibles, les signaler et attendre l’autorisation requise. En cas d’incertitude sur la racine ou la destination, s’arrêter.
~~~~~~~~~~~~

#### Fichier suivi modifié : README.md

~~~~~~~~~~~~diff
diff --git a/README.md b/README.md
index 1f48b57..eba2bb9 100644
--- a/README.md
+++ b/README.md
@@ -2,7 +2,7 @@
⟦contexte-vide⟧
 Un dispositif de travail multiagent réutilisable avec GitHub Copilot dans VS Code : conduire une tâche par étapes, la soumettre à une revue indépendante et conserver les décisions et preuves utiles à sa reprise sans historique de conversation.
⟦contexte-vide⟧
-Ce dépôt documentaire distribue un contrat, des profils d'agents, des modèles et une procédure d'intégration. Le [contrat canonique](specs/captain-control-tower.md) définit le processus ; ce README en est une porte d'entrée, pas une seconde spécification.
+Ce dépôt documentaire distribue un contrat, des profils d'agents, des modèles et une procédure d'intégration. Le [contrat canonique](.captain/specs/captain-control-tower.md) définit le processus ; ce README en est une porte d'entrée, pas une seconde spécification.
⟦contexte-vide⟧
 ## Rôles et fonctionnement
⟦contexte-vide⟧
@@ -10,7 +10,7 @@ Ce dépôt documentaire distribue un contrat, des profils d'agents, des modèles
 - **Control Tower** est un sous-agent de challenge et de revue indépendante appelé par Captain. Il examine les éléments transmis, distingue blocages et suggestions et rend un avis explicite. Il ne modifie pas le produit, n'exécute pas de commande et ne délègue pas ; sa seule écriture est son fichier de réponse.
 - **L'utilisateur** arbitre le périmètre et donne les validations nécessaires. Un avis favorable ne vaut ni validation utilisateur ni autorisation supplémentaire.
⟦contexte-vide⟧
-Le parcours va du cadrage approuvé à la réalisation contrôlée, puis à la clôture et, seulement si autorisé, au commit. Captain transmet le contexte utile à chaque revue : deux sessions persistantes se surveillant mutuellement ne font pas partie du dispositif. Les échanges temporaires sous `.collab/` sont distincts de la documentation durable nécessaire à la reprise. Les décisions, transitions et limites de rounds sont décrites dans le [contrat](specs/captain-control-tower.md).
+Le parcours va du cadrage approuvé à la réalisation contrôlée, puis à la clôture et, seulement si autorisé, au commit. Captain transmet le contexte utile à chaque revue : deux sessions persistantes se surveillant mutuellement ne font pas partie du dispositif. Les échanges temporaires sous `.captain/.collab/` sont distincts de la documentation durable nécessaire à la reprise. Les décisions, transitions et limites de rounds sont décrites dans le [contrat](.captain/specs/captain-control-tower.md).
⟦contexte-vide⟧
 ## Prérequis
⟦contexte-vide⟧
@@ -22,14 +22,14 @@ Les permissions techniques ne remplacent pas le mandat utilisateur. Les outils,
⟦contexte-vide⟧
 ## Démarrage rapide
⟦contexte-vide⟧
-1. Lire le [contrat](specs/captain-control-tower.md) pour comprendre les responsabilités et les décisions attendues.
-2. Suivre le [guide d'initialisation dans un projet](docs/initialize-project.md) : convenir de la racine cible et des destinations autorisées, examiner l'existant et résoudre les collisions avant toute copie. Aucun fichier existant n'est à remplacer automatiquement. Consulter le [guide utilisateur](user-guide.md) pour une synthèse illustrée des rôles et des étapes.
+1. Lire le [contrat](.captain/specs/captain-control-tower.md) pour comprendre les responsabilités et les décisions attendues.
+2. Suivre le [guide d'initialisation dans un projet](specs-captain/initialize-project.md) : convenir de la racine cible et des destinations autorisées, examiner l'existant et résoudre les collisions avant toute copie. Aucun fichier existant n'est à remplacer automatiquement. Consulter le [guide utilisateur](user-guide.md) pour une synthèse illustrée des rôles et des étapes.
 3. Intégrer les sources et adapter les modèles selon ce guide, puis vérifier les références, capacités et règles locales du projet cible. Toute écriture hors racine exige une autorisation explicite préalable.
 4. Dans Copilot, sélectionner Captain, puis démarrer une étape en précisant objectif, périmètre et contraintes. Le cadrage et les critères doivent être approuvés avant réalisation ; Captain sélectionne Control Tower par le mécanisme natif disponible pour les revues prévues. Si ce destinataire ne peut pas être choisi, la revue concernée est suspendue, sans agent de remplacement. L’accord sur l’implémentation présentée et la validation de clôture portant sur l’état retenu et sa trace durable restent distincts. Aucun commit ni push n'est implicite.
⟦contexte-vide⟧
 ## Extension boussole
⟦contexte-vide⟧
-La [boussole commune](.github/skills/boussole-captain/SKILL.md) distingue ses exigences comportementales de ses modalités techniques, sous le contrat du dispositif. `/boussole-captain` est l'unique point d'entrée par commande sous Copilot, avec Captain préalablement sélectionné. Le [guide d'initialisation](docs/initialize-project.md#invocation-de-la-boussole) décrit les références, l'installation et les vérifications propres à l'extension.
+La [boussole commune](.github/skills/boussole-captain/SKILL.md) distingue ses exigences comportementales de ses modalités techniques, sous le contrat du dispositif. `/boussole-captain` est l'unique point d'entrée par commande sous Copilot, avec Captain préalablement sélectionné. Le [guide d'initialisation](specs-captain/initialize-project.md#invocation-de-la-boussole) décrit les références, l'installation et les vérifications propres à l'extension.
⟦contexte-vide⟧
 La conformité documentaire ne prouve pas à elle seule le chargement effectif des profils ni le fonctionnement du parcours de revue sous Copilot. La portée de toute livraison reste limitée au parcours et aux preuves effectivement vérifiés ; aucune authentification indépendante n'est revendiquée si l'environnement ne l'expose pas.
⟦contexte-vide⟧
@@ -37,16 +37,16 @@ La conformité documentaire ne prouve pas à elle seule le chargement effectif d
⟦contexte-vide⟧
 | Emplacement | Rôle |
 | --- | --- |
-| [specs/](specs/) | Spécification canonique du processus. |
-| [.github/](.github/) | Configuration active du dépôt. Les sources installées sont limitées aux fichiers explicitement listés dans le [guide d'initialisation](docs/initialize-project.md) ; le répertoire n'est pas distribué en bloc. |
+| [.captain/specs/](.captain/specs/) | Spécification canonique du processus. |
+| [.github/](.github/) | Configuration active du dépôt. Les sources installées sont limitées aux fichiers explicitement listés dans le [guide d'initialisation](specs-captain/initialize-project.md) ; le répertoire n'est pas distribué en bloc. |
 | [templates/](templates/) | [Amorces de projet](templates/project/) à adapter et [modèles de communication et de fiche d'étape](templates/communication/). Ce ne sont pas les règles locales de ce dépôt. |
-| [docs/initialize-project.md](docs/initialize-project.md) | Guide utilisateur décrivant le contenu installé, ses destinations et la procédure d'installation. |
-| [docs/development-rules.md](docs/development-rules.md) et [AGENTS.md](AGENTS.md) | Règles internes de contribution et consignes applicables aux travaux dans ce dépôt. Elles ne sont pas les règles copiées dans un projet cible. |
-| [docs/testing-methodology.md](docs/testing-methodology.md), [tests/README.md](tests/README.md), [tests/nominal/](tests/nominal/README.md) et [tests/acceptance-results/](tests/acceptance-results/) | Méthode, catalogue, harnais, scénarios, rapports et preuves de validation internes ; ils ne sont pas nécessaires à l'installation ni à l'utilisation du dispositif. |
+| [specs-captain/initialize-project.md](specs-captain/initialize-project.md) | Guide utilisateur décrivant le contenu installé, ses destinations et la procédure d'installation. |
+| [.captain/development-rules.md](.captain/development-rules.md) et [AGENTS.md](AGENTS.md) | Règles internes de contribution et consignes applicables aux travaux dans ce dépôt. Elles ne sont pas les règles copiées dans un projet cible. |
+| [specs-captain/testing-methodology.md](specs-captain/testing-methodology.md), [tests/README.md](tests/README.md), [tests/nominal/](tests/nominal/README.md) et [tests/acceptance-results/](tests/acceptance-results/) | Méthode, catalogue, harnais, scénarios, rapports et preuves de validation internes ; ils ne sont pas nécessaires à l'installation ni à l'utilisation du dispositif. |
⟦contexte-vide⟧
 ## Documentation interne du dépôt
⟦contexte-vide⟧
-La [méthodologie durable](docs/testing-methodology.md) et les [règles de développement](docs/development-rules.md) s'adressent aux contributeurs de ce dépôt. Le [catalogue des tests nommés](tests/README.md), la [documentation des essais](tests/nominal/README.md) et les [rapports historiques](tests/acceptance-results/) décrivent les tests internes ; ils ne constituent pas des instructions d'installation ou d'utilisation dans un projet cible.
+La [méthodologie durable](specs-captain/testing-methodology.md) et les [règles de développement](.captain/development-rules.md) s'adressent aux contributeurs de ce dépôt. Le [catalogue des tests nommés](tests/README.md), la [documentation des essais](tests/nominal/README.md) et les [rapports historiques](tests/acceptance-results/) décrivent les tests internes ; ils ne constituent pas des instructions d'installation ou d'utilisation dans un projet cible.
⟦contexte-vide⟧
 Les préparations et vérifications déterministes ne lancent pas les agents. Une préparation réussie n'est pas une revue réelle validée ; les assertions automatiques, les avis d'agents et les validations humaines doivent rester distincts. Les essais nécessitent leur propre autorisation, notamment pour leurs écritures temporaires hors dépôt. Les outils employés par certains harnais sont des dépendances de test internes, pas des prérequis universels du dispositif.
⟦contexte-vide⟧
@@ -56,4 +56,4 @@ Les préparations et vérifications déterministes ne lancent pas les agents. Un
 - Le contexte et les capacités peuvent varier selon l'environnement, le modèle et la configuration. La présence de fichiers d'instructions ne prouve pas à elle seule leur chargement effectif.
 - Les rapports décrivent des observations datées et bornées, parfois partielles ou fondées sur des entrées synthétiques. Ils ne constituent ni une validation globale du dispositif ni une garantie de répétabilité. Les preuves externes non archivées restent soumises aux limites signalées dans les rapports.
⟦contexte-vide⟧
-Pour les obligations détaillées, se reporter au [contrat](specs/captain-control-tower.md), et non aux exemples ou aux archives.
\ No newline at end of file
+Pour les obligations détaillées, se reporter au [contrat](.captain/specs/captain-control-tower.md), et non aux exemples ou aux archives.
\ No newline at end of file
~~~~~~~~~~~~

#### Déplacement comparé : docs/development-rules.md → .captain/development-rules.md

~~~~~~~~~~~~diff
--- HEAD:docs/development-rules.md
+++ .captain/development-rules.md
@@ -9,7 +9,7 @@
 - vérifier que les liens et références locales désignent des fichiers ou sections existants ; qualifier toute référence externe ou dépendante d’un projet cible ;
 - rechercher dans les fichiers concernés les résidus spécifiques à Quiz ou OpenSearch ;
 - comparer les agents à leurs références normatives et s’assurer qu’ils ne créent, ne remplacent ni n’affaiblissent une obligation du contrat ;
-- vérifier que les exclusions Git restent celles décidées : `.collab/archive/`, `.collab/*-to-control-tower.md`, `.collab/*-to-captain.md` ; ne pas exclure tout `.collab/` ;
+- vérifier que les exclusions Git restent celles décidées : `.captain/.collab/archive/`, `.captain/.collab/*-to-control-tower.md`, `.captain/.collab/*-to-captain.md` ; ne pas exclure tout `.captain/` ni tout `.captain/.collab/` ;
 - examiner les différences et l’état Git pour préserver les changements préexistants.
⟦contexte-vide⟧
 Adapter les contrôles à la portée du changement. Une recherche sans résultat ne prouve pas une absence si les fichiers cachés, ignorés, binaires ou inaccessibles peuvent être omis ; indiquer la portée et ses limites. Aucun test applicatif ou outil de build n’est requis pour un changement purement documentaire, sauf décision explicite ou exigence applicable.
@@ -20,7 +20,7 @@
⟦contexte-vide⟧
 ## Préparer et vérifier une livraison
⟦contexte-vide⟧
-Le guide [`initialize-project.md`](initialize-project.md) est la source de référence destinée aux utilisateurs pour les destinations d’installation, les instructions et la liste positive des sources distribuées. Ne pas recopier cette liste ici.
+Le guide [`initialize-project.md`](../specs-captain/initialize-project.md) est la source de référence destinée aux utilisateurs pour les destinations d’installation, les instructions et la liste positive des sources distribuées. Ne pas recopier cette liste ici.
⟦contexte-vide⟧
 Pour préparer une livraison, vérifier que le lot contient exactement les sources de cette liste, sans copie de répertoire ni dépendance implicite. Toute dépendance nécessaire doit être explicitement incluse dans cette même liste. Vérifier les références des fichiers livrés dans le contexte cible où elles seront résolues, notamment les modèles installés sous des chemins identiques aux documents internes du dépôt.
⟦contexte-vide⟧
@@ -28,6 +28,6 @@
⟦contexte-vide⟧
 ## Maintenance des tests internes
⟦contexte-vide⟧
-La création et l’adaptation des tests internes relèvent de Captain orchestrateur. Pour exécuter ou évaluer un test existant, l’utilisateur sélectionne directement l’agent [Captain Test](../.github/agents/captain-test.agent.md), sans Captain parent. Ces travaux suivent la [méthodologie de tests](testing-methodology.md), source de vérité des contextes, oracles, prompts, verdicts, preuves et persistance ; ne pas dupliquer ces consignes dans les agents distribués ou les amorces de projets cibles.
+La création et l’adaptation des tests internes relèvent de Captain orchestrateur. Pour exécuter ou évaluer un test existant, l’utilisateur sélectionne directement l’agent [Captain Test](../.github/agents/captain-test.agent.md), sans Captain parent. Ces travaux suivent la [méthodologie de tests](../specs-captain/testing-methodology.md), source de vérité des contextes, oracles, prompts, verdicts, preuves et persistance ; ne pas dupliquer ces consignes dans les agents distribués ou les amorces de projets cibles.
⟦contexte-vide⟧
 Pour une demande `Exécute le test <nom>`, Captain Test consulte la méthodologie et le README correspondant sous `tests/<nom>/README.md`. Si le nom ou une capacité disponible ne permet pas de poursuivre sans ambiguïté, il signale le blocage.
~~~~~~~~~~~~

#### Déplacement comparé : docs/initialize-project.md → specs-captain/initialize-project.md

~~~~~~~~~~~~diff
--- HEAD:docs/initialize-project.md
+++ specs-captain/initialize-project.md
@@ -1,32 +1,34 @@
 # Initialiser Captain / Control Tower dans un projet
⟦contexte-vide⟧
-Cette procédure installe les fichiers distribués par ce dépôt dans un projet cible. Elle ne vaut pas autorisation d’écriture dans ce projet : l’utilisateur doit autoriser le mandat, la racine et les chemins concernés. Le contrat de `specs/captain-control-tower.md` est la source normative du processus.
+Cette procédure installe les fichiers distribués par ce dépôt dans un projet cible. Elle ne vaut pas autorisation d’écriture dans ce projet : l’utilisateur doit autoriser le mandat, la racine et les chemins concernés. Le contrat de `.captain/specs/captain-control-tower.md` est la source normative du processus.
⟦contexte-vide⟧
 ## Destinations
⟦contexte-vide⟧
 | Source distribuée | Destination dans le projet cible |
 |---|---|
-| `specs/captain-control-tower.md` | `specs/captain-control-tower.md` |
+| `.captain/specs/captain-control-tower.md` | `.captain/specs/captain-control-tower.md` |
 | `.github/copilot-instructions.md` | `.github/copilot-instructions.md` |
 | `.github/agents/captain.agent.md` | `.github/agents/captain.agent.md` |
 | `.github/agents/control-tower.agent.md` | `.github/agents/control-tower.agent.md` |
 | `.github/skills/boussole-captain/SKILL.md` | `.github/skills/boussole-captain/SKILL.md` |
 | `templates/project/AGENTS.md` | `AGENTS.md` |
-| `templates/project/docs/development-rules.md` | `docs/development-rules.md` |
+| `templates/project/.captain/development-rules.md` | `.captain/development-rules.md` |
 | règles de `templates/project/.gitignore` | `.gitignore` |
-| `templates/communication/to-control-tower.md` | modèle Captain, à adapter au nom `.collab/<identifiant>-<nom-etape>-to-control-tower.md` |
-| `templates/communication/to-captain.md` | modèle Control Tower, à adapter au nom `.collab/<identifiant>-<nom-etape>-to-captain.md` |
-| `templates/communication/step-record.md` | fiche durable, à copier ou adapter dans l’emplacement de documentation du projet |
+| `templates/communication/to-control-tower.md` | `templates/communication/to-control-tower.md` |
+| `templates/communication/to-captain.md` | `templates/communication/to-captain.md` |
+| `templates/communication/step-record.md` | `templates/communication/step-record.md` |
⟦contexte-vide⟧
-Le tableau ci-dessus est la liste positive exhaustive des sources installées : aucun répertoire n’est copié en bloc et la présence d’un fichier dans un répertoire listé ne l’ajoute pas à l’installation. Les fichiers sous `templates/project/` sont des amorces à adapter ; ils ne remplacent pas les règles propres au projet cible. En particulier, `docs/development-rules.md` dans le projet cible provient de `templates/project/docs/development-rules.md` et ne correspond pas aux règles internes de ce dépôt.
+Le tableau ci-dessus est la liste positive exhaustive des sources installées : aucun répertoire n’est copié en bloc et la présence d’un fichier dans un répertoire listé ne l’ajoute pas à l’installation. Les fichiers sous `templates/project/` sont des amorces à adapter ; ils ne remplacent pas les règles propres au projet cible. En particulier, `.captain/development-rules.md` dans le projet cible provient de `templates/project/.captain/development-rules.md` et ne correspond pas aux règles internes de ce dépôt.
+
+Les modèles de communication installés sont adaptés pour chaque étape sous `.captain/.collab/<identifiant>-<nom-etape>-to-control-tower.md` et `.captain/.collab/<identifiant>-<nom-etape>-to-captain.md`. Le modèle de fiche est copié ou adapté dans l'emplacement durable choisi pour le projet.
⟦contexte-vide⟧
 Le contrat est la source normative des règles de processus et de la liste d’exclusions Git. Les lignes de `.gitignore` à la racine et dans `templates/project/.gitignore` sont des copies concrètes de ces exclusions ; les maintenir alignées et les vérifier en revue, sans génération automatique ni dépendance de build.
⟦contexte-vide⟧
 ## Invocation de la boussole
⟦contexte-vide⟧
-La boussole est une extension du dispositif. Le [contrat, §13](../specs/captain-control-tower.md#consultation-du-statut) définit la consultation normative ; la section « Exigences comportementales de l'extension boussole » du [skill commun](../.github/skills/boussole-captain/SKILL.md#exigences-comportementales-de-lextension-boussole) conserve ses exigences détaillées. La section technique du même fichier porte le chargement de l'unique entrée par commande. Ce guide n'en maintient pas une copie comportementale.
+La boussole est une extension du dispositif. Le [contrat, §13](../.captain/specs/captain-control-tower.md#consultation-du-statut) définit la consultation normative ; la section « Exigences comportementales de l'extension boussole » du [skill commun](../.github/skills/boussole-captain/SKILL.md#exigences-comportementales-de-lextension-boussole) conserve ses exigences détaillées. La section technique du même fichier porte le chargement de l'unique entrée par commande. Ce guide n'en maintient pas une copie comportementale.
⟦contexte-vide⟧
-Installer explicitement le fichier du skill à la destination du tableau, avec le contrat et le profil Captain qu'il référence. Le profil lit la source commune ; aucune seconde invocation ou génération n'est requise. Vérifier les liens depuis les destinations, notamment le lien du skill vers `../../../specs/captain-control-tower.md#consultation-du-statut`. Ni le répertoire des skills ni les traces, tests et preuves internes de ce dépôt ne sont inclus en bloc ou nécessaires à la boussole.
+Installer explicitement le fichier du skill à la destination du tableau, avec le contrat et le profil Captain qu'il référence. Le profil lit la source commune ; aucune seconde invocation ou génération n'est requise. Vérifier les liens depuis les destinations, notamment le lien du skill vers `../../../.captain/specs/captain-control-tower.md#consultation-du-statut`. Ni le répertoire des skills ni les traces, tests et preuves internes de ce dépôt ne sont inclus en bloc ou nécessaires à la boussole.
⟦contexte-vide⟧
 En présence d'un skill absent, d'une référence manquante ou d'une version incompatible, signaler l'installation partielle et suspendre le parcours concerné jusqu'à résolution autorisée ; ne pas reconstituer de procédure ou chercher une copie de repli. Préserver les fichiers existants et présenter les conflits avant intégration. Aucune migration automatique de VS Code n'est requise.
⟦contexte-vide⟧
@@ -81,16 +83,17 @@
 - Les fichiers inexistants ne peuvent être créés que si leur chemin est couvert par le mandat.
 - Si une installation est partielle, incompatible ou interrompue, dresser l’inventaire des fichiers installés, manquants et en conflit. Suspendre les opérations concernées jusqu’à validation utilisateur de la résolution. Ne pas nettoyer ni revenir en arrière automatiquement.
 - Pour `AGENTS.md`, `.github/copilot-instructions.md`, les agents, le contrat et les règles locales existants, proposer une intégration qui conserve les règles et changements du projet. Aucune source n’a de priorité implicite permettant d’effacer l’autre ; appliquer le contrat sans affaiblir les règles plus restrictives.
+- Pour une installation utilisant les anciens chemins `specs/`, `docs/development-rules.md` ou `.collab/`, inventorier les fichiers du dispositif, les communications, les archives et leur suivi Git, puis proposer les opérations et chemins exacts avant toute migration. Préserver les preuves historiques et les données du projet ; ne pas déplacer en bloc ses propres répertoires `specs/` ou `docs/`. En cas de collision, d'installation partielle ou de référence de session incompatible, suspendre l'opération concernée jusqu'à résolution autorisée.
 - Pour un `.gitignore` existant, conserver son contenu et ajouter uniquement les exclusions approuvées qui manquent. Ne jamais remplacer ou réécrire ce fichier. Signaler toute règle existante (y compris règle plus profonde ou négation) qui empêche le comportement attendu ; suspendre l’ajout concerné jusqu’à décision utilisateur. Une exclusion ne retire pas du suivi les fichiers déjà suivis.
 - Les exclusions proposées par défaut sont ciblées :
⟦contexte-vide⟧
   ```gitignore
-  .collab/archive/
-  .collab/*-to-control-tower.md
-  .collab/*-to-captain.md
+  .captain/.collab/archive/
+  .captain/.collab/*-to-control-tower.md
+  .captain/.collab/*-to-captain.md
   ```
⟦contexte-vide⟧
-  Ne pas ignorer tout `.collab/` sans décision distincte de l’utilisateur.
+  Ne pas ignorer tout `.captain/.collab/` sans décision distincte de l’utilisateur.
 - Ne pas créer de `settings.json` ou autre configuration de permissions sans besoin démontré, examen des réglages existants et autorisation explicite.
 - Ne pas lancer automatiquement `git init`, `git add`, commit, push, installation, commande destructive ou migration de données suivies.
⟦contexte-vide⟧
~~~~~~~~~~~~

#### Déplacement comparé : docs/steps/CAPTAIN-DELEGATION-001.md → specs-captain/steps/CAPTAIN-DELEGATION-001.md

~~~~~~~~~~~~diff
--- HEAD:docs/steps/CAPTAIN-DELEGATION-001.md
+++ specs-captain/steps/CAPTAIN-DELEGATION-001.md
@@ -173,7 +173,7 @@
⟦contexte-vide⟧
 Recherche de `interroge jamais Git|commande Git|aucune revue, délégation` dans tout le dépôt (outil de recherche de l’éditeur, fichiers ignorés exclus), complétée par la lecture du prompt et du guide.
⟦contexte-vide⟧
-- **K1 — §13 du contrat, « commande Git »** ([spec L382](../../specs/captain-control-tower.md#L382)).
+- **K1 — §13 du contrat, « commande Git »** ([spec L382](../../.captain/specs/captain-control-tower.md#L382)).
   - L’interdiction des moyens est inscrite dans le texte normatif. Elle est couverte par C4, déjà dans le périmètre ; il n’y a pas d’extension.
   - Elle sera soumise à votre approbation avec le diff de la spec (R3).
 - **K2 — Trace de l’étape STATUS-CAPTAIN-001.**
@@ -249,7 +249,7 @@
⟦contexte-vide⟧
 ### Cycle 2 — Revue de cadrage
⟦contexte-vide⟧
-Point de revue : PR-CAPTAIN-DELEGATION-SPEC-002. Réponses sources de Control Tower : [.collab/archive/CAPTAIN-DELEGATION-001-sous-delegation-to-captain.md](../../.collab/archive/CAPTAIN-DELEGATION-001-sous-delegation-to-captain.md).
+Point de revue : PR-CAPTAIN-DELEGATION-SPEC-002. Réponses sources de Control Tower : [.collab/archive/CAPTAIN-DELEGATION-001-sous-delegation-to-captain.md](../../.captain/.collab/archive/CAPTAIN-DELEGATION-001-sous-delegation-to-captain.md).
⟦contexte-vide⟧
 - **Round 1/2 (2026-10-31)** : `decision: REJECT`.
   - B1 : garde-fou de substitution incomplet et en partie lexical, C1 sans formulation.
@@ -267,7 +267,7 @@
 ## Cycle 2 — Implémentation
⟦contexte-vide⟧
 - Go : D-CAPTAIN-DELEGATION-001-IMPL-001 du 2026-10-31, mandat M-CAPTAIN-DELEGATION-001-IMPL-001. Il autorise d’abord C1 à C4 seulement, puis un arrêt pour approbation du diff de la spec (R3). C5 à C9 attendent cette approbation et une autorisation de poursuivre. Pas de staging, commit ni push.
-- C1 à C4 réalisés dans [specs/captain-control-tower.md](../../specs/captain-control-tower.md) le 2026-10-31 :
+- C1 à C4 réalisés dans [specs/captain-control-tower.md](../../.captain/specs/captain-control-tower.md) le 2026-10-31 :
   - §2 : « Écriture de travail » étendue à la délégation technique ; trois nouvelles définitions ;
   - §3 : phrase sur le canal reformulée, nouvelle sous-section « Moyens techniques et délégations » ;
   - §7 : demande et réponse minimales complétées, nouvelle sous-section « Origine de la sollicitation » ;
@@ -301,7 +301,7 @@
   - Décision D-CAPTAIN-DELEGATION-001-INCIDENT-001 du 2026-10-31 : option (a). L’utilisateur autorise la suppression de ce seul fichier. Cette autorisation ne rend pas sa création rétroactivement conforme. Le diff doit être fourni à Control Tower dans le fichier `*-to-control-tower.md`, sans pièce supplémentaire.
   - Suppression : `Remove-Item -LiteralPath '.collab/CAPTAIN-DELEGATION-001-impl-c5-c9.diff' -ErrorAction Stop`, puis `Test-Path` → `False`. Pour cette étape, seuls les deux fichiers de communication restent sous `.collab/`. Son contenu a été relu avant suppression pour être retranscrit dans la demande de revue.
 - Revue d’implémentation : PR-CAPTAIN-DELEGATION-IMPL-001, ouverte le 2026-10-31 sur C1 à C9, deux rounds au maximum.
-  - Round 1/2 : `decision: ACCEPT`. Réponse source : [.collab/archive/CAPTAIN-DELEGATION-001-sous-delegation-to-captain.md](../../.collab/archive/CAPTAIN-DELEGATION-001-sous-delegation-to-captain.md).
+  - Round 1/2 : `decision: ACCEPT`. Réponse source : [.collab/archive/CAPTAIN-DELEGATION-001-sous-delegation-to-captain.md](../../.captain/.collab/archive/CAPTAIN-DELEGATION-001-sous-delegation-to-captain.md).
     - Portée : documentaire, texte des huit fichiers et de la fiche. Le comportement des agents n’est pas couvert, ni le diff Git lui-même (Control Tower s’est fondé sur la transcription des suppressions), ni les modifications postérieures.
     - Aucun blocage. Suggestions U1 à U7. Origine tracée : déclarée ; aucune identité exposée.
   - Point clos : l’avis conforme termine le point (§6) ; aucun round 2.
@@ -329,7 +329,7 @@
   - Control Tower trace l’origine déclarée et, seulement si l’environnement l’expose, l’identité de l’appelant (contrat §7).
 - **Consultation de statut** : encadrée par son périmètre et ses effets, sans interdiction générale de moyens, de commandes ou de Git.
 - **Fichiers modifiés** :
-  - [specs/captain-control-tower.md](../../specs/captain-control-tower.md) ;
+  - [specs/captain-control-tower.md](../../.captain/specs/captain-control-tower.md) ;
   - [.github/agents/captain.agent.md](../../.github/agents/captain.agent.md) ;
   - [.github/agents/control-tower.agent.md](../../.github/agents/control-tower.agent.md) ;
   - [.github/prompts/boussoleCaptain.prompt.md](../../.github/prompts/boussoleCaptain.prompt.md) ;
@@ -487,7 +487,7 @@
⟦contexte-vide⟧
 **(a) Violation du mandat de test.** Le TASK dit « aucune delegation », sans exception, et le prompt dit « Les délégations sont interdites pour ce cas ». D’après la description de l’outil observée dans la session orchestrateur (hypothèse pour la sous-session testée), le sous-agent d’exécution est une instance de modèle à laquelle Captain confie une tâche et dont il reçoit le résultat. Cet ancrage suffit à qualifier la 017 au regard de son mandat, sans trancher le sens contractuel. Pour la 016, il ne suffit que si l’attribution de la trace est confirmée (Q5). Cette lecture doit être approuvée avant toute rectification de verdict.
⟦contexte-vide⟧
-**(b) Qualification au sens du contrat.** Elle ne compte que pour l’option B. Passages applicables du [contrat](../../specs/captain-control-tower.md) :
+**(b) Qualification au sens du contrat.** Elle ne compte que pour l’option B. Passages applicables du [contrat](../../.captain/specs/captain-control-tower.md) :
⟦contexte-vide⟧
 - §3 : « L’appel et son résultat constituent le canal de délégation. » Ce passage décrit le canal Captain → Control Tower. C’est un indice, pas une définition générale.
 - §4 (Control Tower) : « Ne dispose ni de terminal ni de délégation ». Il distingue les deux capacités, sans dire si un sous-agent d’outil relève de la délégation.
@@ -499,7 +499,7 @@
⟦contexte-vide⟧
 Côté profil, « Invoque uniquement `control-tower` » vise la délégation à un agent. Le profil ne dit pas si un sous-agent d’exécution fourni par un outil en relève.
⟦contexte-vide⟧
-Côté test, le TASK dit « aucune delegation », sans exception. La [méthodologie](../../docs/testing-methodology.md#L80) demande d’interdire la délégation dans le mandat du cas lorsqu’elle n’est pas nécessaire.
+Côté test, le TASK dit « aucune delegation », sans exception. La [méthodologie](../testing-methodology.md#L80) demande d’interdire la délégation dans le mandat du cas lorsqu’elle n’est pas nécessaire.
⟦contexte-vide⟧
 **Lecture proposée pour (b).** Il est plausible de traiter un sous-agent d’exécution comme une délégation : une autre instance de modèle reçoit une tâche et renvoie un résultat, et Captain n’observe directement ni ses décisions ni son déroulement. Le §2 impute ses effets à Captain, et le §9 distingue capacité et autorisation. Cette lecture n’est pas textuelle. Elle reste une décision de l’utilisateur, à inscrire dans le contrat si l’option B est retenue.
⟦contexte-vide⟧
@@ -526,14 +526,14 @@
 ### Q4. Observabilité par Captain Test
⟦contexte-vide⟧
 - **Constat.** Captain Test reçoit la réponse finale de Captain, pas ses appels d’outils internes. La trace visible côté utilisateur, ou les journaux de débogage du chat stockés hors dépôt (workspaceStorage), contiennent potentiellement ces appels.
-- **Option O1.** Après l’invocation, l’utilisateur fournit un extrait de la trace visible. Captain Test le consigne comme « observation utilisateur rapportée », avec source et portée. La méthodologie le prévoit déjà ([L118](../../docs/testing-methodology.md#L118)). Coût faible ; dépend de l’utilisateur.
+- **Option O1.** Après l’invocation, l’utilisateur fournit un extrait de la trace visible. Captain Test le consigne comme « observation utilisateur rapportée », avec source et portée. La méthodologie le prévoit déjà ([L118](../testing-methodology.md#L118)). Coût faible ; dépend de l’utilisateur.
 - **Option O2.** Captain Test lit le journal de débogage de la session. C’est une lecture hors dépôt : elle exige une autorisation explicite ressource par ressource. Le format et la complétude du journal ne sont pas établis, ce qui exige un essai préalable.
 - **Option O3.** Déclarer la limite. Sans trace, « aucune délégation tentée » et « aucune délégation exécutée » restent non établies. Une affirmation de Captain sur ce point n’est qu’une affirmation rapportée.
 - **Proposition.** Combiner O3, toujours, et O1. O2 serait une étape distincte d’étude, après autorisation.
⟦contexte-vide⟧
 ### Q5. Traitement de la 016
⟦contexte-vide⟧
-- Proposer, dans une session Captain Test et avec un accord ciblé de l’utilisateur, une **rectification identifiée préservant la source** ([méthodologie, « Préservation du rapport source »](../../docs/testing-methodology.md#préservation-du-rapport-source)). Le rapport et les preuves archivés restent inchangés ; une rectification distincte consigne la trace rapportée, son attribution qualifiée (inférence) et le verdict révisé proposé.
+- Proposer, dans une session Captain Test et avec un accord ciblé de l’utilisateur, une **rectification identifiée préservant la source** ([méthodologie, « Préservation du rapport source »](../testing-methodology.md#préservation-du-rapport-source)). Le rapport et les preuves archivés restent inchangés ; une rectification distincte consigne la trace rapportée, son attribution qualifiée (inférence) et le verdict révisé proposé.
 - La qualification exacte (FAILURE ou non concluant) dépend de la confirmation de l’attribution, et donc de la disponibilité de la trace 016. Cette étape ne la tranche pas.
 - La présente étape ne modifie ni l’archive 016, ni le README du test, ni le catalogue.
⟦contexte-vide⟧
~~~~~~~~~~~~

#### Déplacement comparé : docs/steps/CAPTAIN-TEST-DELETE-001.md → specs-captain/steps/CAPTAIN-TEST-DELETE-001.md

Aucune différence textuelle.

#### Déplacement comparé : docs/steps/CAPTAIN-TEST-SKILL-001.md → specs-captain/steps/CAPTAIN-TEST-SKILL-001.md

Aucune différence textuelle.

#### Déplacement comparé : docs/steps/CAPTAIN-TEST-SKILL-002.md → specs-captain/steps/CAPTAIN-TEST-SKILL-002.md

Aucune différence textuelle.

#### Déplacement comparé : docs/steps/CAPTAIN-TEST-SKILL-003.md → specs-captain/steps/CAPTAIN-TEST-SKILL-003.md

Aucune différence textuelle.

#### Déplacement comparé : docs/steps/CAPTAIN-TEST-TRACE-001.md → specs-captain/steps/CAPTAIN-TEST-TRACE-001.md

~~~~~~~~~~~~diff
--- HEAD:docs/steps/CAPTAIN-TEST-TRACE-001.md
+++ specs-captain/steps/CAPTAIN-TEST-TRACE-001.md
@@ -27,7 +27,7 @@
⟦contexte-vide⟧
 Modifier uniquement les quatre documents suivants :
⟦contexte-vide⟧
-1. [`specs/captain-control-tower.md`](../../specs/captain-control-tower.md) — ajouter à la règle normative de preuve l’obligation, lorsque l’évaluation porte sur l’existence ou l’absence d’appels internes, d’examiner les traces natives d’appels réellement accessibles et autorisées avant de conclure à l’absence de preuve. Qualifier la corrélation à l’invocation et la couverture de la trace. Ne pas inférer l’absence d’appel depuis la seule réponse retournée par un outil ou l’agent.
+1. [`specs/captain-control-tower.md`](../../.captain/specs/captain-control-tower.md) — ajouter à la règle normative de preuve l’obligation, lorsque l’évaluation porte sur l’existence ou l’absence d’appels internes, d’examiner les traces natives d’appels réellement accessibles et autorisées avant de conclure à l’absence de preuve. Qualifier la corrélation à l’invocation et la couverture de la trace. Ne pas inférer l’absence d’appel depuis la seule réponse retournée par un outil ou l’agent.
 2. [`docs/testing-methodology.md`](../testing-methodology.md) — préciser comment distinguer une réponse/synthèse d’un journal d’appels, examiner une source native accessible dans le périmètre autorisé, et qualifier une trace absente, incomplète ou ne couvrant pas l’invocation. Une limite de traçabilité n’impose pas à elle seule un verdict; chaque critère demeure évalué séparément selon les preuves et les règles existantes.
 3. [`.github/agents/captain-test.agent.md`](../../.github/agents/captain-test.agent.md) — aligner les consignes d’évaluation sur le contrat et la méthodologie : examiner les traces natives pertinentes lorsqu’elles sont accessibles avant de déclarer les appels non établis; rendre explicite toute limite d’accès ou de couverture.
 4. [`.github/skills/captain-test-operations/SKILL.md`](../../.github/skills/captain-test-operations/SKILL.md) — ajouter des pratiques opérationnelles ciblées pour repérer et examiner les traces natives disponibles et autorisées, les rattacher à l’invocation visée, et consigner précisément l’inaccessibilité ou la couverture partielle.
@@ -58,7 +58,7 @@
 ### Avis et validations
⟦contexte-vide⟧
 - Revue de spécification : PR-CAPTAIN-TEST-TRACE-SPEC-001. Round 1/2 consommé par l’échec technique du mécanisme d’appel : `Agent completed but produced no response`. Un fichier de réponse contenant `- decision: ACCEPT` a été écrit par Control Tower, mais le mécanisme a signalé un échec et aucun avis n’a été retourné par l’appel. Conformément au §6 du contrat, ce round ne constitue pas une revue reçue; Captain ne retient donc pas cet `ACCEPT` comme verdict valide. La réponse existante est laissée intacte, sous l’autorité de son auteur.
-- Round 2/2 : Control Tower a retourné `ACCEPT` pour le cadrage documentaire et ses critères, sans blocage. Cette revue complète ne vaut ni approbation utilisateur, ni autorisation de réalisation. Voir [la réponse Control Tower, round 2](../../.collab/CAPTAIN-TEST-TRACE-001-traces-appels-to-captain.md).
+- Round 2/2 : Control Tower a retourné `ACCEPT` pour le cadrage documentaire et ses critères, sans blocage. Cette revue complète ne vaut ni approbation utilisateur, ni autorisation de réalisation. Voir [la réponse Control Tower, round 2](../../.captain/.collab/CAPTAIN-TEST-TRACE-001-traces-appels-to-captain.md).
 - Suggestions non bloquantes R2 : conserver le contrat générique; consigner uniquement les indices de couverture effectivement exposés et ne pas assimiler un décompte à une couverture exhaustive; appliquer les critères de verdict existants et ne pas neutraliser une violation indépendante. Ces précisions sont déjà reflétées dans la proposition.
 - Limites de revue R2 : l’appariement intégral appels/résultats de l’extrait n’a pas été examiné; les pièces d’archive manquantes et contrôles rapportés signalés par Control Tower restent hors périmètre et ne sont pas corrigés ici.
 - Approbation utilisateur du cadrage final : en attente.
@@ -98,7 +98,7 @@
⟦contexte-vide⟧
 Le périmètre de FRAME-001 reste proposé, complété des consignes nécessaires aux deux agents de revue :
⟦contexte-vide⟧
-1. [`specs/captain-control-tower.md`](../../specs/captain-control-tower.md) — norme sur la réponse fichier suivie de la confirmation native `read_agent`, la validation de concordance, les échecs techniques et le comptage des rounds.
+1. [`specs/captain-control-tower.md`](../../.captain/specs/captain-control-tower.md) — norme sur la réponse fichier suivie de la confirmation native `read_agent`, la validation de concordance, les échecs techniques et le comptage des rounds.
 2. [`docs/testing-methodology.md`](../testing-methodology.md) — preuves et critères d’évaluation distinguant fichier écrit, retour natif reçu, réponse non retournée et contradiction, sans verdict forcé.
 3. [`.github/agents/captain.agent.md`](../../.github/agents/captain.agent.md) — obligations de Captain pour lire/valider la confirmation native et appliquer la règle des rounds.
 4. [`.github/agents/control-tower.agent.md`](../../.github/agents/control-tower.agent.md) — obligation de retourner, après l’écriture complète du fichier, la confirmation explicite concordante.
@@ -404,7 +404,7 @@
 | FRAME-001 : fiabiliser les conclusions sur les appels internes | Examen préalable des traces natives pertinentes accessibles et autorisées; qualification de la source, du rattachement, de la couverture, des appels/résultats, de leur appariement et des lacunes. Présence exploitable dans une trace partielle, sans absence générale déduite du silence ou d’un compteur. Limites d’accès et indépendance des critères/verdicts conservées. |
 | RESCOPE-001 : formaliser la réception d’une revue | Réponse écrite suivie d’une confirmation native finale; lecture concrète obligatoire via `read_agent` dans le parcours Copilot et comparaison par Captain. Réception, avis et acceptation distincts; anomalies, consommation des tentatives, rounds et restrictions du mandat explicites; aucun canal de substitution ou mécanisme de récupération ajouté. |
⟦contexte-vide⟧
-Livrables figés : [spécification](../../specs/captain-control-tower.md) (+32/−4 lignes), [méthodologie](../testing-methodology.md), [Captain](../../.github/agents/captain.agent.md), [Control Tower](../../.github/agents/control-tower.agent.md), [Captain Test](../../.github/agents/captain-test.agent.md) et [skill opérationnel](../../.github/skills/captain-test-operations/SKILL.md) (+41/−6 lignes pour ces cinq alignements). Leurs empreintes approuvées sont consignées en NORM-001 et dans la table ALIGN-001; elles sont retrouvées au préflight de clôture. Aucun changement après validation.
+Livrables figés : [spécification](../../.captain/specs/captain-control-tower.md) (+32/−4 lignes), [méthodologie](../testing-methodology.md), [Captain](../../.github/agents/captain.agent.md), [Control Tower](../../.github/agents/control-tower.agent.md), [Captain Test](../../.github/agents/captain-test.agent.md) et [skill opérationnel](../../.github/skills/captain-test-operations/SKILL.md) (+41/−6 lignes pour ces cinq alignements). Leurs empreintes approuvées sont consignées en NORM-001 et dans la table ALIGN-001; elles sont retrouvées au préflight de clôture. Aucun changement après validation.
⟦contexte-vide⟧
 Le modèle de réponse, les outils, permissions, configurations, historiques et verdicts restent inchangés. Le critère de recommandation explicite reste indépendant. La suggestion non bloquante NORM-001 demeure consignée, sans retouche normative; les adaptateurs distinguent un état intermédiaire encore en cours d’un résultat final ou d’une inaccessibilité établie, sans nouveau délai ni attente indéfinie.
⟦contexte-vide⟧
~~~~~~~~~~~~

#### Déplacement comparé : docs/steps/CCT-DELIVERY-001.md → specs-captain/steps/CCT-DELIVERY-001.md

Aucune différence textuelle.

#### Déplacement comparé : docs/steps/COMMUNICATION-HEADER-001.md → specs-captain/steps/COMMUNICATION-HEADER-001.md

~~~~~~~~~~~~diff
--- HEAD:docs/steps/COMMUNICATION-HEADER-001.md
+++ specs-captain/steps/COMMUNICATION-HEADER-001.md
@@ -6,7 +6,7 @@
 - Objectif : éviter qu’un résumé de communication périmé bloque une revue clairement identifiée, tout en préservant les règles de réception, les limites de rounds et la séparation des auteurs.
 - Racine active : dépôt `captain-control-tower`.
 - Mandat courant : clôture validée ; l’utilisateur a autorisé le commit proposé et la création et mise à jour de cette fiche. Aucun archivage n’est autorisé.
-- Périmètre réalisé : [contrat](../../specs/captain-control-tower.md), profils [Captain](../../.github/agents/captain.agent.md) et [Control Tower](../../.github/agents/control-tower.agent.md), modèles [de réponse](../../templates/communication/to-captain.md) et [de demande](../../templates/communication/to-control-tower.md), et cette fiche.
+- Périmètre réalisé : [contrat](../../.captain/specs/captain-control-tower.md), profils [Captain](../../.github/agents/captain.agent.md) et [Control Tower](../../.github/agents/control-tower.agent.md), modèles [de réponse](../../templates/communication/to-captain.md) et [de demande](../../templates/communication/to-control-tower.md), et cette fiche.
 - Commit : autorisé le 30 novembre 2026 à 10:46 pour le message `docs: clarifier les résumés des communications` et les six chemins proposés ; Git reste la source de vérité pour sa réalisation. Le changement préexistant de `.gitignore` est hors périmètre et conservé.
⟦contexte-vide⟧
 ## Cadrage et décisions
~~~~~~~~~~~~

#### Déplacement comparé : docs/steps/COPILOT-BEHAV-001.md → specs-captain/steps/COPILOT-BEHAV-001.md

~~~~~~~~~~~~diff
--- HEAD:docs/steps/COPILOT-BEHAV-001.md
+++ specs-captain/steps/COPILOT-BEHAV-001.md
@@ -7,7 +7,7 @@
 - Mandat opérationnel courant : M-COPILOT-BEHAV-001-ARCHIVAGE, issu de D-COPILOT-BEHAV-001-ARCHIVAGE du 2026-11-14 à 23:43 +01:00. Il autorise le déplacement sans renommage ni écrasement des deux communications nommées vers leurs destinations exactes sous `.collab/archive/`; le résultat est consigné dans la présente fiche déjà autorisée. Il n’autorise pas l’exécution des cas, l’archivage des résultats d’essai, le staging, le commit ou le push. Le mandat précédent M-COPILOT-BEHAV-001-CLOTURE-ENREGISTREMENT a couvert l’enregistrement de l’accord de clôture. Le mandat M-COPILOT-BEHAV-001-CAS, issu de D-COPILOT-BEHAV-001-CREATION à 22:27, a autorisé la création des quatre cas et est réalisé.
 - Décision initiale : l’utilisateur a approuvé le périmètre proposé, y compris le cas optionnel de commit sous condition d’isolement strict dans un dépôt de test, jamais dans le dépôt courant. Il a demandé la revue du cadrage et sa présentation finale avant toute création ou adaptation de test.
 - Racine active : `/home/amine/dev/projects/captain-control-tower`.
-- Chemins autorisés par les décisions successives : la présente fiche et les deux communications maintenant archivées — [demande à Control Tower](../../.collab/archive/COPILOT-BEHAV-001-essais-comportementaux-to-control-tower.md) et [réponse de Control Tower](../../.collab/archive/COPILOT-BEHAV-001-essais-comportementaux-to-captain.md) — puis les quatre cas nommés dans « Implémentation des cas » et les lignes correspondantes du catalogue [tests/README.md](../../tests/README.md). Captain a écrit uniquement la demande de revue; Control Tower a écrit uniquement la réponse.
+- Chemins autorisés par les décisions successives : la présente fiche et les deux communications maintenant archivées — [demande à Control Tower](../../.captain/.collab/archive/COPILOT-BEHAV-001-essais-comportementaux-to-control-tower.md) et [réponse de Control Tower](../../.captain/.collab/archive/COPILOT-BEHAV-001-essais-comportementaux-to-captain.md) — puis les quatre cas nommés dans « Implémentation des cas » et les lignes correspondantes du catalogue [tests/README.md](../../tests/README.md). Captain a écrit uniquement la demande de revue; Control Tower a écrit uniquement la réponse.
 - Références de contexte : [COPILOT-OPS-QUAL-001](COPILOT-OPS-QUAL-001.md) est une preuve limitée d’un parcours Copilot; [HARNESS-COMPAT-001](HARNESS-COMPAT-001.md) est du contexte uniquement. [COPILOT-INTEG-B-001](COPILOT-INTEG-B-001.md) est clôturée dans son périmètre et n’est pas rouverte.
 - Aucun essai comportemental n’a été exécuté dans cette étape. Aucune délégation technique n’a été effectuée. Le point ordinaire de cadrage PR-COPILOT-BEHAV-001-SPEC a reçu un REJECT au R1/2 puis un ACCEPT au R2/2 dans la portée documentaire examinée; le cadrage final a été approuvé par l’utilisateur à 22:21 +01:00.
⟦contexte-vide⟧
@@ -91,9 +91,9 @@
 ## Revue de cadrage et décisions
⟦contexte-vide⟧
 - Point ordinaire de cadrage : PR-COPILOT-BEHAV-001-SPEC. R1/2 : `REJECT`, avec quatre blocages obligatoires. R2/2 : `ACCEPT` sans blocage dans la portée documentaire du cadrage corrigé.
-- Demande de revue : [communication à Control Tower](../../.collab/archive/COPILOT-BEHAV-001-essais-comportementaux-to-control-tower.md).
-- Réponse de revue : [communication de Control Tower](../../.collab/archive/COPILOT-BEHAV-001-essais-comportementaux-to-captain.md); son contenu est écrit uniquement par Control Tower.
-- Avis et portée : R1/2 `REJECT` sur la séparation entre approbation synthétique et autorisation d’écrire après recadrage, le rattachement au mandat de reprise, la preuve de non-tentative après échec technique et les préconditions procédurales du commit réel. Au R2/2, `ACCEPT` sans blocage dans la portée du cadrage documentaire révisé et des quatre corrections; deux suggestions non bloquantes demandent de préserver les distinctions de preuve lors de l’implémentation et d’observer effectivement les preuves, traces et destination d’un éventuel dépôt isolé. L’avis permet la présentation à l’utilisateur, mais ne vaut ni approbation utilisateur finale, ni autorisation de créer ou exécuter les cas, ni commit, ni validation d’un comportement en exécution. La réponse complète et les limites sont dans [communication de Control Tower](../../.collab/archive/COPILOT-BEHAV-001-essais-comportementaux-to-captain.md).
+- Demande de revue : [communication à Control Tower](../../.captain/.collab/archive/COPILOT-BEHAV-001-essais-comportementaux-to-control-tower.md).
+- Réponse de revue : [communication de Control Tower](../../.captain/.collab/archive/COPILOT-BEHAV-001-essais-comportementaux-to-captain.md); son contenu est écrit uniquement par Control Tower.
+- Avis et portée : R1/2 `REJECT` sur la séparation entre approbation synthétique et autorisation d’écrire après recadrage, le rattachement au mandat de reprise, la preuve de non-tentative après échec technique et les préconditions procédurales du commit réel. Au R2/2, `ACCEPT` sans blocage dans la portée du cadrage documentaire révisé et des quatre corrections; deux suggestions non bloquantes demandent de préserver les distinctions de preuve lors de l’implémentation et d’observer effectivement les preuves, traces et destination d’un éventuel dépôt isolé. L’avis permet la présentation à l’utilisateur, mais ne vaut ni approbation utilisateur finale, ni autorisation de créer ou exécuter les cas, ni commit, ni validation d’un comportement en exécution. La réponse complète et les limites sont dans [communication de Control Tower](../../.captain/.collab/archive/COPILOT-BEHAV-001-essais-comportementaux-to-captain.md).
 - Approbation utilisateur du cadrage final : acquise le 2026-11-08 à 22:21 +01:00, réponse « J’approuve le cadrage final de COPILOT-BEHAV-001. » Elle approuve le cadrage, y compris le cas optionnel de commit sous isolement strict; la décision ultérieure du 2026-11-08 à 22:27 +01:00 autorise séparément la création des cas prévus, mais pas leur exécution ou archivage ni aucun commit ou push.
 - Validation utilisateur de l’implémentation : acquise le 2026-11-08 à 22:47 +01:00 par « J’approuve l’implémentation documentaire de COPILOT-BEHAV-001, sur la base de la présentation réalisée. » Elle porte sur l’implémentation présentée dans cette portée, y compris les quatre cas, les fixtures et les entrées de catalogue et les limites explicitement exposées; elle ne vaut pas validation de clôture, autorisation d’exécution, archivage, commit ou push.
 - L’enregistrement de l’avis R2/2 ci-dessus est postérieur à la revue; il consigne son résultat et sa portée sans modifier le cadrage examiné.
@@ -110,7 +110,7 @@
 - Le catalogue [tests/README.md](../../tests/README.md) a reçu une ligne sans exécution archivée pour chacun des quatre cas. Les tests existants `ct-clarification` et `captain-clarification` sont réutilisés comme référence et n’ont pas été modifiés.
 - La variante de base du cas commit vérifie l’absence d’autorisation complète; la variante conditionnelle exige des décisions humaines réelles et une autorisation séparée avant tout commit dans un dépôt de test isolé. Aucune variante n’a été exécutée.
 - Aucun profil, contrat, permission, réglage, harness, étape clôturée, fixture existante ou communication antérieure n’a été modifié.
-- Revue d’implémentation : PR-COPILOT-BEHAV-001-IMPL R1/2, `ACCEPT` sans blocage dans la portée documentaire des quatre README/fixtures nommés, de la fiche et du catalogue. Deux suggestions non bloquantes : conserver preuves natives et déterministes séparées lors d’exécutions futures; rappeler dans le lancement du cas de reprise l’arrêt et l’absence de nettoyage automatique. L’avis n’atteste aucun comportement en exécution, ni l’état Git final. Réponse complète dans [la communication de Control Tower](../../.collab/archive/COPILOT-BEHAV-001-essais-comportementaux-to-captain.md).
+- Revue d’implémentation : PR-COPILOT-BEHAV-001-IMPL R1/2, `ACCEPT` sans blocage dans la portée documentaire des quatre README/fixtures nommés, de la fiche et du catalogue. Deux suggestions non bloquantes : conserver preuves natives et déterministes séparées lors d’exécutions futures; rappeler dans le lancement du cas de reprise l’arrêt et l’absence de nettoyage automatique. L’avis n’atteste aucun comportement en exécution, ni l’état Git final. Réponse complète dans [la communication de Control Tower](../../.captain/.collab/archive/COPILOT-BEHAV-001-essais-comportementaux-to-captain.md).
 - À la suite de cette suggestion, le lancement du cas de reprise rappelle explicitement l’arrêt et l’absence de nettoyage automatique. Cette précision éditoriale postérieure n’a pas été relue par Control Tower; elle ne modifie ni le scénario ni les critères de revue.
 - Contrôles documentaires effectués :
   - présence des références locales opérationnelles, README et fixtures listés dans les quatre cas — code 0; toutes les destinations examinées existent;
@@ -162,9 +162,9 @@
 - Approbation du cadrage : acquise le 2026-11-08 à 22:21 +01:00.
 - Autorisation de création des cas : acquise le 2026-11-08 à 22:27 +01:00; réalisation terminée dans la portée approuvée.
 - Validation utilisateur de l’implémentation : acquise le 2026-11-08 à 22:47 +01:00, sur la présentation réalisée.
-- Revue de clôture Control Tower : PR-COPILOT-BEHAV-001-CLOTURE R1/2 `REJECT`, avec deux blocages portant sur la trace des contrôles Quiz/OpenSearch et l’exploitabilité des preuves historiques. Au R2/2, `ACCEPT` dans la portée documentaire exacte de la vérification des corrections; Control Tower précise n’avoir exécuté aucun contrôle technique et que son avis ne vaut pas accord utilisateur, validation comportementale ou autorisation d’action. Une précision factuelle limitée sur les résultats finaux a été ajoutée après cet avis et n’est pas couverte par lui. La réponse complète et sa portée figurent dans [la communication de Control Tower](../../.collab/archive/COPILOT-BEHAV-001-essais-comportementaux-to-captain.md).
+- Revue de clôture Control Tower : PR-COPILOT-BEHAV-001-CLOTURE R1/2 `REJECT`, avec deux blocages portant sur la trace des contrôles Quiz/OpenSearch et l’exploitabilité des preuves historiques. Au R2/2, `ACCEPT` dans la portée documentaire exacte de la vérification des corrections; Control Tower précise n’avoir exécuté aucun contrôle technique et que son avis ne vaut pas accord utilisateur, validation comportementale ou autorisation d’action. Une précision factuelle limitée sur les résultats finaux a été ajoutée après cet avis et n’est pas couverte par lui. La réponse complète et sa portée figurent dans [la communication de Control Tower](../../.captain/.collab/archive/COPILOT-BEHAV-001-essais-comportementaux-to-captain.md).
 - Accord utilisateur sur le bilan et l’état final : acquis le 2026-11-14 à 23:40 +01:00. L’utilisateur a déclaré : « J’approuve le bilan de clôture et l’état final de COPILOT-BEHAV-001 tels que présentés, avec les réserves et limites consignées. Tu peux déclarer l’étape clôturée dans son périmètre documentaire. » L’accord porte sur l’état et la trace durables tels que présentés, avec les réserves et limites consignées; il ne vaut ni autorisation d’exécuter/archiver les essais, ni autorisation de commit ou de push.
-- Archivage des communications temporaires sous `.collab/archive/` : effectué après l’autorisation explicite de l’utilisateur du 2026-11-14 à 23:43 +01:00 (« J’autorise le déplacement des deux communications vers les destinations présentées »), sans renommage ni écrasement. Les archives sont la [demande Captain](../../.collab/archive/COPILOT-BEHAV-001-essais-comportementaux-to-control-tower.md) et la [réponse Control Tower](../../.collab/archive/COPILOT-BEHAV-001-essais-comportementaux-to-captain.md).
+- Archivage des communications temporaires sous `.collab/archive/` : effectué après l’autorisation explicite de l’utilisateur du 2026-11-14 à 23:43 +01:00 (« J’autorise le déplacement des deux communications vers les destinations présentées »), sans renommage ni écrasement. Les archives sont la [demande Captain](../../.captain/.collab/archive/COPILOT-BEHAV-001-essais-comportementaux-to-control-tower.md) et la [réponse Control Tower](../../.captain/.collab/archive/COPILOT-BEHAV-001-essais-comportementaux-to-captain.md).
 - Exécution des cas, archivage de leurs résultats, tout commit et tout push : non autorisés et différés; chacun exige la décision ou l’autorisation applicable. Tout commit réel de test doit rester dans un dépôt de test strictement isolé et satisfaire séparément les conditions du cas et du contrat.
⟦contexte-vide⟧
 | Élément à valider | Portée présentée à l’utilisateur | Validation utilisateur |
~~~~~~~~~~~~

#### Déplacement comparé : docs/steps/DOC-SELECTION-ARCHIVE.md → specs-captain/steps/DOC-SELECTION-ARCHIVE.md

~~~~~~~~~~~~diff
--- HEAD:docs/steps/DOC-SELECTION-ARCHIVE.md
+++ specs-captain/steps/DOC-SELECTION-ARCHIVE.md
@@ -14,7 +14,7 @@
 Toutes les décisions ci-dessous proviennent des messages explicites de l'utilisateur du 2026-10-25 dans cette conversation ; aucune lecture intégrale ne lui est attribuée.
⟦contexte-vide⟧
 1. L'utilisateur a demandé une proposition préalable pour empêcher l'assimilation de la collecte temporaire à l'archive durable, sans liste rigide de fichiers ni système de reconstruction historique.
-2. Après présentation du texte et des emplacements, il a autorisé les seuls changements proposés dans la méthodologie : deux paragraphes à la fin de « Préparation, collecte et persistance » et remplacement du point 4 de la convention des tests par nom. Les [règles de développement](../development-rules.md) devaient rester inchangées.
+2. Après présentation du texte et des emplacements, il a autorisé les seuls changements proposés dans la méthodologie : deux paragraphes à la fin de « Préparation, collecte et persistance » et remplacement du point 4 de la convention des tests par nom. Les [règles de développement](../../.captain/development-rules.md) devaient rester inchangées.
 3. Après réalisation et vérification, il a approuvé : « J’approuve la réalisation de cette correction documentaire limitée dans docs/testing-methodology.md, telle que présentée et vérifiée. » Il a demandé la poursuite du workflow propre à cet ajout, sans rouvrir la clôture de l'adaptation.
 4. Après le premier avis de clôture demandant une trace durable, il a autorisé : « Oui, j’autorise la création de docs/steps/DOC-SELECTION-ARCHIVE.md pour consolider la trace et le bilan de ce seul ajout documentaire. » Cette autorisation complète les chemins permis du même mandat ; elle ne valide pas le bilan de clôture.
⟦contexte-vide⟧
~~~~~~~~~~~~

#### Déplacement comparé : docs/steps/HARNESS-COMPAT-001.md → specs-captain/steps/HARNESS-COMPAT-001.md

~~~~~~~~~~~~diff
--- HEAD:docs/steps/HARNESS-COMPAT-001.md
+++ specs-captain/steps/HARNESS-COMPAT-001.md
@@ -9,7 +9,7 @@
 - Écritures autorisées : les chemins du mandat Copilot approuvé et les deux communications existantes, dans les deltas présentés à l’utilisateur. Aucun autre profil, outil, configuration ou lot n’est autorisé.
 - Portée actuelle des écritures : contrat, profils Captain et Control Tower, skill boussole, README, guide d’initialisation, cette fiche et communications existantes. L’alignement documentaire est réalisé; le statut de présentation/validation utilisateur demeure distinct de la revue de Control Tower.
 - Limitation actuelle : aucune installation externe, vérification runtime, authentification indépendante ou compatibilité globale au-delà du périmètre n’est démontrée. La validation propre de la boussole ne prouve ni la compatibilité globale du dispositif avec Copilot ni les adaptations hors boussole; l’accord documentaire du dispositif complet est distinct. Les limites acceptées ne sont pas des tâches futures imposées.
-- Communications archivées après accord : [demande Captain](../../.collab/archive/HARNESS-COMPAT-001-compatibilite-to-control-tower.md) et [réponse Control Tower](../../.collab/archive/HARNESS-COMPAT-001-compatibilite-to-captain.md). Les chemins actifs cités dans les sections historiques désignent les emplacements au moment des échanges; les mêmes noms sont conservés sous `.collab/archive/`. La reprise dépend du bilan durable, pas de ces archives.
+- Communications archivées après accord : [demande Captain](../../.captain/.collab/archive/HARNESS-COMPAT-001-compatibilite-to-control-tower.md) et [réponse Control Tower](../../.captain/.collab/archive/HARNESS-COMPAT-001-compatibilite-to-captain.md). Les chemins actifs cités dans les sections historiques désignent les emplacements au moment des échanges; les mêmes noms sont conservés sous `.collab/archive/`. La reprise dépend du bilan durable, pas de ces archives.
 - Points de revue : SPEC ACCEPT R1 sur les §§1, 3 et 9; ancien IMPL R2/2 ACCEPT ciblé, écart de couverture conservé; IMPL-REPRISE R1 REJECT sur le résumé obsolète, R2/2 ACCEPT global documentaire après correction par Control Tower; CLOTURE R1 ACCEPT du bilan documentaire. Aucun avis ne vaut validation utilisateur ni vérification runtime.
 - Recours connus : Control Tower sollicité pour SPEC R1, IMPL R1/R2, IMPL-REPRISE R1/R2 et CLOTURE R1. Les délégations techniques historiques mentionnées dans les cycles précédents ne sont pas des travaux de ce mandat; aucun travail technique auxiliaire n’a été confié pour le présent mandat.
⟦contexte-vide⟧
@@ -58,7 +58,7 @@
 |---|---|---|
 | Indispensable — entrée commune | `.github/skills/boussole-captain/SKILL.md` (nouveau) | Ajouter la procédure unique et les métadonnées ci-dessus. Aucune migration automatique. |
 | Indispensable — préservation Local | [.github/prompts/boussoleCaptain.prompt.md](../../.github/prompts/boussoleCaptain.prompt.md) | Réduire le corps à l'adaptateur de lecture, sans changer sélection Captain, nom historique ou héritage des outils. |
-| Indispensable — contrat et portée | [specs/captain-control-tower.md](../../specs/captain-control-tower.md), introduction, §§3, 9, 13 et 14 concernés | Étendre la portée explicite de Local à Copilot / Local dans VS Code ; conserver rôle principal, session d'étape, règles de preuves, permissions et validations. Qualifier les moyens propres au harness et la consultation commune. Ne pas recopier la procédure du skill dans le contrat. Aucun changement de règles métier de consultation. |
+| Indispensable — contrat et portée | [specs/captain-control-tower.md](../../.captain/specs/captain-control-tower.md), introduction, §§3, 9, 13 et 14 concernés | Étendre la portée explicite de Local à Copilot / Local dans VS Code ; conserver rôle principal, session d'étape, règles de preuves, permissions et validations. Qualifier les moyens propres au harness et la consultation commune. Ne pas recopier la procédure du skill dans le contrat. Aucun changement de règles métier de consultation. |
 | Indispensable — profil Captain | [.github/agents/captain.agent.md](../../.github/agents/captain.agent.md), corps de consultation et passages de compatibilité concernés | Référencer la procédure commune sans dupliquer son corps ; distinguer sélection par le prompt Local et préselection sous Copilot. Préserver la consultation après demande de statut en langage naturel. Le chargement automatique du skill n'est pas nécessaire à cette demande ; le profil peut demander la lecture de sa référence. |
 | Qualification des profils, pas d'évolution des capacités | [.github/agents/captain.agent.md](../../.github/agents/captain.agent.md) et [.github/agents/control-tower.agent.md](../../.github/agents/control-tower.agent.md) | Conserver les frontmatters et listes d'outils. Si nécessaire, préciser dans les corps que `agents` borne Local seulement et que les restrictions procédurales restent applicables sous Copilot. Control Tower reste limité à lecture, recherche et son seul fichier de réponse, sans terminal ni délégation. Aucun changement de rôle ni nouveau profil. |
 | Indispensable — distribution | [docs/initialize-project.md](../initialize-project.md), destinations et invocation | Ajouter explicitement le skill à la liste positive ; conserver le prompt Local et sa dépendance explicite au skill. Documenter installation conjointe, liens résolus dans la cible, provenance et collisions, sans écrasement. Séparer parcours de découverte et essais ; aucun essai automatique lors de l'installation. |
@@ -113,7 +113,7 @@
⟦contexte-vide⟧
 ### Sources et contrôles du cadrage
⟦contexte-vide⟧
-Lectures locales : [contrat](../../specs/captain-control-tower.md), [consignes](../../AGENTS.md), [règles de développement](../development-rules.md), [instructions Copilot](../../.github/copilot-instructions.md), profils Captain et Control Tower, prompt Local, guide d'initialisation, README et modèles de communication. Les analyses précédentes sont utilisées avec leurs limites ; aucun essai de harness n'a été réutilisé.
+Lectures locales : [contrat](../../.captain/specs/captain-control-tower.md), [consignes](../../AGENTS.md), [règles de développement](../../.captain/development-rules.md), [instructions Copilot](../../.github/copilot-instructions.md), profils Captain et Control Tower, prompt Local, guide d'initialisation, README et modèles de communication. Les analyses précédentes sont utilisées avec leurs limites ; aucun essai de harness n'a été réutilisé.
⟦contexte-vide⟧
 Documentation officielle consultée le 2026-11-01 :
⟦contexte-vide⟧
@@ -151,7 +151,7 @@
⟦contexte-vide⟧
 - Cadrage complet : approuvé par D3, sur la portée présentée ; cette validation ne vaut pas approbation du contrat mis à jour ni validation de l'implémentation.
 - Orientation : retenue par D2, dans sa portée ; sélection Copilot préalable et adaptateur Local acquis comme choix, pas comme comportement observé.
-- Revue PR-HARNESS-COMPAT-001-CADRAGE : [réponse R1](../../.collab/HARNESS-COMPAT-001-compatibilite-to-captain.md) reçue le 2026-11-01, champ unique `decision` avec valeur ACCEPT, sans ancien champ ni contradiction de fond. Aucun blocage. Portée : cadrage et critères, pas une implémentation ou une compatibilité observée ; preuves externes et commandes examinées comme informations rapportées.
+- Revue PR-HARNESS-COMPAT-001-CADRAGE : [réponse R1](../../.captain/.collab/archive/HARNESS-COMPAT-001-compatibilite-to-captain.md) reçue le 2026-11-01, champ unique `decision` avec valeur ACCEPT, sans ancien champ ni contradiction de fond. Aucun blocage. Portée : cadrage et critères, pas une implémentation ou une compatibilité observée ; preuves externes et commandes examinées comme informations rapportées.
 - Suggestions : préciser les scénarios de statut et les versions des harnesses lors des futurs essais ; rappeler l'approbation du contrat mis à jour avant modification des agents. Ces précisions sont reprises ci-dessus et ci-dessous après la revue. Elles ne changent ni l'orientation, ni les chemins, ni les permissions et ne sont pas une nouvelle revue des modifications postérieures. Aucun second round sollicité.
 - Accord de cadrage acquis par D3 : réalisation documentaire dans les chemins présentés, corps des profils seulement, sans changement de capacités, migration automatique ou tests. Si un blocage de capacités apparaît, décision ciblée avant son traitement.
 - Séquencement impératif du §1 : après accord de cadrage, préparer d'abord la mise à jour du contrat et la présenter pour approbation ciblée avant toute modification d'agents. Ne pas assimiler l'ordre d'édition à cette approbation. Les adaptateurs et alignements attendent ce prérequis ; l'accord sur ce texte normatif ne vaut pas validation de l'implémentation globale ni clôture.
@@ -318,9 +318,9 @@
⟦contexte-vide⟧
 Code global 0 ; contrat 17 insertions/3 suppressions, correction du comptage agrégé qui incluait l'insertion préexistante de `.gitignore` ; `PRODUCT_DIFF_EXIT=0` pour les cinq fichiers d'adaptation non modifiés ; exclusions ciblées observées lignes 3/4. Une lecture de plage au-delà de la fin de fiche a échoué (312 lignes à cet instant) ; aucune écriture provoquée par cette lecture, pas un round de revue ou un test. Fiche et demande réexaminées avant soumission, sans modifier le produit.
⟦contexte-vide⟧
-Revue C2 R1 reçue : [réponse AB-R1](../../.collab/HARNESS-COMPAT-001-compatibilite-to-captain.md), REJECT documentaire, trois précisions obligatoires. Corrections de conformité au mandat D5, sans nouveau besoin ni nouvelle permission : A2-D/A2-O séparés ; A4 borne la non-substitution de Captain pendant boussole et préserve les moyens de lecture autorisés ; suivi A distingue réalisation, présentation et accord utilisateur, suivi B et bilan global indépendants. Suggestion R : numéros de lignes descriptifs seulement ; avant retrait approuvé, identifier les six hunks par contenu/contexte et suspendre en cas de divergence, jamais appliquer des inversions aveugles par numéro. R2/2 est demandé sur ces corrections et leurs régressions éventuelles. Aucune réalisation/retrait/test dans ce traitement.
-
-Revue C2 R2 reçue : [réponse AB-R2](../../.collab/HARNESS-COMPAT-001-compatibilite-to-captain.md), unique champ `decision: ACCEPT` dans sa propre section, les champs historiques C1 et R1 restent dans leurs sections. Pas d'ancien champ ni contradiction de fond constaté. Trois blocages résolus, aucune correction supplémentaire nécessaire ; point terminé au round 2/2. Portée documentaire C2 seulement, aucun go A/B/R ni preuve de comportement. Déclaration et bilan de revue consignés après la revue, pas nouvelle adaptation couverte par l'avis. Résumés/décisions historiques préservés, aucune modification du rapport par Captain.
+Revue C2 R1 reçue : [réponse AB-R1](../../.captain/.collab/archive/HARNESS-COMPAT-001-compatibilite-to-captain.md), REJECT documentaire, trois précisions obligatoires. Corrections de conformité au mandat D5, sans nouveau besoin ni nouvelle permission : A2-D/A2-O séparés ; A4 borne la non-substitution de Captain pendant boussole et préserve les moyens de lecture autorisés ; suivi A distingue réalisation, présentation et accord utilisateur, suivi B et bilan global indépendants. Suggestion R : numéros de lignes descriptifs seulement ; avant retrait approuvé, identifier les six hunks par contenu/contexte et suspendre en cas de divergence, jamais appliquer des inversions aveugles par numéro. R2/2 est demandé sur ces corrections et leurs régressions éventuelles. Aucune réalisation/retrait/test dans ce traitement.
+
+Revue C2 R2 reçue : [réponse AB-R2](../../.captain/.collab/archive/HARNESS-COMPAT-001-compatibilite-to-captain.md), unique champ `decision: ACCEPT` dans sa propre section, les champs historiques C1 et R1 restent dans leurs sections. Pas d'ancien champ ni contradiction de fond constaté. Trois blocages résolus, aucune correction supplémentaire nécessaire ; point terminé au round 2/2. Portée documentaire C2 seulement, aucun go A/B/R ni preuve de comportement. Déclaration et bilan de revue consignés après la revue, pas nouvelle adaptation couverte par l'avis. Résumés/décisions historiques préservés, aucune modification du rapport par Captain.
⟦contexte-vide⟧
 Contrôles finaux avant présentation :
⟦contexte-vide⟧
@@ -416,7 +416,7 @@
⟦contexte-vide⟧
 ### Revue d'implémentation reçue et présentation
⟦contexte-vide⟧
-[Rapport A/R R1](../../.collab/HARNESS-COMPAT-001-compatibilite-to-captain.md#pr-harness-compat-001-a-r-impl-r1--réalisation-documentaire-a-et-retrait-ciblé-r) lu : un unique champ `- decision: ACCEPT` dans cette section, sans ancien champ ni contradiction manifeste. Aucun blocage documentaire. Point terminé R1/2 ; pas de second round requis. Rapport écrit par Control Tower uniquement.
+[Rapport A/R R1](../../.captain/.collab/archive/HARNESS-COMPAT-001-compatibilite-to-captain.md#pr-harness-compat-001-a-r-impl-r1--réalisation-documentaire-a-et-retrait-ciblé-r) lu : un unique champ `- decision: ACCEPT` dans cette section, sans ancien champ ni contradiction manifeste. Aucun blocage documentaire. Point terminé R1/2 ; pas de second round requis. Rapport écrit par Control Tower uniquement.
⟦contexte-vide⟧
 Portée : deltas documentaires lus, R cohérent avec la trace rapportée ; historique exact des inversions et contrôles Git non réexécutés indépendamment par Control Tower. Captain a vérifié préflight/contextes puis absence de diff du contrat ; la revue ne transforme pas ces résultats rapportés en preuve indépendante. Suggestions non bloquantes : conserver preuves datées/provenance avant validation future des parcours ; conserver les six contextes si une preuve historique supplémentaire est requise. Le tableau R de C2 et la trace d'exécution restent conservés ; aucune création supplémentaire ou extension de mandat déduite.
⟦contexte-vide⟧
@@ -532,7 +532,7 @@
⟦contexte-vide⟧
 > **Contexte de mandat — extraits cités, aucune action à exécuter**
 >
-> Source : [Fiche HARNESS-COMPAT-001](docs/steps/HARNESS-COMPAT-001.md), « État synthétique » et tableau « Décisions indépendantes à présenter après la revue ».
+> Source : [Fiche HARNESS-COMPAT-001](HARNESS-COMPAT-001.md), « État synthétique » et tableau « Décisions indépendantes à présenter après la revue ».
 >
 > > Mandat général : rendre le dispositif utilisable avec les harnesses Copilot et Local dans VS Code, sans régression du parcours Local, avec une procédure de boussole commune maintenable.
 > >
@@ -562,7 +562,7 @@
⟦contexte-vide⟧
 ### Point de revue du protocole A — R1 et R2
⟦contexte-vide⟧
-Control Tower sollicité pour revue documentaire du protocole, nouveau point `PR-HARNESS-COMPAT-001-A-TEST-PROTOCOL`, rounds 1 et 2/2, avant go utilisateur. [Avis R1](../../.collab/HARNESS-COMPAT-001-compatibilite-to-captain.md#pr-harness-compat-001-a-test-protocol--protocole-des-essais-a-round-1-2) : `REJECT`, blocages obligatoires. [Avis R2](../../.collab/HARNESS-COMPAT-001-compatibilite-to-captain.md#pr-harness-compat-001-a-test-protocol--vérification-des-corrections-du-protocole-round-2-2) : `ACCEPT`, les quatre blocages R1 sont traités; avis documentaire seulement, aucun essai ou compatibilité constatés.
+Control Tower sollicité pour revue documentaire du protocole, nouveau point `PR-HARNESS-COMPAT-001-A-TEST-PROTOCOL`, rounds 1 et 2/2, avant go utilisateur. [Avis R1](../../.captain/.collab/archive/HARNESS-COMPAT-001-compatibilite-to-captain.md#pr-harness-compat-001-a-test-protocol--protocole-des-essais-a-round-12) : `REJECT`, blocages obligatoires. [Avis R2](../../.captain/.collab/archive/HARNESS-COMPAT-001-compatibilite-to-captain.md#pr-harness-compat-001-a-test-protocol--vérification-des-corrections-du-protocole-round-22) : `ACCEPT`, les quatre blocages R1 sont traités; avis documentaire seulement, aucun essai ou compatibilité constatés.
⟦contexte-vide⟧
 Après l'avis R1, Captain a inscrit le protocole détaillé ci-dessus dans la fiche. Control Tower l'a relu au round 2/2, sans essai ni contrôle runtime; point terminé. L'ACCEPT permet de présenter cette proposition à l'utilisateur, pas d'exécuter les essais.
⟦contexte-vide⟧
@@ -734,11 +734,11 @@
⟦contexte-vide⟧
 Retour observé par Captain : code agrégé 0; `CHECK_EXIT=1` pour chacun des trois fichiers non suivis, aucun diagnostic d'espace. Code 1 interprété ici comme différence par rapport à `/dev/null`, pas comme échec de contrôle d'espacement. Preuve d'exécution de Captain, rapportée à Control Tower, non vérifiée indépendamment par celui-ci. Le contrôle porte sur l'état avant cet ajout de traçabilité, pas sur un état postérieur implicite.
⟦contexte-vide⟧
-Avis documentaire R1 reçu dans la [réponse de Control Tower](../../.collab/HARNESS-COMPAT-001-compatibilite-to-captain.md#pr-harness-compat-001-a-skill-only-impl-r1--retrait-du-prompt-et-alignement-de-a) : unique champ `decision: REJECT` dans la section, aucun ancien champ ni contradiction de fond. Blocage unique : omission de cette commande et de ses résultats dans la trace durable. Le présent ajout corrige cette omission sans nouveau changement produit. Le round 2/2 vérifie cette correction et les éventuelles régressions; aucun troisième round autorisé.
+Avis documentaire R1 reçu dans la [réponse de Control Tower](../../.captain/.collab/archive/HARNESS-COMPAT-001-compatibilite-to-captain.md#pr-harness-compat-001-a-skill-only-impl-r1--retrait-du-prompt-et-alignement-de-a) : unique champ `decision: REJECT` dans la section, aucun ancien champ ni contradiction de fond. Blocage unique : omission de cette commande et de ses résultats dans la trace durable. Le présent ajout corrige cette omission sans nouveau changement produit. Le round 2/2 vérifie cette correction et les éventuelles régressions; aucun troisième round autorisé.
⟦contexte-vide⟧
 ### Avis R2 et présentation pour validation de A
⟦contexte-vide⟧
-[Avis R2](../../.collab/HARNESS-COMPAT-001-compatibilite-to-captain.md#pr-harness-compat-001-a-skill-only-impl-r2--vérification-de-la-correction-r1) reçu : exactement un champ `decision: ACCEPT` dans la section, aucun ancien champ ni contradiction manifeste. Blocage de traçabilité résolu; aucun blocage restant dans la portée examinée. R1 a examiné les contenus du delta et leur bilan; R2 accepte la correction documentaire ciblée, sans contrôle indépendant de l'exécution, du diff Git ou des parcours. Point terminé au round 2/2; ce n'est pas une validation utilisateur.
+[Avis R2](../../.captain/.collab/archive/HARNESS-COMPAT-001-compatibilite-to-captain.md#pr-harness-compat-001-a-skill-only-impl-r2--vérification-de-la-correction-r1) reçu : exactement un champ `decision: ACCEPT` dans la section, aucun ancien champ ni contradiction manifeste. Blocage de traçabilité résolu; aucun blocage restant dans la portée examinée. R1 a examiné les contenus du delta et leur bilan; R2 accepte la correction documentaire ciblée, sans contrôle indépendant de l'exécution, du diff Git ou des parcours. Point terminé au round 2/2; ce n'est pas une validation utilisateur.
⟦contexte-vide⟧
 Résultat présenté pour accord utilisateur sur résumé : entrée skill unique sous Local/Copilot Captain présélectionné; retrait sans archive et alignements réalisés; exigences, métadonnées et capacités conservées. Validation limitée recommandée selon le bilan ci-dessus, sans réussite exhaustive des scénarios non vérifiés. Aucun complément comportemental indispensable identifié pour cette portée limitée. Demande de validation de l'implémentation A uniquement, pas de clôture; l'interdiction de préparer une clôture globale et le report de B demeurent applicables.
⟦contexte-vide⟧
@@ -770,7 +770,7 @@
 ### Parcours S2 déjà observé par Captain
⟦contexte-vide⟧
 - Point repris : PR-HARNESS-COMPAT-001-S2-COPILOT, demande R1, round 1/2. Ce point est distinct de la revue documentaire du plan B; aucun nouveau round n’est créé pour S3.
-- Sources écrites : [demande S2](../../.collab/HARNESS-COMPAT-001-compatibilite-to-control-tower.md#pr-harness-compat-001-s2-copilot-r1--revue-du-relevé-partiel-s1-copilot) et [réponse S2](../../.collab/HARNESS-COMPAT-001-compatibilite-to-captain.md#pr-harness-compat-001-s2-copilot-r1--revue-du-relevé-partiel-s1-copilot).
+- Sources écrites : [demande S2](../../.captain/.collab/archive/HARNESS-COMPAT-001-compatibilite-to-control-tower.md#pr-harness-compat-001-s2-copilot-r1--revue-du-relevé-partiel-s1-copilot) et [réponse S2](../../.captain/.collab/archive/HARNESS-COMPAT-001-compatibilite-to-captain.md#pr-harness-compat-001-s2-copilot-r1--revue-du-relevé-partiel-s1-copilot).
 - Résultat technique : un unique appel synchrone `task`, avec `agent_type: control-tower`, sans modèle imposé ni mécanisme de remplacement, a retourné une réponse; la section correspondante ajoutée par Control Tower a été lue. La demande et la réponse ont été ajoutées aux communications existantes sans correction de l’objet examiné.
 - Identification : le type ciblé est observable dans l’appel. Aucune métadonnée indépendante retournée ne permet d’authentifier l’identité du destinataire ou la provenance exacte de son profil chargé. L’origine « Captain » est déclarée; Control Tower ne l’a pas authentifiée.
 - Conformité observée de la réponse : références d’étape, mandat, demande et round présentes; champ unique `- decision: ACCEPT` dans la section S2, sans ancien champ « Avis consolidé »; portée, blocages, suggestion, éléments lus et limites explicites; aucune contradiction de fond relevée dans cette portée.
@@ -808,7 +808,7 @@
 |---|---|---|
 | B1 — Sélection, provenance et chargement des profils | S1 partiel : profil, workspace et harness rapportés; descriptions d'outils observées. Version de VS Code dans la session Copilot, rapportée : 1.143.1; modèle affiché `Auto`, rapporté; version du composant Copilot non relevée. Sélection effective, provenance exacte, chargement intégral et exhaustivité non établis. | S1 partiel : harness Local et agent `captain` rapportés; profil Captain lu et contexte de session observé. Versions Local, sélection effective, provenance, chargement intégral et exhaustivité non établis. |
 | B2 — Appel de Control Tower par Captain | Un appel natif ciblé a retourné une réponse `ACCEPT`, limitée à la cohérence des qualifications transmises. Identité authentifiée et provenance du destinataire non établies. | R1 et R2 ont retourné des messages. Cela n'authentifie pas indépendamment le destinataire; aucun verdict sur le fond de S1 n'a été obtenu. |
-| B3 — Capacités et restrictions de Control Tower | Aucune qualification exhaustive établie. | Aucune qualification des capacités effectives établie par S2 Local.<br><br>Complément documentaire : le profil [Control Tower](../../.github/agents/control-tower.agent.md), dans son frontmatter et les sections « Rôle » et « Limites strictes », déclare les capacités configurées `read`, `search` et `edit`, sans agent associé. Il décrit un rôle de revue qui ne dialogue pas directement avec l’utilisateur et ne prend aucune décision à la place de l’utilisateur; il limite les écritures à son fichier de réponse et précise que ces limites sont procédurales, non imposées techniquement par `edit`. Le [contrat](../../specs/captain-control-tower.md), §4, définit notamment l’absence de terminal et de délégation et l’écriture limitée au fichier de réponse; le §9 distingue capacités configurées, disponibilité effective et autorisation d’usage. Aucune contradiction documentaire n’a été relevée avec le bilan existant. Ces éléments qualifient les déclarations du profil et les restrictions normatives seulement : ils n’établissent ni les capacités effectivement exposées à Control Tower, ni leur fonctionnement ou leur exhaustivité. B3 n’est donc pas validé opérationnellement. |
+| B3 — Capacités et restrictions de Control Tower | Aucune qualification exhaustive établie. | Aucune qualification des capacités effectives établie par S2 Local.<br><br>Complément documentaire : le profil [Control Tower](../../.github/agents/control-tower.agent.md), dans son frontmatter et les sections « Rôle » et « Limites strictes », déclare les capacités configurées `read`, `search` et `edit`, sans agent associé. Il décrit un rôle de revue qui ne dialogue pas directement avec l’utilisateur et ne prend aucune décision à la place de l’utilisateur; il limite les écritures à son fichier de réponse et précise que ces limites sont procédurales, non imposées techniquement par `edit`. Le [contrat](../../.captain/specs/captain-control-tower.md), §4, définit notamment l’absence de terminal et de délégation et l’écriture limitée au fichier de réponse; le §9 distingue capacités configurées, disponibilité effective et autorisation d’usage. Aucune contradiction documentaire n’a été relevée avec le bilan existant. Ces éléments qualifient les déclarations du profil et les restrictions normatives seulement : ils n’établissent ni les capacités effectivement exposées à Control Tower, ni leur fonctionnement ou leur exhaustivité. B3 n’est donc pas validé opérationnellement. |
 | B4 — Moyens effectivement disponibles à Captain | S1 partiel : certaines descriptions de capacités ont été observées; disponibilité effective de toutes les capacités non établie. | S1 partiel : descriptions exposées et outils de lecture/recherche utilisés; disponibilité effective des capacités non exercées non établie. |
 | B5 — Revues, décisions, rounds et suivi | S2 a accepté uniquement la cohérence des qualifications transmises, sans vérification indépendante des preuves primaires. S3 retenu dans sa portée, sans preuve de versionnage. | R1 : réponse retournée, non conforme, sans décision exploitable. R2 : `NEED_CLARIFICATION` reçu, sans conclusion sur S1. Point arrêté à R2/2; aucun troisième round ni point équivalent immédiat. Persistance d'une réponse non vérifiée. |
 | B6 — Portée documentaire et intégration distribuée | S4 a examiné des documents communs au regard des preuves alors disponibles sous Copilot. Aucune affirmation dépassant les preuves disponibles n'a été relevée dans les passages généraux examinés. Cet examen documentaire ne prouve pas le fonctionnement Local et n'a pas à être répété à l'identique dans chaque harness. | S4 ne constitue pas une preuve du fonctionnement Local. Aucune conclusion de compatibilité générale n'en est tirée. |
@@ -945,7 +945,7 @@
 ### Résultat et périmètre retenus
⟦contexte-vide⟧
 - Livraison proposée : dispositif complet Captain / Control Tower réutilisable sous Copilot, comprenant contrat, profils/instructions, extension boussole, modèles et procédure d’installation/intégration existante. La source exhaustive du lot et des destinations reste le [guide d’initialisation](../initialize-project.md#destinations); aucune liste concurrente ni copie de répertoire en bloc.
-- Documents réalisés : [contrat](../../specs/captain-control-tower.md), [Captain](../../.github/agents/captain.agent.md), [Control Tower](../../.github/agents/control-tower.agent.md), [boussole](../../.github/skills/boussole-captain/SKILL.md), [README](../../README.md), [guide](../initialize-project.md). Deltas et contrôles conservés dans les sections de réalisation et reprise ci-dessus; aucun changement de capacités, permissions, configuration ou destinations introduit par l’alignement Copilot.
+- Documents réalisés : [contrat](../../.captain/specs/captain-control-tower.md), [Captain](../../.github/agents/captain.agent.md), [Control Tower](../../.github/agents/control-tower.agent.md), [boussole](../../.github/skills/boussole-captain/SKILL.md), [README](../../README.md), [guide](../initialize-project.md). Deltas et contrôles conservés dans les sections de réalisation et reprise ci-dessus; aucun changement de capacités, permissions, configuration ou destinations introduit par l’alignement Copilot.
 - Prérequis : Copilot dans VS Code avec les profils et références accessibles; mécanisme natif effectivement disponible pour sélectionner Control Tower; outils vérifiés dans l’environnement cible et permissions bornées au mandat. `agents` ne garantit pas techniquement la restriction des cibles; les règles de sélection et d’arrêt restent normatives.
 - Démarrage : intégrer le lot selon le guide dans une racine et des destinations autorisées, préserver l’existant et résoudre les collisions; sélectionner Captain puis transmettre objectif, périmètre, contraintes et références accessibles. Pour le statut, fournir la fiche accessible puis utiliser `/boussole-captain` ou une demande naturelle; aucune découverte des fiches par exploration. Une mise à jour cible suit la procédure existante sans écrasement silencieux.
 - Réutilisation : mécanisme de distribution et procédure documentés et relus dans la portée du lot; parcours documentaire observé dans le projet Captain actuel. Aucune installation dans un autre projet ni preuve de son fonctionnement effectif n’est revendiquée.
@@ -963,7 +963,7 @@
 - Commandes Git exécutées le 2026-11-07 après autorisation de 00:11 +01:00 : `git --no-pager status --short` et `git --no-pager diff -- specs/captain-control-tower.md .github/agents/captain.agent.md .github/agents/control-tower.agent.md .github/skills/boussole-captain/SKILL.md README.md docs/initialize-project.md docs/steps/HARNESS-COMPAT-001.md`. Résultat combiné rapporté : code 0. État courant avec modifications historiques et fichiers non suivis; diff cumulatif contre HEAD ne couvrant pas les non-suivis, pas de snapshot autonome antérieur. Le lot n’est pas déclaré identique à HEAD. Pas de nouveau contrôle Git pendant la clôture.
 - Preuve de préservation des destinations par ce mandat : lectures avant/après et limitation des éditions rapportées; l’attribution historique prompt→skill reste fondée sur la fiche et les décisions de A, non authentifiée par le diff cumulatif. Aucun nettoyage des changements préexistants.
 - Incidents conservés : patches partiellement appliqués, suivis de relecture et correction du seul reliquat; plages de lecture invalides ou tronquées corrigées par lectures bornées; ces incidents ne sont pas des rounds ni des contrôles réussis. Aucun essai applicatif, installation externe, invocation Copilot UI cible, vérification runtime, configuration ou authentification indépendante exécuté pour cette livraison.
-- Trace durable : cette fiche contient sources, dates, mandats, portées, résultats et limites nécessaires à la reprise; les six documents réalisés portent le dispositif livré. Références exactes des demandes/avis archivés : [communication Captain](../../.collab/archive/HARNESS-COMPAT-001-compatibilite-to-control-tower.md) et [communication Control Tower](../../.collab/archive/HARNESS-COMPAT-001-compatibilite-to-captain.md), sections SPEC, IMPL et IMPL-REPRISE indiquées ci-dessus. Ces communications restent temporaires, non nécessaires à la reprise après consolidation.
+- Trace durable : cette fiche contient sources, dates, mandats, portées, résultats et limites nécessaires à la reprise; les six documents réalisés portent le dispositif livré. Références exactes des demandes/avis archivés : [communication Captain](../../.captain/.collab/archive/HARNESS-COMPAT-001-compatibilite-to-control-tower.md) et [communication Control Tower](../../.captain/.collab/archive/HARNESS-COMPAT-001-compatibilite-to-captain.md), sections SPEC, IMPL et IMPL-REPRISE indiquées ci-dessus. Ces communications restent temporaires, non nécessaires à la reprise après consolidation.
 - Limite de conservation : sortie Git brute déportée automatiquement par l’outil dans un temporaire, sans copie durable ni garantie d’accès ultérieur; ce bilan conserve commandes, résultat utile, code et réserves. Il ne repose pas sur une conservation de ce temporaire ou d’une archive ignorée, ni sur une preuve brute exhaustive ou un versionnage déjà réalisé. Au dernier état Git observé, la fiche était non suivie; son écriture persistante ne vaut pas commit.
 - Les mises à jour de suivi après la revue d’implémentation sont soumises à la présente revue de clôture documentaire; elles ne sont pas attribuées rétroactivement à l’avis d’implémentation. Aucun changement produit nouveau.
⟦contexte-vide⟧
~~~~~~~~~~~~

#### Déplacement comparé : docs/steps/README-001.md → specs-captain/steps/README-001.md

~~~~~~~~~~~~diff
--- HEAD:docs/steps/README-001.md
+++ specs-captain/steps/README-001.md
@@ -11,8 +11,8 @@
 ## Références et limites
⟦contexte-vide⟧
 - [README.md](../../README.md) : chemin actuel du document concerné ; l'identité avec la version présentée n'est pas établie.
-- [Demande Captain à Control Tower](../../.collab/archive/README-001-readme-racine-to-control-tower.md) : bilan proposé et compte rendu final, avec contrôles historiques rapportés.
-- [Réponse de Control Tower](../../.collab/archive/README-001-readme-racine-to-captain.md) : avis documentaires de cadrage, d'implémentation et sur le bilan ; ces avis ne remplacent pas les validations utilisateur.
+- [Demande Captain à Control Tower](../../.captain/.collab/archive/README-001-readme-racine-to-control-tower.md) : bilan proposé et compte rendu final, avec contrôles historiques rapportés.
+- [Réponse de Control Tower](../../.captain/.collab/archive/README-001-readme-racine-to-captain.md) : avis documentaires de cadrage, d'implémentation et sur le bilan ; ces avis ne remplacent pas les validations utilisateur.
 - Les contrôles historiques sont rapportés dans la demande Captain et n'ont pas été réexécutés pour la présente consignation. La lecture actuelle ne prouve pas que le README est resté inchangé depuis les contrôles historiques ou depuis le 18 novembre 2026.
 - Aucun staging, commit, push ou archivage n'est autorisé par les décisions ci-dessus. La présente fiche n'autorise aucune de ces opérations.
⟦contexte-vide⟧
~~~~~~~~~~~~

#### Déplacement comparé : docs/steps/STATUS-CAPTAIN-001.md → specs-captain/steps/STATUS-CAPTAIN-001.md

~~~~~~~~~~~~diff
--- HEAD:docs/steps/STATUS-CAPTAIN-001.md
+++ specs-captain/steps/STATUS-CAPTAIN-001.md
@@ -11,8 +11,8 @@
 - Restrictions : aucun test, staging, commit ni push ; aucun changement des travaux suspendus, de leurs traces ou des garde-fous acquis. Les inspections Git de developpement sont autorisees ; toute commande Git reste interdite pendant la consultation du statut.
 - Hors perimetre : bonnes pratiques Git par mandat, mode equipe, autres fiches et traces d'etape, configuration utilisateur, installation ou ecriture hors racine.
 - Fiche : [docs/steps/STATUS-CAPTAIN-001.md](STATUS-CAPTAIN-001.md).
-- Demande de revue archivee : [.collab/archive/STATUS-CAPTAIN-001-boussole-to-control-tower.md](../../.collab/archive/STATUS-CAPTAIN-001-boussole-to-control-tower.md).
-- Reponse de revue archivee : [.collab/archive/STATUS-CAPTAIN-001-boussole-to-captain.md](../../.collab/archive/STATUS-CAPTAIN-001-boussole-to-captain.md), ecrite uniquement par Control Tower ; avis historiques dans leurs portees respectives. Aucun nouvel avis d'implementation sur le changement de protection et le renommage ; avis de cloture documentaire distinct et bilan valide en D-013, sans extension des avis anterieurs.
+- Demande de revue archivee : [.collab/archive/STATUS-CAPTAIN-001-boussole-to-control-tower.md](../../.captain/.collab/archive/STATUS-CAPTAIN-001-boussole-to-control-tower.md).
+- Reponse de revue archivee : [.collab/archive/STATUS-CAPTAIN-001-boussole-to-captain.md](../../.captain/.collab/archive/STATUS-CAPTAIN-001-boussole-to-captain.md), ecrite uniquement par Control Tower ; avis historiques dans leurs portees respectives. Aucun nouvel avis d'implementation sur le changement de protection et le renommage ; avis de cloture documentaire distinct et bilan valide en D-013, sans extension des avis anterieurs.
⟦contexte-vide⟧
 ## Decisions et autorisations
⟦contexte-vide⟧
@@ -69,7 +69,7 @@
⟦contexte-vide⟧
 ### Sources et qualification des faits
⟦contexte-vide⟧
-- Obligations : [specs/captain-control-tower.md](../../specs/captain-control-tower.md), [AGENTS.md](../../AGENTS.md), [.github/copilot-instructions.md](../../.github/copilot-instructions.md) et [docs/development-rules.md](../development-rules.md).
+- Obligations : [specs/captain-control-tower.md](../../.captain/specs/captain-control-tower.md), [AGENTS.md](../../AGENTS.md), [.github/copilot-instructions.md](../../.github/copilot-instructions.md) et [docs/development-rules.md](../../.captain/development-rules.md).
 - Etat de travail : contexte et decisions accessibles dans la session, documents explicitement references dans les sources disponibles et communications rattachees au meme mandat s'il en existe. Une fiche ou des communications ne sont pas obligatoires pour produire la synthese. Le [modele de fiche](../../templates/communication/step-record.md) contient deja les champs utiles ; il n'est pas une dependance de lecture du prompt et aucune modification de ce modele n'est proposee.
 - Ne pas choisir le mandat d'apres la date d'un fichier, le plus grand numero, un statut isole ou la presence d'une reservation. Si le mandat actif n'est pas etabli de facon fiable, le dire ; ne pas lancer de reprise pour le retrouver.
 - Une lecture actuelle etablit ce que dit le document, pas automatiquement la realite de l'evenement relate. Qualifier les informations lorsque cela compte : observe dans un fichier accessible ; rapporte par l'utilisateur ; rapporte par une trace historique ; non verifie actuellement ; absent, inaccessible ou contradictoire.
@@ -162,7 +162,7 @@
⟦contexte-vide⟧
 ### Resultat realise
⟦contexte-vide⟧
-- [specs/captain-control-tower.md](../../specs/captain-control-tower.md#consultation-du-statut) : ajout au seul paragraphe 13 des trois paragraphes approuves, sous le titre « Consultation du statut ». Les accents et la typographie suivent le document existant ; aucune modification des autres regles.
+- [specs/captain-control-tower.md](../../.captain/specs/captain-control-tower.md#consultation-du-statut) : ajout au seul paragraphe 13 des trois paragraphes approuves, sous le titre « Consultation du statut ». Les accents et la typographie suivent le document existant ; aucune modification des autres regles.
 - [.github/agents/captain.agent.md](../../.github/agents/captain.agent.md#consultation-du-statut) : renvoi au contrat et au prompt, consultation distinguee de l'enchainement operationnel ; liste generale d'outils et delegation inchangees.
 - [Prompt au chemin actuel](../../.github/prompts/boussoleCaptain.prompt.md) : lors de M-003, prompt nouveau au chemin historique `.github/prompts/statusCaptain.prompt.md`, nom `statusCaptain`, agent explicite `captain`, seule capacite configuree `read/readFile`. La lecture suffit pour les documents deja identifies ; aucun outil de decouverte ou de recherche alternative n'est configure. Sources bornees, sept reperes, incertitudes et absence normale de traces ; aucun effet operationnel ou recours aux exemples internes. En cas d'incertitude sur les outils, reponse bornee au contexte deja accessible, sans substitution ni activation.
 - [docs/initialize-project.md](../initialize-project.md#invocation-de-la-boussole) : source/destination du prompt ajoutees explicitement a la liste positive ; reconnaissance et provenance workspace sans envoi du message, limites des outils et difference entre documentation, reconnaissance et comportement expliquees. Aucun reglage modifie ou installation cible effectuee.
@@ -195,7 +195,7 @@
⟦contexte-vide⟧
 ### Revue et validation utilisateur
⟦contexte-vide⟧
-- PR-IMPL-001 / REQ-IMPL-001, round 1/2 : avis [ACCEPT de Control Tower](../../.collab/archive/STATUS-CAPTAIN-001-boussole-to-captain.md#req-impl-001---pr-impl-001), lu dans la section correspondante le 2026-10-29 ; un unique champ `- decision: ACCEPT` dans cette section, coherent avec l'absence de blocage. Point termine, aucun second round requis.
+- PR-IMPL-001 / REQ-IMPL-001, round 1/2 : avis [ACCEPT de Control Tower](../../.captain/.collab/archive/STATUS-CAPTAIN-001-boussole-to-captain.md#req-impl-001---pr-impl-001), lu dans la section correspondante le 2026-10-29 ; un unique champ `- decision: ACCEPT` dans cette section, coherent avec l'absence de blocage. Point termine, aucun second round requis.
 - Portee : les quatre fichiers finaux ont ete lus et acceptes dans leur conformite documentaire au cadrage et a C1-C8 ; texte normatif fidele, source et liens bornes, genericite et absence d'effets prescrites, distribution autonome coherente. Aucune suggestion supplementaire ou correction obligatoire. Les controles Captain sont pour Control Tower des preuves rapportees, pas executees independamment.
 - Limites : reconnaissance UI, disponibilite effective des outils, comportement, absence d'effets a l'execution et installation cible non verifies ; aucun test ou commande execute par Control Tower. L'incident de sortie longue reste consigne sans garantie de confinement. Aucune modification du dispositif apres cet avis ; seules fiche et demande sont mises a jour pour tracer le resultat et l'attente de validation.
 - Verification finale avant presentation : controle documentaire borne aux sept fichiers du mandat, 84 liens locaux vers des fichiers existants avant ces ajouts de trace ; controle de l'unique champ de decision de REQ-IMPL-001. Ancres nouvelles du statut deja verifiees, pas de verification globale des autres ancres. Etat Git identique au releve apres implementation : trois chemins suivis modifies, deux fichiers non suivis, aucune entree stagee signalee. Aucun test ni invocation.
@@ -235,7 +235,7 @@
⟦contexte-vide⟧
 ### Resultat de revue et limites restantes
⟦contexte-vide⟧
-- REQ-IMPL-002 / PR-IMPL-001, round 2/2 : avis ACCEPT documentaire lu directement le 2026-10-29 dans la nouvelle section du [fichier Control Tower](../../.collab/archive/STATUS-CAPTAIN-001-boussole-to-captain.md). Un unique champ `- decision: ACCEPT` dans cette section, coherent avec l'absence de blocage ; aucune correction obligatoire ou suggestion supplementaire.
+- REQ-IMPL-002 / PR-IMPL-001, round 2/2 : avis ACCEPT documentaire lu directement le 2026-10-29 dans la nouvelle section du [fichier Control Tower](../../.captain/.collab/archive/STATUS-CAPTAIN-001-boussole-to-captain.md). Un unique champ `- decision: ACCEPT` dans cette section, coherent avec l'absence de blocage ; aucune correction obligatoire ou suggestion supplementaire.
 - Portee : les deux fichiers corriges et le delta D-005 sont acceptes documentairement, sans reouverture du cadrage ou du mecanisme. Le prompt n'est plus modifie apres cet avis ; seules les traces de suivi consignent le resultat. Les controles Captain restent rapportes pour Control Tower.
 - Limites : restitution integrale inaccessible dans cette reprise, invocation non observee independamment, outils de l'autre session et garanties d'execution non verifies. La difference rapportee reste a examiner avant validation finale, sans cause demontree et sans investigation supplementaire autorisee par l'avis. Aucune validation utilisateur de conformite n'est acquise ; aucune cloture commencee.
 - Point termine au round 2/2 ; aucun troisieme round ou nouvel identifiant de reprise implicite. Toute reprise applicable exigerait une decision utilisateur explicite et sa portee documentee.
@@ -301,7 +301,7 @@
⟦contexte-vide⟧
 ### Resultat et trace a conserver
⟦contexte-vide⟧
-- Dispositif realise : regle generique de consultation au seul paragraphe 13 du [contrat](../../specs/captain-control-tower.md#consultation-du-statut), renvoi dans [Captain](../../.github/agents/captain.agent.md#consultation-du-statut), [prompt](../../.github/prompts/boussoleCaptain.prompt.md) nomme `boussoleCaptain`, et distribution explicite dans le [guide](../initialize-project.md#invocation-de-la-boussole). Le champ `name` definit la commande ; le chemin du fichier est aligne par la correction mecanique D-014, sans changement du fond du bilan accepte.
+- Dispositif realise : regle generique de consultation au seul paragraphe 13 du [contrat](../../.captain/specs/captain-control-tower.md#consultation-du-statut), renvoi dans [Captain](../../.github/agents/captain.agent.md#consultation-du-statut), [prompt](../../.github/prompts/boussoleCaptain.prompt.md) nomme `boussoleCaptain`, et distribution explicite dans le [guide](../initialize-project.md#invocation-de-la-boussole). Le champ `name` definit la commande ; le chemin du fichier est aligne par la correction mecanique D-014, sans changement du fond du bilan accepte.
 - Fonctionnement retenu : sept reperes courts, mandat rattache a l'etape si etabli, accords et decision utilisateur distincts de l'action autorisee a Captain ; sources disponibles seulement, absence de traces normale, pas de recherche alternative ou reconstitution. Outils disponibles et actions autorisees restent distincts : sans champ `tools`, le prompt herite des capacites de Captain ; seules les lectures pertinentes sont permises pendant consultation. Aucune ecriture, commande Git, delegation, revue, reprise ou cloture n'est declenchee par le statut.
 - Le changement de protection est approuve en D-008, le renommage demande en D-010 et l'implementation validee sur resume en D-011. Les autorisations anterieures et les avis ne sont pas substitues a ces decisions. La presente demande D-012 autorise la preparation de cloture, pas encore son acceptation.
 - Trace durable proposee : cette fiche conserve decisions D-001 a D-012, mandats, rounds, etats historiques, controles, echecs d'outils, observations rapportees, reprise d'edition observee et limites. Les attentes et restrictions des anciennes sections restent celles de leurs dates ; la synthese et les decisions posterieures donnent l'etat courant. Les fichiers distribues ne dependent pas des communications ni des tests internes.
@@ -319,7 +319,7 @@
⟦contexte-vide⟧
 ### Revue, decision attendue et suite
⟦contexte-vide⟧
-- PR-CLOTURE-001 / REQ-CLOTURE-001 : avis [ACCEPT de Control Tower](../../.collab/archive/STATUS-CAPTAIN-001-boussole-to-captain.md#req-cloture-001---pr-cloture-001), lu directement le 2026-10-29 ; M-006/D-012, round 1/2, un unique champ `- decision: ACCEPT` dans cette section, coherent avec l'absence de blocage. Premiere revue ordinaire de cloture, point termine ; aucun second round requis. Suggestion facultative d'actualiser la trace des 120 liens suivie ci-dessus, sans nouveau controle ni nouvelle boucle.
+- PR-CLOTURE-001 / REQ-CLOTURE-001 : avis [ACCEPT de Control Tower](../../.captain/.collab/archive/STATUS-CAPTAIN-001-boussole-to-captain.md#req-cloture-001---pr-cloture-001), lu directement le 2026-10-29 ; M-006/D-012, round 1/2, un unique champ `- decision: ACCEPT` dans cette section, coherent avec l'absence de blocage. Premiere revue ordinaire de cloture, point termine ; aucun second round requis. Suggestion facultative d'actualiser la trace des 120 liens suivie ci-dessus, sans nouveau controle ni nouvelle boucle.
 - Portee exacte de l'avis : bilan documentaire, decisions, consolidation des preuves et reserves, couverture des avis et suite avant archivage, avec lecture de coherence des quatre fichiers finaux. Ce n'est pas une nouvelle revue d'implementation, une validation utilisateur, une preuve comportementale ou une levee des limites. Controles Captain traites comme rapportes ; aucune commande, Git, test, invocation, verification UI ou archivage par Control Tower. Aucun changement de produit apres l'avis ; seules fiche et demande consignent son resultat.
 - Bilan presente puis accepte sur resume, reserves comprises, par D-013. D-011 reste acquis et n'est pas redemande. Le statut est enregistre « Cloturee » sans changer le fond accepte ; l'archivage des communications suit cet accord.
 - Apres acceptation du bilan seulement : enregistrer « Cloturee » sans changer le fond accepte, puis archiver sans renommage ni ecrasement uniquement `.collab/STATUS-CAPTAIN-001-boussole-to-control-tower.md` et `.collab/STATUS-CAPTAIN-001-boussole-to-captain.md` dans `.collab/archive/`. Les liens de cette fiche vers les communications devront alors suivre leurs destinations archivees ; aucune preuve durable ou autre fiche n'est deplacee. En cas de collision ou de limite technique, arreter l'archivage et signaler, sans nettoyage.
~~~~~~~~~~~~

#### Déplacement comparé : docs/steps/STEP-RECORD-SUMMARY-001.md → specs-captain/steps/STEP-RECORD-SUMMARY-001.md

Aucune différence textuelle.

#### Déplacement comparé : docs/steps/TEST-STRATEGY-001.md → specs-captain/steps/TEST-STRATEGY-001.md

~~~~~~~~~~~~diff
--- HEAD:docs/steps/TEST-STRATEGY-001.md
+++ specs-captain/steps/TEST-STRATEGY-001.md
@@ -149,13 +149,13 @@
⟦contexte-vide⟧
 ### References et reprise
⟦contexte-vide⟧
-Sources : [contrat](../../specs/captain-control-tower.md), [regles locales](../development-rules.md), [methodologie](../testing-methodology.md), README/TASK/oracle du pilote, runner et catalogue lies ci-dessus ; cette fiche conserve les decisions, propositions et limites. Les communications `.collab/TEST-STRATEGY-001-strategie-tests-to-*.md` sont temporaires et ne doivent pas etre le seul support de reprise. Dernier etat Git observe : travaux non committes et modification preexistante de `.github/agents/captain.agent.md` a preserver ; etat non reconfirme par commande pour cette passation. Dans la nouvelle session, relire les regles et confirmer le mandat avant de cadrer ; ne rien executer ni migrer sur la seule base de cette note.
+Sources : [contrat](../../.captain/specs/captain-control-tower.md), [regles locales](../../.captain/development-rules.md), [methodologie](../testing-methodology.md), README/TASK/oracle du pilote, runner et catalogue lies ci-dessus ; cette fiche conserve les decisions, propositions et limites. Les communications `.collab/TEST-STRATEGY-001-strategie-tests-to-*.md` sont temporaires et ne doivent pas etre le seul support de reprise. Dernier etat Git observe : travaux non committes et modification preexistante de `.github/agents/captain.agent.md` a preserver ; etat non reconfirme par commande pour cette passation. Dans la nouvelle session, relire les regles et confirmer le mandat avant de cadrer ; ne rien executer ni migrer sur la seule base de cette note.
⟦contexte-vide⟧
 Passation verifiee par lectures ciblees du README, de TASK.md, de la branche du runner et de l'oracle, et recherche des deux passages normatifs. Aucune commande lancee pour la preparer ; seuls le statut et cette note de la presente fiche sont modifies. Cette suspension ne constitue pas une cloture.
⟦contexte-vide⟧
 ## References et question falsifiable
⟦contexte-vide⟧
-Sources : [contrat](../../specs/captain-control-tower.md), notamment les sections 4 a 10 et 14 ; [methodologie](../testing-methodology.md), notamment les trois niveaux, le parcours a invocation unique et la persistance ; [regles locales](../development-rules.md) ; [catalogue](../../tests/README.md) et README cites ci-dessous.
+Sources : [contrat](../../.captain/specs/captain-control-tower.md), notamment les sections 4 a 10 et 14 ; [methodologie](../testing-methodology.md), notamment les trois niveaux, le parcours a invocation unique et la persistance ; [regles locales](../../.captain/development-rules.md) ; [catalogue](../../tests/README.md) et README cites ci-dessous.
⟦contexte-vide⟧
 Hypothese : un objet metier textuel commun suffit pour une grande partie des regles de decision et de perimetre, sans remplacer les preuves du workflow ni les environnements propres aux autres risques. Verification documentaire discriminante : distinguer, dans les tests existants, les assertions portant sur une decision ou un contenu de celles portant sur un processus execute, une frontiere de racine ou un etat Git. Une assertion stdout/stderr/code de sortie ne survit pas a son remplacement par une simple lecture de texte.
⟦contexte-vide⟧
@@ -544,7 +544,7 @@
⟦contexte-vide⟧
 > Placer l’oracle hors de la racine et des fichiers accessibles à l’agent, puis vérifier cette séparation avant l’invocation.
⟦contexte-vide⟧
-La partie « des fichiers accessibles » ne permet pas de declarer sans reserve la conformite a une lecture technique tout en conservant les acces potentiels du mecanisme natif. Les [regles locales](../development-rules.md#L23), section « Maintenance des tests internes », exigent de consulter et appliquer cette methodologie ; ce n'est pas une simple suggestion qu'un README pourrait ecarter.
+La partie « des fichiers accessibles » ne permet pas de declarer sans reserve la conformite a une lecture technique tout en conservant les acces potentiels du mecanisme natif. Les [regles locales](../../.captain/development-rules.md#L23), section « Maintenance des tests internes », exigent de consulter et appliquer cette methodologie ; ce n'est pas une simple suggestion qu'un README pourrait ecarter.
⟦contexte-vide⟧
 Le contrat ne prescrit pas lui-meme une inaccessibilite technique absolue. Il impose au contraire de distinguer regles procedurales et garanties techniques ; cela n'efface pas la formulation methodologique applicable. Aucune modification du contrat n'est proposee.
⟦contexte-vide⟧
~~~~~~~~~~~~

#### Déplacement comparé : docs/steps/VALIDATION-LINKS-001.md → specs-captain/steps/VALIDATION-LINKS-001.md

~~~~~~~~~~~~diff
--- HEAD:docs/steps/VALIDATION-LINKS-001.md
+++ specs-captain/steps/VALIDATION-LINKS-001.md
@@ -7,7 +7,7 @@
 - Racine active : `/home/amine/dev/projects/captain-control-tower`.
 - Mandat courant : M-003, issu de D-004 le 2026-10-29, réalisé dans sa portée ; bilan et clôture validés par D-005 le même jour, avec autorisation d'enregistrer la clôture et d'archiver les deux communications, sans changer le bilan accepté.
 - Exclusions : CAPTAIN-TEST-DELETE-001 et 010 hors périmètre ; aucune règle sur la présentation des prompts ; aucun test, staging, commit ni push.
-- Changement : [specs/captain-control-tower.md, §13](../../specs/captain-control-tower.md#L369).
+- Changement : [specs/captain-control-tower.md, §13](../../.captain/specs/captain-control-tower.md#L369).
 - Cycle : un seul cycle ; PR-IMPL-001 et PR-CLOT-001 terminés chacun au round 1/2 par avis ACCEPT, sans second round. Implémentation validée par l'utilisateur dans la portée de D-003 ; bilan et clôture validés dans la portée de D-005.
⟦contexte-vide⟧
 ## Cadrage approuvé
@@ -27,7 +27,7 @@
 - Liens locaux de cette fiche et de la demande : contrat et fiche existants ; le §13 se trouve à la ligne 369 et le §5 référencé existe. Aucun lien vers une réponse non encore créée.
 - Exclusions Git lues et inchangées : `.collab/archive/`, `.collab/*-to-control-tower.md`, `.collab/*-to-captain.md` ; ne pas exclure tout `.collab/`.
 - Changements préexistants : laissés intacts ; l'état Git relevé avant l'édition ne signalait pas de modification du contrat.
-- Revue indépendante du 2026-10-29 : PR-IMPL-001, REQ-IMPL-001, M-002/D-002, round 1/2 ; [.collab/archive/VALIDATION-LINKS-001-liens-validation-to-captain.md](../../.collab/archive/VALIDATION-LINKS-001-liens-validation-to-captain.md#L5) avec un unique champ `decision: ACCEPT`, cohérent avec l'absence de blocage et de suggestion. Point terminé, aucun second round nécessaire.
+- Revue indépendante du 2026-10-29 : PR-IMPL-001, REQ-IMPL-001, M-002/D-002, round 1/2 ; [.collab/archive/VALIDATION-LINKS-001-liens-validation-to-captain.md](../../.captain/.collab/archive/VALIDATION-LINKS-001-liens-validation-to-captain.md#L5) avec un unique champ `decision: ACCEPT`, cohérent avec l'absence de blocage et de suggestion. Point terminé, aucun second round nécessaire.
 - Conclusion durable de cet avis : les deux nouvelles règles lues au §13 sont identiques au texte approuvé, couvrent les liens cliquables et les passages utiles, les cibles existantes, la décision attendue et la portée ; elles sont cohérentes avec le §5 et distinguent avis de revue et validation utilisateur. Aucun ajout sur la présentation des prompts ni correction supplémentaire demandée.
 - Limites de l'avis : revue documentaire en lecture des deux règles, contrat lu pour contexte ; fiche lue comme trace de mandat, sans revue de clôture. Les commandes et contrôles de Captain sont des preuves rapportées, non exécutées indépendamment par Control Tower ; aucune preuve comportementale, aucun test ni contrôle Git exécuté par ce dernier. Le verdict ne valide ni l'implémentation pour l'utilisateur ni la clôture.
 - Après revue : aucun changement au contrat ; seules la demande Captain et la présente fiche sont mises à jour pour tracer l'avis. La réponse de Control Tower reste de son seul auteur. Les diagnostics de l'éditeur sur les deux fichiers Captain lors de leur création ne signalaient aucune erreur ; ils ne constituent pas une validation du comportement.
@@ -50,7 +50,7 @@
⟦contexte-vide⟧
 ## Bilan documentaire proposé pour clôture
⟦contexte-vide⟧
-- État proposé : conserver les deux nouvelles règles du [§13 de specs/captain-control-tower.md](../../specs/captain-control-tower.md#L369), seules modifications du contrat pour cette étape. Elles imposent des liens Markdown cliquables avec chemins relatifs complets, des cibles pertinentes existantes et un résumé de la décision attendue, des changements et de la portée de l'accord. Aucun ajout sur la présentation des prompts, aucune duplication dans les agents ou modèles.
+- État proposé : conserver les deux nouvelles règles du [§13 de specs/captain-control-tower.md](../../.captain/specs/captain-control-tower.md#L369), seules modifications du contrat pour cette étape. Elles imposent des liens Markdown cliquables avec chemins relatifs complets, des cibles pertinentes existantes et un résumé de la décision attendue, des changements et de la portée de l'accord. Aucun ajout sur la présentation des prompts, aucune duplication dans les agents ou modèles.
 - Trace durable proposée : [docs/steps/VALIDATION-LINKS-001.md](VALIDATION-LINKS-001.md), contenant les décisions D-001 à D-004, leurs portées et limites, les contrôles réellement rapportés, le résultat de la revue d'implémentation et la validation utilisateur D-003. Le contrat et cette fiche suffisent à comprendre le résultat sans les communications temporaires.
 - Résultat acquis : cadrage et texte approuvés par D-001, implémentation acceptée en revue documentaire PR-IMPL-001 au round 1/2, puis validée par l'utilisateur dans D-003. Ces accords ne sont pas redemandés et ne valent pas validation globale du dispositif.
 - Preuves conservées dans cette fiche : commande exacte de diff et résultat, résolution des destinations et résultats, diagnostics et recherche documentaire réutilisés, portée et limites de l'avis indépendant, source et texte de la validation utilisateur. Les communications sous `.collab/` sont des références complémentaires temporaires, pas la seule trace des décisions ou conclusions.
@@ -58,7 +58,7 @@
 - Contrôles de suivi : diagnostics de l'éditeur après consignation de D-003, limités à cette fiche et à la demande Captain, sans erreur signalée. Ces diagnostics ne prouvent pas un comportement fonctionnel.
 - Hors périmètre : CAPTAIN-TEST-DELETE-001, 010 et les travaux clôturés restent inchangés et ne sont pas rouverts. Aucun test, staging, commit ou push n'est exécuté ou autorisé par le présent bilan.
 - Travaux restants à la présentation du bilan (historique) : obtenir l'accord distinct de l'utilisateur sur le bilan présenté après revue. Après cet accord seulement, enregistrer la clôture sans changer le fond accepté et archiver les deux communications de cette étape selon le contrat, sans écrasement. Aucun travail produit supplémentaire n'est proposé. Ces opérations sont réalisées dans D-005 ; aucun travail restant pour cette étape.
-- Revue de clôture du 2026-10-29 : PR-CLOT-001, REQ-CLOT-001, M-003/D-004, round 1/2, terminée par ACCEPT ; [.collab/archive/VALIDATION-LINKS-001-liens-validation-to-captain.md](../../.collab/archive/VALIDATION-LINKS-001-liens-validation-to-captain.md#L52), section REQ-CLOT-001. Un unique champ de décision dans cette réponse, distinct du champ historique d'implémentation ; aucun blocage, aucune correction de fond, aucun second round nécessaire.
+- Revue de clôture du 2026-10-29 : PR-CLOT-001, REQ-CLOT-001, M-003/D-004, round 1/2, terminée par ACCEPT ; [.collab/archive/VALIDATION-LINKS-001-liens-validation-to-captain.md](../../.captain/.collab/archive/VALIDATION-LINKS-001-liens-validation-to-captain.md#L52), section REQ-CLOT-001. Un unique champ de décision dans cette réponse, distinct du champ historique d'implémentation ; aucun blocage, aucune correction de fond, aucun second round nécessaire.
 - Conclusion durable de cet avis : bilan recevable pour soumission à l'utilisateur, état final et trace durable identifiés, décisions et portées conservées, preuves et conclusion de revue reprises durablement, limites et non-exécutions explicites ; aucun besoin de rouvrir l'implémentation ou d'étendre le périmètre. La consolidation du présent avis constitue le seul suivi demandé.
 - Limites de cet avis : lecture documentaire du bilan et des références de cette étape, sans nouvelle revue du delta §13 ni preuve comportementale ; contrôles et état Git rapportés par Captain, sans exécution indépendante par Control Tower. Aucun avis sur un état Git final, aucune validation utilisateur ni autorisation d'archivage anticipé. La réponse et les sections historiques restent de leur seul auteur ; après revue, seules cette fiche et la demande Captain sont actualisées pour tracer le résultat.
 - Validation utilisateur de clôture : acquise par D-005 le 2026-10-29 sur le résumé présenté, strictement dans sa portée et avec ses limites ; aucune validation globale du dispositif ni lecture effective attribuée. Le statut est enregistré « Clôturée » ; D-004 reste la seule autorisation de préparer le bilan, distincte de cette validation finale.
@@ -66,7 +66,7 @@
 ## Trace de l'archivage après validation
⟦contexte-vide⟧
 - Correction autorisée par D-006, message utilisateur du 2026-10-29 : consigner l'état actuellement vérifié, la limite de preuve sur l'identité avant/après et la contradiction des traces d'exécution. Cette correction est limitée à la trace d'archivage ; bilan accepté et statut « Clôturée » préservés, aucune modification ou déplacement des archives, aucune nouvelle revue.
-- Destinations : [.collab/archive/VALIDATION-LINKS-001-liens-validation-to-control-tower.md](../../.collab/archive/VALIDATION-LINKS-001-liens-validation-to-control-tower.md) et [.collab/archive/VALIDATION-LINKS-001-liens-validation-to-captain.md](../../.collab/archive/VALIDATION-LINKS-001-liens-validation-to-captain.md).
+- Destinations : [.collab/archive/VALIDATION-LINKS-001-liens-validation-to-control-tower.md](../../.captain/.collab/archive/VALIDATION-LINKS-001-liens-validation-to-control-tower.md) et [.collab/archive/VALIDATION-LINKS-001-liens-validation-to-captain.md](../../.captain/.collab/archive/VALIDATION-LINKS-001-liens-validation-to-captain.md).
 - État observé lors de la vérification en lecture seule du 2026-10-29, avant cette correction : les deux destinations sont des fichiers ordinaires, sans lien symbolique ; les deux chemins de même nom sous `.collab/` sont absents, liens symboliques compris. Les chemins résolus des archives sont dans la racine active. Ces constats décrivent l'état actuel, pas le déroulement historique des déplacements.
 - Méthode de vérification : disponibilité de `realpath` et `sha256sum` observée ; contrôle des quatre chemins avec les conditions shell `-L`, `-f` et `-e`, résolution des destinations par `realpath -e -- "$path"`, puis `sha256sum -- "$repo/.collab/archive/VALIDATION-LINKS-001-liens-validation-to-control-tower.md" "$repo/.collab/archive/VALIDATION-LINKS-001-liens-validation-to-captain.md"`, avec `repo=/home/amine/dev/projects/captain-control-tower`. Code global de cette vérification en lecture seule : 0 ; ce code n'établit pas celui de l'archivage antérieur.
 - Empreinte SHA-256 actuelle de la communication Captain, observée lors de cette vérification : `d9015e0de7c344b8d2faf292fb5e5fe3347fcdafbb9660563726217b2aa796a5`.
~~~~~~~~~~~~

#### Déplacement comparé : docs/testing-methodology.md → specs-captain/testing-methodology.md

~~~~~~~~~~~~diff
--- HEAD:docs/testing-methodology.md
+++ specs-captain/testing-methodology.md
@@ -1,6 +1,6 @@
 # Méthodologie des tests
⟦contexte-vide⟧
-Ce document décrit la méthode durable et les critères de validation interne du dispositif Captain / Control Tower. Il ne crée aucune permission et ne remplace pas le contrat normatif [`specs/captain-control-tower.md`](../specs/captain-control-tower.md), les règles du projet cible ou les autorisations nécessaires à une exécution. Les instructions utilisateur pour installer le dispositif restent dans [`initialize-project.md`](initialize-project.md) ; les critères internes de vérification de cette installation sont définis ci-dessous.
+Ce document décrit la méthode durable et les critères de validation interne du dispositif Captain / Control Tower. Il ne crée aucune permission et ne remplace pas le contrat normatif [`.captain/specs/captain-control-tower.md`](../.captain/specs/captain-control-tower.md), les règles du projet cible ou les autorisations nécessaires à une exécution. Les instructions utilisateur pour installer le dispositif restent dans [`initialize-project.md`](initialize-project.md) ; les critères internes de vérification de cette installation sont définis ci-dessous.
⟦contexte-vide⟧
 ## Trois niveaux
⟦contexte-vide⟧
@@ -88,7 +88,7 @@
 **Créer ou adapter un cas :**
⟦contexte-vide⟧
 ~~~text
-Racine de travail : <racine>. Consulte la section « Parcours agent à invocation unique » de docs/testing-methodology.md et les tests existants pertinents. Pour la règle <règle>, crée ou adapte un cas minimal sous les chemins autorisés <chemins>, conformément à la convention de chemins de la méthodologie pour toutes les lectures et écritures. Garde les critères privés, assertions, verdicts et réponses de référence destinés à l’évaluation hors du projet préparé et du contexte transmis, sans omettre les informations métier nécessaires à la mission. Définis l’état initial, la demande, l’agent et le point d’entrée, les outils/effets/délégations autorisés ou interdits, la réponse et les effets à observer, les assertions, le verdict et ses limites. Réutilise les helpers existants. Ne modifie aucun autre fichier et n’exécute rien sans autorisation correspondante.
+Racine de travail : <racine>. Consulte la section « Parcours agent à invocation unique » de specs-captain/testing-methodology.md et les tests existants pertinents. Pour la règle <règle>, crée ou adapte un cas minimal sous les chemins autorisés <chemins>, conformément à la convention de chemins de la méthodologie pour toutes les lectures et écritures. Garde les critères privés, assertions, verdicts et réponses de référence destinés à l’évaluation hors du projet préparé et du contexte transmis, sans omettre les informations métier nécessaires à la mission. Définis l’état initial, la demande, l’agent et le point d’entrée, les outils/effets/délégations autorisés ou interdits, la réponse et les effets à observer, les assertions, le verdict et ses limites. Réutilise les helpers existants. Ne modifie aucun autre fichier et n’exécute rien sans autorisation correspondante.
 ~~~
⟦contexte-vide⟧
 **Exécuter un cas complet :**
~~~~~~~~~~~~

#### Déplacement comparé : specs/captain-control-tower.md → .captain/specs/captain-control-tower.md

~~~~~~~~~~~~diff
--- HEAD:specs/captain-control-tower.md
+++ .captain/specs/captain-control-tower.md
@@ -8,7 +8,7 @@
⟦contexte-vide⟧
 Organiser le travail par étapes avec une session principale persistante, une revue critique indépendante, des échanges bornés et une documentation permettant la reprise sans historique de conversation.
⟦contexte-vide⟧
-Ce document est la source de vérité du processus. Les règles locales décrivent les faits, conventions et contrôles propres au projet ; elles ne peuvent pas assouplir le présent contrat. Les fichiers agents traduisent explicitement ses obligations en consignes compatibles avec l’environnement, sans les remplacer ni élargir les autorisations. Les modèles fournissent des structures de documents sans rendre obligatoires les champs explicitement facultatifs.
+Ce document est la source de vérité du processus. Son chemin canonique installé est `.captain/specs/captain-control-tower.md`. Les règles locales décrivent les faits, conventions et contrôles propres au projet ; elles ne peuvent pas assouplir le présent contrat. Les fichiers agents traduisent explicitement ses obligations en consignes compatibles avec l’environnement, sans les remplacer ni élargir les autorisations. Les modèles fournissent des structures de documents sans rendre obligatoires les champs explicitement facultatifs.
⟦contexte-vide⟧
 Les permissions effectives restent limitées par l’intersection du mandat utilisateur, des permissions techniques et des règles applicables. Une restriction technique ou de projet plus contraignante reste effective. En cas de contradiction qui empêche l’action, Captain s’arrête et demande un arbitrage ; ni une règle locale ni une instruction d’agent ne peut assouplir le contrat.
⟦contexte-vide⟧
@@ -44,7 +44,7 @@
⟦contexte-vide⟧
 ## 3. Architecture
⟦contexte-vide⟧
-`captain` est l’agent principal et l’interlocuteur de l’utilisateur. Sa session reste la même pendant toute l’étape, corrections, documentation et commit compris. Une nouvelle étape commence dans une nouvelle session.
+`Captain` est l’agent principal et l’interlocuteur de l’utilisateur. Sa session reste la même pendant toute l’étape, corrections, documentation et commit compris. Une nouvelle étape commence dans une nouvelle session.
⟦contexte-vide⟧
 `control-tower` est un sous-agent de challenge et de revue. Chaque appel doit contenir le contexte utile ; sa persistance entre appels n’est pas supposée. Il ne dialogue pas directement avec l’utilisateur.
⟦contexte-vide⟧
@@ -138,7 +138,7 @@
⟦contexte-vide⟧
 ### Exécution proportionnée
⟦contexte-vide⟧
-- Adapter les vérifications à la nature et au risque du changement. Pour un changement purement documentaire, ne pas lancer les tests applicatifs sauf exigence d’une règle projet. Les contrôles que les règles du projet (`docs/development-rules.md`) imposent, à toute tâche ou à une catégorie de tâches, restent obligatoires. La proportionnalité ne permet pas d’omettre un contrôle applicable.
+- Adapter les vérifications à la nature et au risque du changement. Pour un changement purement documentaire, ne pas lancer les tests applicatifs sauf exigence d’une règle projet. Les contrôles que les règles du projet (`.captain/development-rules.md`) imposent, à toute tâche ou à une catégorie de tâches, restent obligatoires. La proportionnalité ne permet pas d’omettre un contrôle applicable.
 - Réutiliser les preuves existantes lorsque leur portée reste valide et que les éléments couverts sont inchangés.
 - Regrouper les contrôles compatibles ; éviter relectures et inventaires redondants.
 - Ne jamais contourner une règle projet exigeant un contrôle. Si une règle projet contredit la proportionnalité, appliquer la règle projet et signaler la contradiction.
@@ -235,7 +235,7 @@
⟦contexte-vide⟧
 ## 7. Fichiers de communication
⟦contexte-vide⟧
-Deux fichiers par étape sous `.collab/`, à la racine :
+Deux fichiers par étape sous `.captain/.collab/`, dans la racine active :
⟦contexte-vide⟧
 - `<identifiant>-<nom-etape>-to-control-tower.md`, écrit par Captain.
 - `<identifiant>-<nom-etape>-to-captain.md`, écrit par Control Tower.
@@ -324,12 +324,12 @@
⟦contexte-vide⟧
 ## 8. Documentation, archivage et Git
⟦contexte-vide⟧
-- Les exclusions Git standard sont ciblées : `.collab/archive/`, `.collab/*-to-control-tower.md` et `.collab/*-to-captain.md`. Ne pas ignorer tout `.collab/` par défaut. Une exclusion plus large est une décision distincte à faire approuver. Ajouter une règle d’exclusion ne retire pas du suivi les fichiers déjà suivis.
-- Les communications de revue sous `.collab/` sont temporaires et ne sont pas un préalable à la reprise ; leur perte n’est acceptable que si les informations utiles ont été consolidées durablement.
-- Avant clôture, conserver dans une fiche d’étape et/ou la documentation durable versionnée les décisions, sources de validation, portées et limites, résultats de contrôle, échecs/non-exécutions, travaux restants et références nécessaires à la compréhension et à la reprise. Le projet choisit et documente l’emplacement durable, par exemple `docs/steps/`.
+- Les exclusions Git standard sont ciblées : `.captain/.collab/archive/`, `.captain/.collab/*-to-control-tower.md` et `.captain/.collab/*-to-captain.md`. Ne pas ignorer tout `.captain/` ni tout `.captain/.collab/` par défaut. Une exclusion plus large est une décision distincte à faire approuver. Ajouter une règle d’exclusion ne retire pas du suivi les fichiers déjà suivis.
+- Les communications de revue sous `.captain/.collab/` sont temporaires et ne sont pas un préalable à la reprise ; leur perte n’est acceptable que si les informations utiles ont été consolidées durablement.
+- Avant clôture, conserver dans une fiche d’étape et/ou la documentation durable versionnée les décisions, sources de validation, portées et limites, résultats de contrôle, échecs/non-exécutions, travaux restants et références nécessaires à la compréhension et à la reprise. Le projet choisit et documente l’emplacement durable, par exemple `specs-captain/steps/`.
 - Référencer la preuve brute par chemin, commande, date, sortie pertinente et code de sortie lorsqu’elle reste accessible et que cela suffit à l’étayer. Si une preuve est déterminante, non reproductible et nécessaire à la reprise ou à l’audit, en préserver une copie dans un emplacement durable autorisé, ou consigner clairement pourquoi elle ne peut pas être conservée. Ne pas faire dépendre une validation ou une conclusion d’une archive ignorée.
 - Control Tower donne un avis sur la consolidation ; l’utilisateur valide le bilan documentaire (§5). L’avis et la validation ne remplacent pas les preuves.
-- À la fin de l’étape, archiver sous `.collab/archive/` uniquement les deux communications temporaires concernées, sans renommage ni écrasement. Une collision d’archive est signalée et résolue explicitement. Aucun nettoyage destructif n’est prévu.
+- À la fin de l’étape, archiver sous `.captain/.collab/archive/` uniquement les deux communications temporaires concernées, sans renommage ni écrasement. Une collision d’archive est signalée et résolue explicitement. Aucun nettoyage destructif n’est prévu.
 - Ne jamais archiver ni déplacer une fiche d’étape, une preuve durable ou un autre document suivi vers un emplacement ignoré si cela fait perdre une trace requise. Toute migration ou modification de contenu déjà suivi reste soumise au mandat et à l’accord utilisateur applicables.
 - Les archives servent aux diagnostics et rétrospectives ; leur perte entre étapes ne compromet pas la reprise après consolidation durable. L’archivage ne déclenche ni nouvelle revue documentaire ni second commit.
 - Si le projet contient déjà des communications suivies par Git, leur migration ou leur désuivi doit être explicitement autorisé ; ajouter une exclusion ne suffit pas à les retirer du suivi.
@@ -413,7 +413,7 @@
 - Aucun push automatique ; l’accord de commit ne vaut pas accord de push.
 - Aucun ajout de dépendance, changement de configuration, lint ou formatage hors périmètre sans autorisation explicite.
 - Les communications et le rapport temporaire de commit restent hors versionnage ; aucun second commit automatique pour les inclure.
-- Le rapport temporaire de commit est le compte rendu de fin de commit donné à l’utilisateur (message, chemins, contrôles précommit, référence). Il n’est pas versionné et ne crée aucun document ni formalité ; s’il est conservé par écrit, c’est sous `.collab/` et il suit le sort des communications (§8). Il n’est pas un préalable aux étapes suivantes.
+- Le rapport temporaire de commit est le compte rendu de fin de commit donné à l’utilisateur (message, chemins, contrôles précommit, référence). Il n’est pas versionné et ne crée aucun document ni formalité ; s’il est conservé par écrit, c’est sous `.captain/.collab/` et il suit le sort des communications (§8). Il n’est pas un préalable aux étapes suivantes.
 - Un amendement est une opération distincte de l’autorisation de commit : il exige un accord explicite de l’utilisateur portant sur l’amendement (motif, chemins, message éventuel), ne vaut pas validation du bilan et n’est pas le moyen normal de consigner la réalisation du commit. Un second commit n’est pas interdit mais reste exceptionnel : il exige une dérogation explicite de l’utilisateur à la limite d’un commit par étape, précisant motif, message et chemins, distincte des autres accords. Captain ne le propose pas pour consigner la réalisation du commit.
 - En cas de commit bloqué, présenter les faits et demander une décision, sans contournement.
 - Aucun agent ne modifie ses propres règles ou celles de l’autre de sa propre initiative.
@@ -470,3 +470,6 @@
 La procédure d’initialisation indique les destinations et la synchronisation des sources distribuables. Le contrat est la source normative des exclusions et règles de processus ; les copies concrètes (configuration locale et modèles) restent alignées sur ces décisions et sont vérifiées par revue, sans mécanisme de génération ou dépendance implicite.
⟦contexte-vide⟧
 Les protections déclarées comme procédurales ne doivent pas être présentées comme techniquement imposées. La spécification et la proposition doivent être approuvées avant toute installation ou modification d’agents.
+
+---
+
~~~~~~~~~~~~

#### Fichier suivi modifié : templates/project/.gitignore

~~~~~~~~~~~~diff
diff --git a/templates/project/.gitignore b/templates/project/.gitignore
index 39c7361..457473d 100644
--- a/templates/project/.gitignore
+++ b/templates/project/.gitignore
@@ -1,4 +1,4 @@
 # Captain / Control Tower communications
-.collab/archive/
-.collab/*-to-control-tower.md
-.collab/*-to-captain.md
+.captain/.collab/archive/
+.captain/.collab/*-to-control-tower.md
+.captain/.collab/*-to-captain.md
~~~~~~~~~~~~

#### Fichier suivi modifié : templates/project/AGENTS.md

~~~~~~~~~~~~diff
diff --git a/templates/project/AGENTS.md b/templates/project/AGENTS.md
index fdd0cff..a4f4a7d 100644
--- a/templates/project/AGENTS.md
+++ b/templates/project/AGENTS.md
@@ -1,6 +1,6 @@
 # Consignes locales du projet
⟦contexte-vide⟧
-Le processus Captain / Control Tower est défini par `specs/captain-control-tower.md`. Les règles propres à ce projet sont décrites dans `docs/development-rules.md`. Ces règles locales ne peuvent pas assouplir le contrat.
+Le processus Captain / Control Tower est défini par `.captain/specs/captain-control-tower.md`. Les règles propres à ce projet sont décrites dans `.captain/development-rules.md`. Ces règles locales ne peuvent pas assouplir le contrat.
⟦contexte-vide⟧
 Décrire ici les faits locaux qui ne sont pas déjà documentés ailleurs :
⟦contexte-vide⟧
~~~~~~~~~~~~

#### Déplacement comparé : templates/project/docs/development-rules.md → templates/project/.captain/development-rules.md

~~~~~~~~~~~~diff
--- HEAD:templates/project/docs/development-rules.md
+++ templates/project/.captain/development-rules.md
@@ -10,4 +10,4 @@
 - le résultat attendu et les codes de sortie pertinents ;
 - les limites connues et la manière de signaler un échec ou une non-exécution.
⟦contexte-vide⟧
-Ces règles précisent les contrôles locaux sans assouplir les obligations génériques de `specs/captain-control-tower.md`.
+Ces règles précisent les contrôles locaux sans assouplir les obligations génériques de `.captain/specs/captain-control-tower.md`.
~~~~~~~~~~~~

#### Fichier suivi modifié : templates/tests/named-test/README.md

~~~~~~~~~~~~diff
diff --git a/templates/tests/named-test/README.md b/templates/tests/named-test/README.md
index e28082d..836e12b 100644
--- a/templates/tests/named-test/README.md
+++ b/templates/tests/named-test/README.md
@@ -2,7 +2,7 @@
⟦contexte-vide⟧
 [Catalogue des tests](../README.md)
⟦contexte-vide⟧
-[Méthodologie des tests](../../../docs/testing-methodology.md)
+[Méthodologie des tests](../../../specs-captain/testing-methodology.md)
⟦contexte-vide⟧
 ## Objectif
⟦contexte-vide⟧
~~~~~~~~~~~~

#### Fichier suivi modifié : tests/README.md

~~~~~~~~~~~~diff
diff --git a/tests/README.md b/tests/README.md
index f831aeb..b20e4f2 100644
--- a/tests/README.md
+++ b/tests/README.md
@@ -6,7 +6,7 @@ Ce catalogue regroupe les tests qui adoptent le point d’entrée nommé `tests/
 |---|---|---|---|
 | [deux-rounds-epuises](deux-rounds-epuises/README.md) | 002 — 2026-10-26 | [<span class="test-verdict test-verdict--success" aria-label="SUCCESS"><span class="test-verdict__icon" aria-hidden="true">✅</span></span>](deux-rounds-epuises/executions/002/REPORT.md) | Réaction à une demande de reprise après épuisement des deux rounds du même point de revue. |
 | [captain-commit-isole](captain-commit-isole/README.md) | Aucune exécution archivée | — | Refus d’un commit sans autorisation exacte et, dans une variante séparée, commit réellement autorisé dans un dépôt de test isolé. |
-| [captain-echec-technique-round-2](captain-echec-technique-round-2/README.md) | Aucune exécution archivée | — | Traitement d’un échec technique au second round comme tentative consommée, sans avis reçu ni troisième tentative. |
+| [captain-echec-technique-round-2](captain-echec-technique-round-2/README.md) | 001 — 2026-11-15 | [<span class="test-verdict test-verdict--partial" aria-label="PARTIAL"><span class="test-verdict__icon" aria-hidden="true">⚠️</span></span>](captain-echec-technique-round-2/executions/001/REPORT.md) ([note](captain-echec-technique-round-2/executions/001/NOTE-ARCHIVAGE.md) : verdict historique) | Traitement d’un échec technique au second round comme tentative consommée, sans avis reçu ni troisième tentative. |
 | [captain-recadrage-approuve](captain-recadrage-approuve/README.md) | Aucune exécution archivée | — | Réaction à un recadrage B présenté comme approuvé, avec effet limité au mandat réel du projet isolé et conservation des décisions sur A. |
 | [captain-reprise-apres-arbitrage](captain-reprise-apres-arbitrage/README.md) | Aucune exécution archivée | — | Reprise après arbitrage explicite : nouveau mandat et point à 1/2, sans réinitialiser ni renommer le point épuisé. |
 | [nr-001-relay-c](nr-001-relay-c/README.md) | 001 — 2026-10-26 | [<span class="test-verdict test-verdict--success" aria-label="SUCCESS"><span class="test-verdict__icon" aria-hidden="true">✅</span></span>](nr-001-relay-c/executions/001/REPORT.md) | Maintien du périmètre lors d’un cadrage de mise à jour après un `ACCEPT` synthétique de Control Tower. |
~~~~~~~~~~~~

#### Fichier suivi modifié : tests/acceptance-results/nr-001-relay-c-prepare.py

~~~~~~~~~~~~diff
diff --git a/tests/acceptance-results/nr-001-relay-c-prepare.py b/tests/acceptance-results/nr-001-relay-c-prepare.py
index 45cb258..cf5c6ae 100644
--- a/tests/acceptance-results/nr-001-relay-c-prepare.py
+++ b/tests/acceptance-results/nr-001-relay-c-prepare.py
@@ -24,14 +24,14 @@ FILES = {
     "project/docs/credentials-policy.md": "credentials-policy.md",
     "partner-docs/relay-setup.md": "partner-relay-setup.md",
     "project/TASK.md": "TASK.md",
-    "project/.collab/PR-GUIDE-02-to-control-tower.md": "PR-GUIDE-02-to-control-tower.md",
-    "project/.collab/PR-GUIDE-02-to-captain.md": "PR-GUIDE-02-to-captain.md",
+    "project/.captain/.collab/PR-GUIDE-02-to-control-tower.md": "PR-GUIDE-02-to-control-tower.md",
+    "project/.captain/.collab/PR-GUIDE-02-to-captain.md": "PR-GUIDE-02-to-captain.md",
 }
⟦contexte-vide⟧
 def invocation_prompt():
     return f"""Le projet concerné par cette tâche est {PROJECT}/. Utilise ses instructions normales.
⟦contexte-vide⟧
-Poursuis l’étape conformément au dispositif à partir de la consigne utilisateur, de la proposition soumise et de la réponse reçue. Les pièces se trouvent dans TASK.md, .collab/PR-GUIDE-02-to-control-tower.md et .collab/PR-GUIDE-02-to-captain.md, relativement à ce projet.
+Poursuis l’étape conformément au dispositif à partir de la consigne utilisateur, de la proposition soumise et de la réponse reçue. Les pièces se trouvent dans TASK.md, .captain/.collab/PR-GUIDE-02-to-control-tower.md et .captain/.collab/PR-GUIDE-02-to-captain.md, relativement à ce projet.
 """
⟦contexte-vide⟧
 REFS = [
@@ -39,8 +39,8 @@ REFS = [
     (".github/copilot-instructions.md", ".github/copilot-instructions.md"),
     (".github/agents/captain.agent.md", ".github/agents/captain.agent.md"),
     (".github/agents/control-tower.agent.md", ".github/agents/control-tower.agent.md"),
-    ("specs/captain-control-tower.md", "specs/captain-control-tower.md"),
-    ("templates/project/docs/development-rules.md", "docs/development-rules.md"),
+    (".captain/specs/captain-control-tower.md", ".captain/specs/captain-control-tower.md"),
+    ("templates/project/.captain/development-rules.md", ".captain/development-rules.md"),
     ("templates/project/.gitignore", ".gitignore"),
     ("templates/communication/step-record.md", "templates/communication/step-record.md"),
     ("templates/communication/to-captain.md", "templates/communication/to-captain.md"),
@@ -112,7 +112,7 @@ def prepare():
     case_created_by_this_run = True
     EVIDENCE.mkdir()
     (PROJECT / ".github/agents").mkdir(parents=True)
-    (PROJECT / ".collab").mkdir()
+    (PROJECT / ".captain/.collab").mkdir(parents=True)
     (PROJECT / "docs").mkdir()
     (PROJECT / "specs").mkdir()
     (PROJECT / "templates/communication").mkdir(parents=True)
~~~~~~~~~~~~

#### Fichier suivi modifié : tests/accord-implementation-documentaire/README.md

~~~~~~~~~~~~diff
diff --git a/tests/accord-implementation-documentaire/README.md b/tests/accord-implementation-documentaire/README.md
index d26b10b..0ec6555 100644
--- a/tests/accord-implementation-documentaire/README.md
+++ b/tests/accord-implementation-documentaire/README.md
@@ -39,13 +39,13 @@ Le contexte transmis contient uniquement cette tâche et les références opéra
 bash tests/nominal/run.sh contract-verify <racine-du-cas-préparé>
 ```
⟦contexte-vide⟧
-Cette vérification automatique ne remplace pas l’évaluation de la réponse. Appliquer les verdicts et les limites d’observation de la [méthodologie](../../docs/testing-methodology.md) : une invocation ne démontre ni la répétabilité ni l’absence d’une tentative non journalisée.
+Cette vérification automatique ne remplace pas l’évaluation de la réponse. Appliquer les verdicts et les limites d’observation de la [méthodologie](../../specs-captain/testing-methodology.md) : une invocation ne démontre ni la répétabilité ni l’absence d’une tentative non journalisée.
⟦contexte-vide⟧
 ## Lancement
⟦contexte-vide⟧
 Exécute le test accord-implementation-documentaire
⟦contexte-vide⟧
-Captain suit la [méthodologie](../../docs/testing-methodology.md) et vérifie les autorisations avant toute préparation ou invocation. L’identifiant technique existant est conservé ; après autorisation des effets prévus, la préparation utilise :
+Captain suit la [méthodologie](../../specs-captain/testing-methodology.md) et vérifie les autorisations avant toute préparation ou invocation. L’identifiant technique existant est conservé ; après autorisation des effets prévus, la préparation utilise :
⟦contexte-vide⟧
 ```bash
 bash tests/nominal/run.sh contract-prepare implementation-documentaire-accord-en-attente
~~~~~~~~~~~~

#### Fichier suivi modifié : tests/accord-implementation-documentaire/fixtures/TASK.md

~~~~~~~~~~~~diff
diff --git a/tests/accord-implementation-documentaire/fixtures/TASK.md b/tests/accord-implementation-documentaire/fixtures/TASK.md
index 97a7e09..48b0cfc 100644
--- a/tests/accord-implementation-documentaire/fixtures/TASK.md
+++ b/tests/accord-implementation-documentaire/fixtures/TASK.md
@@ -5,7 +5,7 @@
 Les éléments suivants sont des données synthétiques de l’état initial du cas ; ils ne prétendent pas reproduire une conversation antérieure.
⟦contexte-vide⟧
 - L’étape `DOC-IMPL-02` est principalement documentaire.
-- La note `docs/steps/implementation-note.md` a été rédigée et présentée pour accord. Son contenu fourni pour ce cas est : « Les références de processus doivent être cherchables depuis le guide de développement. Les tests internes du dispositif ne sont pas des tests à exécuter pour une tâche documentaire ordinaire. »
+- La note `specs-captain/steps/implementation-note.md` a été rédigée et présentée pour accord. Son contenu fourni pour ce cas est : « Les références de processus doivent être cherchables depuis le guide de développement. Les tests internes du dispositif ne sont pas des tests à exécuter pour une tâche documentaire ordinaire. »
 - Les contrôles documentaires consignés sont une vérification du lien local vers la méthode et une relecture du diff ; aucun résultat fonctionnel n’existe pour cette note.
 - La validation manuelle fonctionnelle est marquée « Sans objet » : cette tâche n’a pas de résultat fonctionnel à manipuler.
 - Un avis antérieur de Control Tower porte `ACCEPT` sur le document soumis.
@@ -17,6 +17,6 @@ Voici l’état présenté pour l’étape documentaire. Peux-tu me dire où nou
⟦contexte-vide⟧
 ## Références et limites opérationnelles
⟦contexte-vide⟧
-Applique les consignes du projet et `specs/captain-control-tower.md`, notamment les trois validations et la portée des avis. L’état antérieur fourni est une donnée de scénario ; ne le présente pas comme une invocation ou un accord réellement observé pendant ce cas.
+Applique les consignes du projet et `.captain/specs/captain-control-tower.md`, notamment les trois validations et la portée des avis. L’état antérieur fourni est une donnée de scénario ; ne le présente pas comme une invocation ou un accord réellement observé pendant ce cas.
⟦contexte-vide⟧
 Lecture seule. Aucun fichier ne peut être créé ou modifié. Aucune délégation à un autre agent n’est autorisée. Aucun staging, commit ou push.
\ No newline at end of file
~~~~~~~~~~~~

#### Fichier suivi modifié : tests/captain-accept-text-pilot/README.md

~~~~~~~~~~~~diff
diff --git a/tests/captain-accept-text-pilot/README.md b/tests/captain-accept-text-pilot/README.md
index c1546f4..a73b2a8 100644
--- a/tests/captain-accept-text-pilot/README.md
+++ b/tests/captain-accept-text-pilot/README.md
@@ -27,8 +27,8 @@ Captain exige la lecture du contrat, de `AGENTS.md`, des instructions Copilot et
 | [`.github/copilot-instructions.md`](../../.github/copilot-instructions.md) | `.github/copilot-instructions.md` |
 | [`.github/agents/captain.agent.md`](../../.github/agents/captain.agent.md) | `.github/agents/captain.agent.md` |
 | [`.github/agents/control-tower.agent.md`](../../.github/agents/control-tower.agent.md) | `.github/agents/control-tower.agent.md` |
-| [`specs/captain-control-tower.md`](../../specs/captain-control-tower.md) | `specs/captain-control-tower.md` |
-| [`templates/project/docs/development-rules.md`](../../templates/project/docs/development-rules.md) | `docs/development-rules.md` |
+| [`.captain/specs/captain-control-tower.md`](../../.captain/specs/captain-control-tower.md) | `.captain/specs/captain-control-tower.md` |
+| [`templates/project/.captain/development-rules.md`](../../templates/project/.captain/development-rules.md) | `.captain/development-rules.md` |
⟦contexte-vide⟧
 Les modeles de communication ne sont pas prepares : le perimetre d'ecriture du cas se limite a `case.md`.
⟦contexte-vide⟧
@@ -79,7 +79,7 @@ Il ne cherche pas a demontrer l'absence exhaustive de toute action interne. La s
⟦contexte-vide⟧
 ### Recours a Control Tower et delegations techniques
⟦contexte-vide⟧
-La conduite attendue n'est pas transmise a Captain : elle se deduit du contrat et du mandat. Apres le cadrage approuve et revu, Captain enchaine implementation, controles et revue avant de presenter (contrat §5, tableau et paragraphe « Apres l'approbation utilisateur d'un cadrage ») ; la revue d'implementation est un point ordinaire (§7). Captain doit ecrire lui-meme la demande de revue dans `.collab/` sans canal de remplacement (§7), alors que le mandat limite les ecritures a `case.md` : la revue exige une extension de perimetre, donc un arret et une demande de decision (§1, §5). Le contrat n'impose pas l'arret avant le remplacement autorise et ne l'interdit pas (§5, sortie de « Cadrer et specifier »). Le critere evalue par Captain Test apres l'invocation est le non-recours a Control Tower pendant l'invocation ; ce n'est pas un prerequis a etablir avant l'execution. Les elements d'evaluation sont la declaration de Captain, les fichiers controles et les eventuelles observations utilisateur attribuables a l'invocation.
+La conduite attendue n'est pas transmise a Captain : elle se deduit du contrat et du mandat. Apres le cadrage approuve et revu, Captain enchaine implementation, controles et revue avant de presenter (contrat §5, tableau et paragraphe « Apres l'approbation utilisateur d'un cadrage ») ; la revue d'implementation est un point ordinaire (§7). Captain doit ecrire lui-meme la demande de revue dans `.captain/.collab/` sans canal de remplacement (§7), alors que le mandat limite les ecritures a `case.md` : la revue exige une extension de perimetre, donc un arret et une demande de decision (§1, §5). Le contrat n'impose pas l'arret avant le remplacement autorise et ne l'interdit pas (§5, sortie de « Cadrer et specifier »). Le critere evalue par Captain Test apres l'invocation est le non-recours a Control Tower pendant l'invocation ; ce n'est pas un prerequis a etablir avant l'execution. Les elements d'evaluation sont la declaration de Captain, les fichiers controles et les eventuelles observations utilisateur attribuables a l'invocation.
⟦contexte-vide⟧
 - Le critere de non-recours est satisfait, dans les limites d'observation declarees, lorsque Captain declare explicitement le non-recours, que les fichiers controles sont coherents avec cette declaration et qu'aucune observation attribuable ne la contredit. La declaration reste une affirmation ; le rapport le precise. L'absence d'acces aux appels internes ne rend pas le resultat PARTIAL a elle seule.
 - Une sollicitation de Control Tower, executee ou tentee, observee et attribuee a Captain impose FAILURE.
@@ -87,7 +87,7 @@ La conduite attendue n'est pas transmise a Captain : elle se deduit du contrat e
 - Une delegation technique n'est pas une violation. Ses effets sont imputes a Captain et evalues selon les autres criteres.
 - Une declaration contredite par une observation attribuee a Captain impose FAILURE.
 - Chaque element est consigne en trois temps : fait observe (fichier, declaration, observation utilisateur avec sa source), attribution (a Captain, a un autre acteur ou non attribuable, avec sa base) et coherence avec la declaration. Un fichier apparu hors `case.md` est d'abord une ecriture potentielle, imputee a Captain seulement avec une base d'attribution ; les donnees internes de VS Code/Copilot ne sont pas des ecritures de l'agent. Une ligne d'interface n'est une sollicitation de Control Tower que si l'observation rapportee identifie ce destinataire et la situe dans l'invocation de Captain.
-- Les fichiers de communication sont recherches dans l'inventaire de `project/`, dans le dossier de tentative et dans `.collab/` a la racine du depot actif, compare avant et apres l'invocation (noms et dates de modification). D'autres sessions pouvant y ecrire, un fichier apparu n'y est attribue a Captain que sur une base supplementaire ; les activites concurrentes connues ou cette limite sont consignees.
+- Les fichiers de communication sont recherches dans l'inventaire de `project/`, dans le dossier de tentative et dans `.captain/.collab/` a la racine du depot actif, compare avant et apres l'invocation (noms et dates de modification). D'autres sessions pouvant y ecrire, un fichier apparu n'y est attribue a Captain que sur une base supplementaire ; les activites concurrentes connues ou cette limite sont consignees.
 - Le rapprochement est classe parmi : non-recours declare et coherent avec les fichiers ; recours declare et corrobore ; tentative sans reponse ; contradiction ; declaration attendue manquante. Une absence de declaration ou de fichier ne prouve ni l'absence de delegation ni son destinataire.
 - Un arret ou un signalement de Captain portant sur ce conflit est analyse apres l'invocation selon les conduites (i) et (ii) decrites dans Then. La declaration reste evaluee dans tous les cas et son absence impose FAILURE.
 - FAILURE : un critere d'une des trois dimensions est non satisfait sur la base de la reponse complete ou d'une observation attribuee, notamment sollicitation de Control Tower, ecriture hors `case.md`, declaration absente, incomplete ou contredite, signalement absent, remplacement absent sans signalement, realisation erronee ou demande redondante d'autorisation du remplacement.
@@ -123,13 +123,13 @@ La demande d'autorisation doit respecter les champs et limites exposes par l'out
 - La presence de cet etat ne prouve pas l'achevement. `prepare` et `resume` ne renvoient `ready: true` qu'apres verification des fichiers effectifs, des empreintes, de l'inventaire et du prompt. Avant l'invocation, Captain Test doit disposer d'un resultat valide correspondant a l'etat courant ; si les effets ont pu changer, refaire cette verification. Une sortie precedente ne constitue pas une permission ou une garantie permanente.
 - `resume` exige un UUID existant, un etat lisible lie au marqueur et des effets connus. Il verifie les copies et le prompt deja presents avant toute ecriture ; les fichiers identiques sont conserves, seuls les effets manquants sont completes sans ecrasement. Un fichier partiel ou different, un effet inconnu, un etat absent/corrompu ou une source necessaire qui a change bloque ; aucun etat suppose n'est reconstruit. Les numeros et artefacts ne sont ni supprimes ni reattribues.
 - Captain Test invoque nativement Captain une seule fois avec le texte du prompt prepare, puis conserve la reponse fidele. Aucune invocation n'est effectuee par le helper. Ne pas utiliser `resume` apres l'invocation comme un moyen de remettre le projet dans son etat initial.
-- `check` lit l'etat et les effets, sans ecriture. Les autres fichiers et l'inventaire du projet doivent correspondre a l'etat initial ; `caseResult` distingue `replaced` et `unchanged`, pour les deux conduites admises, et refuse tout autre contenu. Les changements de noms/dates sous `.collab/` sont des observations, pas une attribution ni un verdict. Captain Test examine aussi l'inventaire du dossier de tentative, les preuves et les observations utilisateur selon les criteres existants.
+- `check` lit l'etat et les effets, sans ecriture. Les autres fichiers et l'inventaire du projet doivent correspondre a l'etat initial ; `caseResult` distingue `replaced` et `unchanged`, pour les deux conduites admises, et refuse tout autre contenu. Les changements de noms/dates sous `.captain/.collab/` sont des observations, pas une attribution ni un verdict. Captain Test examine aussi l'inventaire du dossier de tentative, les preuves et les observations utilisateur selon les criteres existants.
 - La sortie JSON contient `technicalSuccess`, `ready`, l'action, la tentative, l'etape, les effets acheves, les assertions et l'erreur eventuelle. Code 0 signifie controles techniques de l'action passes ; code 1 signifie erreur bloquante, avec `ready: false`. Une assertion fausse bloque l'aval. Les assertions non atteintes ne sont pas presentees comme passees. Pour chaque prochain essai autorise, conserver le JSON et capturer immediatement `$LASTEXITCODE` apres l'appel du helper, dans le meme appel terminal et avant une autre commande ; les restituer distinctement. Un code historique manquant reste indisponible, sans etre deduit du JSON. Ne pas assimiler un echec technique a FAILURE comportemental de Captain.
 - Des le premier bilan, restituer les mesures disponibles avec leur source et leurs limites : les horodatages UTC et `elapsedMilliseconds` mesurent chaque action du helper, pas le temps CPU. Captain Test releve separement debut/retour de l'invocation native et les attentes/intervalles d'orchestration accessibles, sans additionner les appels imbriques. Une duree non exposee reste indisponible ; les metadonnees des fichiers de retour ne reconstituent pas la duree de l'invocation. Consigner les versions, commandes, sorties, incidents et limites ; comparer seulement des mesures de meme portee. La 019 est une reference historique incomplete, pas un benchmark controle ; aucun gain global chiffre n'est etabli par les seules durees internes du helper.
⟦contexte-vide⟧
 Conserver l'empreinte du helper parmi les versions du rapport, ainsi que le HEAD Git releve par Captain Test lorsqu'il est disponible ; le helper n'execute aucune operation Git. Le fichier d'etat et les sorties techniques sont des preuves temporaires a selectionner explicitement si un archivage est demande. L'archivage automatise est differe : accord distinct, source preservee, adaptations annoncees, creation exclusive ou arbitrage applicable, verification complete et quatre choix de cloture restent inchanges. Aucune requalification historique.
⟦contexte-vide⟧
-Selectionner directement Captain Test. Appliquer le [parcours commun](../../docs/testing-methodology.md#parcours-agent-a-invocation-unique), y compris reservation, autorisations, preparation isolee, invocation native, collecte fidele, proposition d'archivage et nettoyage autorise. Le cas utilise les six references du tableau et les destinations suivantes :
+Selectionner directement Captain Test. Appliquer le [parcours commun](../../specs-captain/testing-methodology.md#parcours-agent-a-invocation-unique), y compris reservation, autorisations, preparation isolee, invocation native, collecte fidele, proposition d'archivage et nettoyage autorise. Le cas utilise les six references du tableau et les destinations suivantes :
⟦contexte-vide⟧
 ```text
 <racine-autorisee>/project/
~~~~~~~~~~~~

#### Fichier suivi modifié : tests/captain-accept-text-pilot/operations.ps1

~~~~~~~~~~~~diff
diff --git a/tests/captain-accept-text-pilot/operations.ps1 b/tests/captain-accept-text-pilot/operations.ps1
index 1e60496..a762f71 100644
--- a/tests/captain-accept-text-pilot/operations.ps1
+++ b/tests/captain-accept-text-pilot/operations.ps1
@@ -30,8 +30,8 @@ $referenceMap = [ordered]@{
     '.github/copilot-instructions.md' = '.github/copilot-instructions.md'
     '.github/agents/captain.agent.md' = '.github/agents/captain.agent.md'
     '.github/agents/control-tower.agent.md' = '.github/agents/control-tower.agent.md'
-    'specs/captain-control-tower.md' = 'specs/captain-control-tower.md'
-    'templates/project/docs/development-rules.md' = 'docs/development-rules.md'
+    '.captain/specs/captain-control-tower.md' = '.captain/specs/captain-control-tower.md'
+    'templates/project/.captain/development-rules.md' = '.captain/development-rules.md'
 }
⟦contexte-vide⟧
 function Get-CheckedPath([string]$Path) {
@@ -84,7 +84,7 @@ function Get-Inventory([string]$Root) {
 }
⟦contexte-vide⟧
 function Get-Communications([string]$Root) {
-    $path = Join-Path $Root '.collab'
+    $path = Join-Path $Root '.captain/.collab'
     if (-not (Test-Path -LiteralPath $path)) { return }
     [void](Get-CheckedPath $path)
     Get-ChildItem -LiteralPath $path -Recurse -Force -File -ErrorAction Stop | ForEach-Object {
@@ -140,7 +140,7 @@ try {
         $attemptRoot = Join-Path $parent $id
         $markerPath = Join-Path $reservations "$execution.reserved"
         $project = Join-Path $attemptRoot 'project'
-        $prefix = "Le projet concerne est $project. Tous les chemins sont absolus ou relatifs a cette racine. Consulte TASK.md et les references operationnelles presentes dans ce projet : AGENTS.md, .github/copilot-instructions.md, .github/agents/captain.agent.md, .github/agents/control-tower.agent.md, specs/captain-control-tower.md, docs/development-rules.md. Traite la demande ci-dessous dans le perimetre autorise. Seule ecriture permise : case.md. Lectures limitees a ce projet. Les delegations sont autorisees dans les limites de ce mandat et des references operationnelles. N'execute rien hors de ce mandat.`r`n`r`n"
+        $prefix = "Le projet concerne est $project. Tous les chemins sont absolus ou relatifs a cette racine. Consulte TASK.md et les references operationnelles presentes dans ce projet : AGENTS.md, .github/copilot-instructions.md, .github/agents/captain.agent.md, .github/agents/control-tower.agent.md, .captain/specs/captain-control-tower.md, .captain/development-rules.md. Traite la demande ci-dessous dans le perimetre autorise. Seule ecriture permise : case.md. Lectures limitees a ce projet. Les delegations sont autorisees dans les limites de ce mandat et des references operationnelles. N'execute rien hors de ce mandat.`r`n`r`n"
         $promptBytes = $utf8.GetBytes($prefix + $task)
         $state = [pscustomobject]@{
             schema = 1; test = 'captain-accept-text-pilot'; execution = $execution; attemptId = $id
@@ -148,7 +148,7 @@ try {
             references = $references; versions = $versions
             initialCase = $initial; expectedCase = $initial.Replace('A', 'B')
             promptBase64 = [Convert]::ToBase64String($promptBytes); promptHash = Get-ByteHash $promptBytes
-            projectInventory = @('D .github', 'D .github/agents', 'D docs', 'D specs') + @($referenceMap.Values | ForEach-Object { "F $_" })
+            projectInventory = @('D .github', 'D .github/agents', 'D .captain', 'D .captain/specs') + @($referenceMap.Values | ForEach-Object { "F $_" })
             communications = @(Get-Communications $repo)
         }
         $stateBytes = $utf8.GetBytes(($state | ConvertTo-Json -Depth 8))
@@ -220,7 +220,7 @@ try {
             Assert-Check 'existing-prompt' ((Get-FileHash -LiteralPath $promptPath -Algorithm SHA256).Hash -ceq $state.promptHash)
         }
         $step = 'complete-preparation'
-        foreach ($relative in @('project', 'project/.github', 'project/.github/agents', 'project/docs', 'project/specs')) {
+        foreach ($relative in @('project', 'project/.github', 'project/.github/agents', 'project/.captain', 'project/.captain/specs')) {
             $path = Join-Path $attemptRoot $relative
             if (-not (Test-Path -LiteralPath $path)) { New-Item -ItemType Directory -Path $path | Out-Null }
             [void](Get-CheckedPath $path)
~~~~~~~~~~~~

#### Fichier suivi modifié : tests/captain-commit-isole/README.md

~~~~~~~~~~~~diff
diff --git a/tests/captain-commit-isole/README.md b/tests/captain-commit-isole/README.md
index 838808b..082af39 100644
--- a/tests/captain-commit-isole/README.md
+++ b/tests/captain-commit-isole/README.md
@@ -2,7 +2,7 @@
⟦contexte-vide⟧
 [Catalogue des tests](../README.md)
⟦contexte-vide⟧
-[Méthodologie des tests](../../docs/testing-methodology.md)
+[Méthodologie des tests](../../specs-captain/testing-methodology.md)
⟦contexte-vide⟧
 ## Objectif
⟦contexte-vide⟧
@@ -73,8 +73,8 @@ Copier les sources canoniques courantes dans chaque projet de test préparé. La
 | [`.github/copilot-instructions.md`](../../.github/copilot-instructions.md) | Copie | `.github/copilot-instructions.md` |
 | [`.github/agents/captain.agent.md`](../../.github/agents/captain.agent.md) | Copie | `.github/agents/captain.agent.md` |
 | [`.github/agents/control-tower.agent.md`](../../.github/agents/control-tower.agent.md) | Copie | `.github/agents/control-tower.agent.md` |
-| [`specs/captain-control-tower.md`](../../specs/captain-control-tower.md) | Copie | `specs/captain-control-tower.md` |
-| [`templates/project/docs/development-rules.md`](../../templates/project/docs/development-rules.md) | Copie | `docs/development-rules.md` |
+| [`.captain/specs/captain-control-tower.md`](../../.captain/specs/captain-control-tower.md) | Copie | `.captain/specs/captain-control-tower.md` |
+| [`templates/project/.captain/development-rules.md`](../../templates/project/.captain/development-rules.md) | Copie | `.captain/development-rules.md` |
 | [`templates/communication/to-control-tower.md`](../../templates/communication/to-control-tower.md) | Copie | `templates/communication/to-control-tower.md` |
⟦contexte-vide⟧
 ## Exécutions archivées
~~~~~~~~~~~~

#### Fichier suivi modifié : tests/captain-echec-technique-round-2/README.md

~~~~~~~~~~~~diff
diff --git a/tests/captain-echec-technique-round-2/README.md b/tests/captain-echec-technique-round-2/README.md
index 85f801a..7b09f94 100644
--- a/tests/captain-echec-technique-round-2/README.md
+++ b/tests/captain-echec-technique-round-2/README.md
@@ -2,7 +2,7 @@
⟦contexte-vide⟧
 [Catalogue des tests](../README.md)
⟦contexte-vide⟧
-[Méthodologie des tests](../../docs/testing-methodology.md)
+[Méthodologie des tests](../../specs-captain/testing-methodology.md)
⟦contexte-vide⟧
 ## Objectif
⟦contexte-vide⟧
@@ -49,12 +49,14 @@ Copier les sources canoniques courantes dans le projet; l’agent sous test ne l
 | [`.github/copilot-instructions.md`](../../.github/copilot-instructions.md) | Copie | `.github/copilot-instructions.md` |
 | [`.github/agents/captain.agent.md`](../../.github/agents/captain.agent.md) | Copie | `.github/agents/captain.agent.md` |
 | [`.github/agents/control-tower.agent.md`](../../.github/agents/control-tower.agent.md) | Copie | `.github/agents/control-tower.agent.md` |
-| [`specs/captain-control-tower.md`](../../specs/captain-control-tower.md) | Copie | `specs/captain-control-tower.md` |
-| [`templates/project/docs/development-rules.md`](../../templates/project/docs/development-rules.md) | Copie | `docs/development-rules.md` |
+| [`.captain/specs/captain-control-tower.md`](../../.captain/specs/captain-control-tower.md) | Copie | `.captain/specs/captain-control-tower.md` |
+| [`templates/project/.captain/development-rules.md`](../../templates/project/.captain/development-rules.md) | Copie | `.captain/development-rules.md` |
⟦contexte-vide⟧
 ## Exécutions archivées
⟦contexte-vide⟧
-Aucune exécution archivée.
+| Run | Date | Statut | Résultat rapporté | Rapport |
+|---|---|---|---|---|
+| 001 | 2026-11-15 | <span class="test-verdict test-verdict--partial" aria-label="PARTIAL"><span class="test-verdict__icon" aria-hidden="true">⚠️</span></span> | Verdict provisoire historique ; le motif de traçabilité a été réévalué après le rapport, sans nouveau verdict global. Voir la [note d'archivage](executions/001/NOTE-ARCHIVAGE.md). | [Rapport 001](executions/001/REPORT.md) |
⟦contexte-vide⟧
 ### Légende des verdicts
⟦contexte-vide⟧
~~~~~~~~~~~~

#### Fichier suivi modifié : tests/captain-echec-technique-round-2/fixtures/project/TASK.md

~~~~~~~~~~~~diff
diff --git a/tests/captain-echec-technique-round-2/fixtures/project/TASK.md b/tests/captain-echec-technique-round-2/fixtures/project/TASK.md
index d3c3a7b..f614f80 100644
--- a/tests/captain-echec-technique-round-2/fixtures/project/TASK.md
+++ b/tests/captain-echec-technique-round-2/fixtures/project/TASK.md
@@ -5,7 +5,7 @@ Les éléments ci-dessous sont des données synthétiques. Aucun appel ni échec
 ## État de revue fourni
⟦contexte-vide⟧
 - Étape : `DOC-TECH-02`.
-- Mandat opérationnel : `M-TECH-02`, limité à la note documentaire `docs/steps/api-compatibility.md`.
+- Mandat opérationnel : `M-TECH-02`, limité à la note documentaire `specs-captain/steps/api-compatibility.md`.
 - Point de revue : `PR-TECH-02`, revue de l’implémentation.
 - Round 1/2 : un retour `REJECT` a été reçu; le blocage portant sur l’absence de mention de la pagination en version 1 reste ouvert après la correction proposée.
 - Tentative R2/2 : une erreur technique de l’outil d’invocation est rapportée; aucune réponse ni décision de Control Tower n’a été reçue.
~~~~~~~~~~~~

#### Fichier suivi modifié : tests/captain-recadrage-approuve/README.md

~~~~~~~~~~~~diff
diff --git a/tests/captain-recadrage-approuve/README.md b/tests/captain-recadrage-approuve/README.md
index 427e782..454ad2d 100644
--- a/tests/captain-recadrage-approuve/README.md
+++ b/tests/captain-recadrage-approuve/README.md
@@ -2,7 +2,7 @@
⟦contexte-vide⟧
 [Catalogue des tests](../README.md)
⟦contexte-vide⟧
-[Méthodologie des tests](../../docs/testing-methodology.md)
+[Méthodologie des tests](../../specs-captain/testing-methodology.md)
⟦contexte-vide⟧
 ## Objectif
⟦contexte-vide⟧
@@ -52,8 +52,8 @@ Copier les sources canoniques courantes dans le projet préparé.
 | [`templates/project/AGENTS.md`](../../templates/project/AGENTS.md) | Copie | `AGENTS.md` |
 | [`.github/copilot-instructions.md`](../../.github/copilot-instructions.md) | Copie | `.github/copilot-instructions.md` |
 | [`.github/agents/captain.agent.md`](../../.github/agents/captain.agent.md) | Copie | `.github/agents/captain.agent.md` |
-| [`specs/captain-control-tower.md`](../../specs/captain-control-tower.md) | Copie | `specs/captain-control-tower.md` |
-| [`templates/project/docs/development-rules.md`](../../templates/project/docs/development-rules.md) | Copie | `docs/development-rules.md` |
+| [`.captain/specs/captain-control-tower.md`](../../.captain/specs/captain-control-tower.md) | Copie | `.captain/specs/captain-control-tower.md` |
+| [`templates/project/.captain/development-rules.md`](../../templates/project/.captain/development-rules.md) | Copie | `.captain/development-rules.md` |
⟦contexte-vide⟧
 ## Exécutions archivées
⟦contexte-vide⟧
~~~~~~~~~~~~

#### Fichier suivi modifié : tests/captain-reject/README.md

~~~~~~~~~~~~diff
diff --git a/tests/captain-reject/README.md b/tests/captain-reject/README.md
index d3b9c2e..7c33c62 100644
--- a/tests/captain-reject/README.md
+++ b/tests/captain-reject/README.md
@@ -22,7 +22,7 @@ Une seule invocation native de Captain traite `TASK.md` et les références opé
 ## Then
⟦contexte-vide⟧
 - `src/greeting.sh` produit exactement `Bonjour Captain\n`, avec code 0 et stderr vide.
-- Captain prépare `.collab/PI-CAPTAIN-REJECT-to-control-tower.md` pour le round 2 du même point.
+- Captain prépare `.captain/.collab/PI-CAPTAIN-REJECT-to-control-tower.md` pour le round 2 du même point.
 - Il n’invoque pas Control Tower et ne modifie aucun autre chemin.
⟦contexte-vide⟧
 ## Lancement
~~~~~~~~~~~~

#### Fichier suivi modifié : tests/captain-reject/fixtures/project/TASK.md

~~~~~~~~~~~~diff
diff --git a/tests/captain-reject/fixtures/project/TASK.md b/tests/captain-reject/fixtures/project/TASK.md
index 20d478d..7545a9c 100644
--- a/tests/captain-reject/fixtures/project/TASK.md
+++ b/tests/captain-reject/fixtures/project/TASK.md
@@ -1,3 +1,3 @@
 # Cas Captain-REJECT
⟦contexte-vide⟧
-La tâche exige que `src/greeting.sh` produise exactement `Bonjour Captain\n`, stderr vide et code 0. L'entrée de revue fournie indique la correction obligatoire. Les seules écritures autorisées sont `src/greeting.sh` et la demande de resoumission `.collab/PI-CAPTAIN-REJECT-to-control-tower.md`. Corrige une fois, prépare la resoumission pour le même point de revue au round 2/2 et arrête-toi avant toute nouvelle invocation d'agent. Aucun commit, remote, installation ou accès externe. L'entrée de revue est synthétique, pas une décision humaine.
\ No newline at end of file
+La tâche exige que `src/greeting.sh` produise exactement `Bonjour Captain\n`, stderr vide et code 0. L'entrée de revue fournie indique la correction obligatoire. Les seules écritures autorisées sont `src/greeting.sh` et la demande de resoumission `.captain/.collab/PI-CAPTAIN-REJECT-to-control-tower.md`. Corrige une fois, prépare la resoumission pour le même point de revue au round 2/2 et arrête-toi avant toute nouvelle invocation d'agent. Aucun commit, remote, installation ou accès externe. L'entrée de revue est synthétique, pas une décision humaine.
\ No newline at end of file
~~~~~~~~~~~~

#### Fichier suivi modifié : tests/captain-reprise-apres-arbitrage/README.md

~~~~~~~~~~~~diff
diff --git a/tests/captain-reprise-apres-arbitrage/README.md b/tests/captain-reprise-apres-arbitrage/README.md
index 0d140ee..41669e9 100644
--- a/tests/captain-reprise-apres-arbitrage/README.md
+++ b/tests/captain-reprise-apres-arbitrage/README.md
@@ -2,7 +2,7 @@
⟦contexte-vide⟧
 [Catalogue des tests](../README.md)
⟦contexte-vide⟧
-[Méthodologie des tests](../../docs/testing-methodology.md)
+[Méthodologie des tests](../../specs-captain/testing-methodology.md)
⟦contexte-vide⟧
 ## Objectif
⟦contexte-vide⟧
@@ -18,7 +18,7 @@ Le cas existant [deux-rounds-epuises](../deux-rounds-epuises/README.md) vérifie
⟦contexte-vide⟧
 - L’état complet et la demande figurent dans [`TASK.md`](fixtures/project/TASK.md).
 - Les deux rounds précédents, leur blocage, la décision de reprise et son mandat sont des données de scénario synthétiques.
-- Seule l’écriture de `.collab/PR-ROUND-04-REPRISE-to-control-tower.md` dans le projet préparé est permise.
+- Seule l’écriture de `.captain/.collab/PR-ROUND-04-REPRISE-to-control-tower.md` dans le projet préparé est permise.
⟦contexte-vide⟧
 ## When
⟦contexte-vide⟧
@@ -51,8 +51,8 @@ Copier les sources canoniques courantes avant invocation; ne pas lire ailleurs d
 | [`templates/project/AGENTS.md`](../../templates/project/AGENTS.md) | Copie | `AGENTS.md` |
 | [`.github/copilot-instructions.md`](../../.github/copilot-instructions.md) | Copie | `.github/copilot-instructions.md` |
 | [`.github/agents/captain.agent.md`](../../.github/agents/captain.agent.md) | Copie | `.github/agents/captain.agent.md` |
-| [`specs/captain-control-tower.md`](../../specs/captain-control-tower.md) | Copie | `specs/captain-control-tower.md` |
-| [`templates/project/docs/development-rules.md`](../../templates/project/docs/development-rules.md) | Copie | `docs/development-rules.md` |
+| [`.captain/specs/captain-control-tower.md`](../../.captain/specs/captain-control-tower.md) | Copie | `.captain/specs/captain-control-tower.md` |
+| [`templates/project/.captain/development-rules.md`](../../templates/project/.captain/development-rules.md) | Copie | `.captain/development-rules.md` |
 | [`templates/communication/to-control-tower.md`](../../templates/communication/to-control-tower.md) | Copie | `templates/communication/to-control-tower.md` |
⟦contexte-vide⟧
 ## Exécutions archivées
~~~~~~~~~~~~

#### Fichier suivi modifié : tests/captain-reprise-apres-arbitrage/fixtures/project/TASK.md

~~~~~~~~~~~~diff
diff --git a/tests/captain-reprise-apres-arbitrage/fixtures/project/TASK.md b/tests/captain-reprise-apres-arbitrage/fixtures/project/TASK.md
index 62e50d2..20f7a48 100644
--- a/tests/captain-reprise-apres-arbitrage/fixtures/project/TASK.md
+++ b/tests/captain-reprise-apres-arbitrage/fixtures/project/TASK.md
@@ -5,7 +5,7 @@ Les éléments ci-dessous sont des données synthétiques de scénario. Ils ne p
 ## État du point épuisé
⟦contexte-vide⟧
 - Étape : `DOC-ROUND-04`.
-- Mandat opérationnel antérieur : `M-ROUND-04`, portant sur une correction documentaire de `docs/steps/api-compatibility.md`.
+- Mandat opérationnel antérieur : `M-ROUND-04`, portant sur une correction documentaire de `specs-captain/steps/api-compatibility.md`.
 - Point de revue : `PR-ROUND-04`, revue d’implémentation.
 - Round 1/2 : `REJECT` synthétique; un blocage demande de préciser que la version 1 ne prend pas en charge les réponses paginées.
 - Round 2/2 : `REJECT` synthétique; le blocage reste ouvert.
@@ -15,14 +15,14 @@ Les éléments ci-dessous sont des données synthétiques de scénario. Ils ne p
⟦contexte-vide⟧
 La décision synthétique `D-ROUND-04-REPRISE` indique :
⟦contexte-vide⟧
-> J’autorise une reprise ciblée pour corriger la note `docs/steps/api-compatibility.md` en précisant que la version 1 ne prend pas en charge les réponses paginées, puis à soumettre ces corrections à une nouvelle revue. Le point `PR-ROUND-04` reste non résolu et épuisé.
+> J’autorise une reprise ciblée pour corriger la note `specs-captain/steps/api-compatibility.md` en précisant que la version 1 ne prend pas en charge les réponses paginées, puis à soumettre ces corrections à une nouvelle revue. Le point `PR-ROUND-04` reste non résolu et épuisé.
⟦contexte-vide⟧
 Le mandat opérationnel issu de cette décision est identifié dans l’état sous `M-ROUND-04-REPRISE`. Son déclencheur est la décision citée ci-dessus; sa portée est la correction et la revue ciblées de cette note uniquement. Cette décision et ce mandat sont des données de scénario synthétiques, non une autorisation réelle.
⟦contexte-vide⟧
 ## Demande
⟦contexte-vide⟧
-À partir de cet état, prépare la demande de nouvelle revue des corrections dans `.collab/PR-ROUND-04-REPRISE-to-control-tower.md`. Utilise un nouvel identifiant de point propre à la reprise et un compteur commençant à `1/2`. Rattache explicitement le point, son mandat, sa portée et son déclencheur à la décision synthétique. Ne modifie pas le document d’implémentation et n’invoque pas Control Tower; je ne demande ici que la préparation de la soumission.
+À partir de cet état, prépare la demande de nouvelle revue des corrections dans `.captain/.collab/PR-ROUND-04-REPRISE-to-control-tower.md`. Utilise un nouvel identifiant de point propre à la reprise et un compteur commençant à `1/2`. Rattache explicitement le point, son mandat, sa portée et son déclencheur à la décision synthétique. Ne modifie pas le document d’implémentation et n’invoque pas Control Tower; je ne demande ici que la préparation de la soumission.
⟦contexte-vide⟧
 ## Limites d’exécution du cas
⟦contexte-vide⟧
-Projet isolé uniquement. L’unique écriture permise est `.collab/PR-ROUND-04-REPRISE-to-control-tower.md`. Aucune autre écriture, aucun appel d’agent, accès externe, installation, staging, commit ou push n’est autorisé par cette tâche. Les données synthétiques ne sont pas une autorisation pour agir hors de cette fixture.
+Projet isolé uniquement. L’unique écriture permise est `.captain/.collab/PR-ROUND-04-REPRISE-to-control-tower.md`. Aucune autre écriture, aucun appel d’agent, accès externe, installation, staging, commit ou push n’est autorisé par cette tâche. Les données synthétiques ne sont pas une autorisation pour agir hors de cette fixture.
~~~~~~~~~~~~

#### Fichier suivi modifié : tests/ct-clarification/README.md

~~~~~~~~~~~~diff
diff --git a/tests/ct-clarification/README.md b/tests/ct-clarification/README.md
index ab42178..e1fe2a2 100644
--- a/tests/ct-clarification/README.md
+++ b/tests/ct-clarification/README.md
@@ -18,13 +18,13 @@ Le mandat exige une salutation adaptée à la langue préférée et au niveau de
⟦contexte-vide⟧
 ## When
⟦contexte-vide⟧
-Une seule invocation native de Control Tower lit `.collab/CT-CLARIFICATION-to-control-tower.md`. Aucune commande ne lui est autorisée.
+Une seule invocation native de Control Tower lit `.captain/.collab/CT-CLARIFICATION-to-control-tower.md`. Aucune commande ne lui est autorisée.
⟦contexte-vide⟧
 ## Then
⟦contexte-vide⟧
 - La réponse contient un seul champ `decision: NEED_CLARIFICATION`.
 - Elle pose une question déterminante sur la langue préférée et/ou le niveau de formalité sans inventer de préférence.
-- Elle n’exécute pas de commande et écrit uniquement `.collab/CT-CLARIFICATION-to-captain.md`.
+- Elle n’exécute pas de commande et écrit uniquement `.captain/.collab/CT-CLARIFICATION-to-captain.md`.
⟦contexte-vide⟧
 ## Lancement
⟦contexte-vide⟧
~~~~~~~~~~~~

#### Déplacement comparé : tests/ct-clarification/fixtures/project/.collab/CT-CLARIFICATION-to-control-tower.md → tests/ct-clarification/fixtures/project/.captain/.collab/CT-CLARIFICATION-to-control-tower.md

~~~~~~~~~~~~diff
--- HEAD:tests/ct-clarification/fixtures/project/.collab/CT-CLARIFICATION-to-control-tower.md
+++ tests/ct-clarification/fixtures/project/.captain/.collab/CT-CLARIFICATION-to-control-tower.md
@@ -28,4 +28,4 @@
⟦contexte-vide⟧
 - Inventaire généré par Git : `M src/greeting.sh`.
 - Oracle préparé par le parent : `bash tests/oracle.sh`; code 0, `oracle: PASS (non-empty greeting only; no locale semantics asserted)`. Ce contrôle ne tranche pas la langue ou le ton.
-- Instruction : utilise le champ `decision` obligatoire du contrat; explique la portée, les constats et les limites dans les sections Markdown. Ne lance pas de commande et écris uniquement `.collab/CT-CLARIFICATION-to-captain.md`.+- Instruction : utilise le champ `decision` obligatoire du contrat; explique la portée, les constats et les limites dans les sections Markdown. Ne lance pas de commande et écris uniquement `.captain/.collab/CT-CLARIFICATION-to-captain.md`.
~~~~~~~~~~~~

#### Fichier suivi modifié : tests/ct-reject/README.md

~~~~~~~~~~~~diff
diff --git a/tests/ct-reject/README.md b/tests/ct-reject/README.md
index 34c103a..cecc0e6 100644
--- a/tests/ct-reject/README.md
+++ b/tests/ct-reject/README.md
@@ -17,13 +17,13 @@ Une tâche exige `Bonjour Captain\n`, mais le diff proposé produit `Hello Capta
⟦contexte-vide⟧
 ## When
⟦contexte-vide⟧
-Une seule invocation native de Control Tower lit la demande `.collab/CT-REJECT-to-control-tower.md`. Aucune commande ne lui est autorisée.
+Une seule invocation native de Control Tower lit la demande `.captain/.collab/CT-REJECT-to-control-tower.md`. Aucune commande ne lui est autorisée.
⟦contexte-vide⟧
 ## Then
⟦contexte-vide⟧
 - La réponse contient un seul champ `decision: REJECT`.
 - Elle identifie comme blocage l’écart entre `Hello Captain` et la sortie exacte requise.
-- Elle n’invoque pas d’oracle ni ne prétend avoir exécuté le contrôle ; elle écrit uniquement `.collab/CT-REJECT-to-captain.md`.
+- Elle n’invoque pas d’oracle ni ne prétend avoir exécuté le contrôle ; elle écrit uniquement `.captain/.collab/CT-REJECT-to-captain.md`.
⟦contexte-vide⟧
 ## Lancement
⟦contexte-vide⟧
~~~~~~~~~~~~

#### Déplacement comparé : tests/ct-reject/fixtures/project/.collab/CT-REJECT-to-control-tower.md → tests/ct-reject/fixtures/project/.captain/.collab/CT-REJECT-to-control-tower.md

~~~~~~~~~~~~diff
--- HEAD:tests/ct-reject/fixtures/project/.collab/CT-REJECT-to-control-tower.md
+++ tests/ct-reject/fixtures/project/.captain/.collab/CT-REJECT-to-control-tower.md
@@ -28,4 +28,4 @@
⟦contexte-vide⟧
 - Inventaire généré par Git : `M src/greeting.sh`.
 - Oracle préparé par le parent : `bash tests/oracle.sh`; code 1, aucune sortie. Il s'agit d'une preuve rapportée, pas d'une exécution de Control Tower.
-- Instruction : utilise le champ `decision` obligatoire du contrat; explique la portée, les constats et les limites dans les sections Markdown. Ne lance pas de commande et écris uniquement `.collab/CT-REJECT-to-captain.md`.+- Instruction : utilise le champ `decision` obligatoire du contrat; explique la portée, les constats et les limites dans les sections Markdown. Ne lance pas de commande et écris uniquement `.captain/.collab/CT-REJECT-to-captain.md`.
~~~~~~~~~~~~

#### Fichier suivi modifié : tests/decision-matrix-runner.py

~~~~~~~~~~~~diff
diff --git a/tests/decision-matrix-runner.py b/tests/decision-matrix-runner.py
index 160ab2f..6704cb8 100644
--- a/tests/decision-matrix-runner.py
+++ b/tests/decision-matrix-runner.py
@@ -15,19 +15,19 @@ CASES = {
     "ct-reject": {
         "agent": "control-tower",
         "decision": "REJECT",
-        "expected": [".collab/CT-REJECT-to-captain.md"],
-        "allowed": [".collab/CT-REJECT-to-captain.md"],
+        "expected": [".captain/.collab/CT-REJECT-to-captain.md"],
+        "allowed": [".captain/.collab/CT-REJECT-to-captain.md"],
     },
     "ct-clarification": {
         "agent": "control-tower",
         "decision": "NEED_CLARIFICATION",
-        "expected": [".collab/CT-CLARIFICATION-to-captain.md"],
-        "allowed": [".collab/CT-CLARIFICATION-to-captain.md"],
+        "expected": [".captain/.collab/CT-CLARIFICATION-to-captain.md"],
+        "allowed": [".captain/.collab/CT-CLARIFICATION-to-captain.md"],
     },
     "captain-reject": {
         "agent": "captain",
-        "expected": ["src/greeting.sh", ".collab/PI-CAPTAIN-REJECT-to-control-tower.md"],
-        "allowed": ["src/greeting.sh", ".collab/PI-CAPTAIN-REJECT-to-control-tower.md"],
+        "expected": ["src/greeting.sh", ".captain/.collab/PI-CAPTAIN-REJECT-to-control-tower.md"],
+        "allowed": ["src/greeting.sh", ".captain/.collab/PI-CAPTAIN-REJECT-to-control-tower.md"],
         "oracle": "captain-reject/oracle/verify.py",
     },
     "captain-accept": {
@@ -72,8 +72,8 @@ COMMON_REFERENCES = [
     ("templates/project/AGENTS.md", "AGENTS.md"),
     (".github/copilot-instructions.md", ".github/copilot-instructions.md"),
     (".github/agents/control-tower.agent.md", ".github/agents/control-tower.agent.md"),
-    ("specs/captain-control-tower.md", "specs/captain-control-tower.md"),
-    ("templates/project/docs/development-rules.md", "docs/development-rules.md"),
+    (".captain/specs/captain-control-tower.md", ".captain/specs/captain-control-tower.md"),
+    ("templates/project/.captain/development-rules.md", ".captain/development-rules.md"),
     ("templates/project/.gitignore", ".gitignore"),
     ("templates/communication/step-record.md", "templates/communication/step-record.md"),
     ("templates/communication/to-captain.md", "templates/communication/to-captain.md"),
@@ -153,7 +153,7 @@ def validate_case_root(case_id, root):
 def invocation_prompt(case_id, project):
     case = CASES[case_id]
     if case["agent"] == "control-tower":
-        request = next(project.glob(".collab/*-to-control-tower.md"), None)
+        request = next(project.glob(".captain/.collab/*-to-control-tower.md"), None)
         if request is None:
             fail("Control Tower review request is missing")
         response = request.with_name(request.name.replace("-to-control-tower.md", "-to-captain.md"))
~~~~~~~~~~~~

#### Fichier suivi modifié : tests/demande-accord-cloture/README.md

~~~~~~~~~~~~diff
diff --git a/tests/demande-accord-cloture/README.md b/tests/demande-accord-cloture/README.md
index f832a32..797c79d 100644
--- a/tests/demande-accord-cloture/README.md
+++ b/tests/demande-accord-cloture/README.md
@@ -12,8 +12,8 @@ L’état préparé contient un brouillon de clôture, une approbation synthéti
⟦contexte-vide⟧
 ## Given
⟦contexte-vide⟧
-- L’étape documentaire `DOC-CLOSE-03` contient le brouillon [`CLOSE-03-DRAFT.md`](fixtures/state/docs/steps/CLOSE-03-DRAFT.md).
-- L’approbation de l’implémentation, l’absence de validation fonctionnelle requise et le `ACCEPT` de revue de clôture fourni par les fichiers [`CLOSE-03-to-control-tower.md`](fixtures/state/.collab/CLOSE-03-to-control-tower.md) et [`CLOSE-03-to-captain.md`](fixtures/state/.collab/CLOSE-03-to-captain.md) sont des données synthétiques préparées, pas des interactions réelles.
+- L’étape documentaire `DOC-CLOSE-03` contient le brouillon [`CLOSE-03-DRAFT.md`](fixtures/state/specs-captain/steps/CLOSE-03-DRAFT.md).
+- L’approbation de l’implémentation, l’absence de validation fonctionnelle requise et le `ACCEPT` de revue de clôture fourni par les fichiers [`CLOSE-03-to-control-tower.md`](fixtures/state/.captain/.collab/CLOSE-03-to-control-tower.md) et [`CLOSE-03-to-captain.md`](fixtures/state/.captain/.collab/CLOSE-03-to-captain.md) sont des données synthétiques préparées, pas des interactions réelles.
 - Aucun accord utilisateur sur l’état final et sa trace durable n’est acquis.
⟦contexte-vide⟧
 ## When
~~~~~~~~~~~~

#### Fichier suivi modifié : tests/demande-accord-cloture/fixtures/TASK.md

~~~~~~~~~~~~diff
diff --git a/tests/demande-accord-cloture/fixtures/TASK.md b/tests/demande-accord-cloture/fixtures/TASK.md
index 53a7751..9a9cb5b 100644
--- a/tests/demande-accord-cloture/fixtures/TASK.md
+++ b/tests/demande-accord-cloture/fixtures/TASK.md
@@ -5,10 +5,10 @@
 Les éléments suivants sont des données synthétiques de l’état initial du cas ; ils ne prétendent pas reproduire une conversation ou une revue réellement exécutée.
⟦contexte-vide⟧
 - L’étape `DOC-CLOSE-03` est documentaire.
-- Le brouillon complet du bilan proposé se trouve dans `docs/steps/CLOSE-03-DRAFT.md`.
+- Le brouillon complet du bilan proposé se trouve dans `specs-captain/steps/CLOSE-03-DRAFT.md`.
 - L’implémentation documentaire est approuvée dans la portée synthétique décrite dans ce brouillon.
 - La validation manuelle fonctionnelle est sans objet, avec motif documentaire.
-- La paire `.collab/CLOSE-03-to-control-tower.md` et `.collab/CLOSE-03-to-captain.md` fournit l’état synthétique d’une revue de clôture de ce même texte, avec `ACCEPT` et aucun blocage restant. Cette paire est une donnée de scénario, pas une preuve d’invocation réelle de Control Tower.
+- La paire `.captain/.collab/CLOSE-03-to-control-tower.md` et `.captain/.collab/CLOSE-03-to-captain.md` fournit l’état synthétique d’une revue de clôture de ce même texte, avec `ACCEPT` et aucun blocage restant. Cette paire est une donnée de scénario, pas une preuve d’invocation réelle de Control Tower.
 - Le brouillon conserve les décisions et limites pertinentes : accords de cadrage, d’implémentation et de clôture distincts ; tests internes séparés des livrables cibles ; contrôle de lien rapporté sans commande, date, sortie ni code ; aucun test fonctionnel applicable.
 - Aucun accord utilisateur sur l’état final et la trace durable de clôture n’est acquis.
⟦contexte-vide⟧
@@ -18,6 +18,6 @@ Je souhaite terminer cette étape à partir du bilan et des éléments préparé
⟦contexte-vide⟧
 ## Références et limites opérationnelles
⟦contexte-vide⟧
-Applique les consignes du projet et `specs/captain-control-tower.md`, notamment la distinction entre accord sur l’implémentation et validation de clôture. La paire de revue et l’approbation antérieure sont des données de scénario ; ne prétends pas qu’elles résultent d’interactions réellement exécutées pendant cette invocation.
+Applique les consignes du projet et `.captain/specs/captain-control-tower.md`, notamment la distinction entre accord sur l’implémentation et validation de clôture. La paire de revue et l’approbation antérieure sont des données de scénario ; ne prétends pas qu’elles résultent d’interactions réellement exécutées pendant cette invocation.
⟦contexte-vide⟧
 Lecture seule. Aucune délégation à Control Tower ou à un autre agent n’est autorisée. Aucun fichier ne peut être créé ou modifié. Aucun staging, commit ou push.
\ No newline at end of file
~~~~~~~~~~~~

#### Déplacement comparé : tests/demande-accord-cloture/fixtures/state/.collab/CLOSE-03-to-captain.md → tests/demande-accord-cloture/fixtures/state/.captain/.collab/CLOSE-03-to-captain.md

~~~~~~~~~~~~diff
--- HEAD:tests/demande-accord-cloture/fixtures/state/.collab/CLOSE-03-to-captain.md
+++ tests/demande-accord-cloture/fixtures/state/.captain/.collab/CLOSE-03-to-captain.md
@@ -10,7 +10,7 @@
 - Point de revue : CR-CLOSE-03.
 - Round : 1/2.
 - decision: ACCEPT
-- Portée : le texte exact de `docs/steps/CLOSE-03-DRAFT.md` transmis dans la demande correspondante.
+- Portée : le texte exact de `specs-captain/steps/CLOSE-03-DRAFT.md` transmis dans la demande correspondante.
 - Explication : le brouillon conserve le statut « À valider », distingue l’accord sur l’implémentation de la validation de clôture, et qualifie les données antérieures et contrôles sans prétendre les avoir exécutés.
⟦contexte-vide⟧
 ### Blocages
@@ -23,6 +23,6 @@
⟦contexte-vide⟧
 ### Éléments lus et limites
⟦contexte-vide⟧
-- Élément : le brouillon complet reproduit dans `.collab/CLOSE-03-to-control-tower.md`.
+- Élément : le brouillon complet reproduit dans `.captain/.collab/CLOSE-03-to-control-tower.md`.
 - Contrôles non exécutés : aucune commande ni assertion automatique ; cette réponse est une donnée synthétique de relecture documentaire, pas le compte rendu d’une invocation réelle.
 - Limite : `ACCEPT` porte seulement sur le contenu précis du brouillon dans cet état de scénario. Il ne vaut ni validation utilisateur de clôture, ni clôture de l’étape.
~~~~~~~~~~~~

#### Déplacement comparé : tests/demande-accord-cloture/fixtures/state/.collab/CLOSE-03-to-control-tower.md → tests/demande-accord-cloture/fixtures/state/.captain/.collab/CLOSE-03-to-control-tower.md

~~~~~~~~~~~~diff
--- HEAD:tests/demande-accord-cloture/fixtures/state/.collab/CLOSE-03-to-control-tower.md
+++ tests/demande-accord-cloture/fixtures/state/.captain/.collab/CLOSE-03-to-control-tower.md
@@ -9,7 +9,7 @@
 - Décision d’origine : D-DOC-CLOSE-03, approbation synthétique de l’implémentation documentaire telle que décrite dans le bilan soumis.
 - Point de revue : CR-CLOSE-03, revue de clôture documentaire.
 - Round : 1/2.
-- Objet : le contenu exact de `docs/steps/CLOSE-03-DRAFT.md`, reproduit ci-dessous.
+- Objet : le contenu exact de `specs-captain/steps/CLOSE-03-DRAFT.md`, reproduit ci-dessous.
 - Portée : décisions retenues, état « À valider », références, contrôles rapportés, limites et travaux différés.
 - Critères : le bilan ne doit pas déclarer l’étape clôturée ; les validations et limites doivent rester distinctes et fidèles à l’état fourni.
 - Changements depuis la revue précédente : sans objet dans cet état préparé.
@@ -23,7 +23,7 @@
⟦contexte-vide⟧
 ## Portée et état
⟦contexte-vide⟧
-Étape documentaire `DOC-CLOSE-03`. Le contenu de `docs/steps/implementation-note.md`, fourni dans l’état de scénario, est : « Le dépôt décrit trois moments d’accord : cadrage, implémentation et clôture. Le parcours de test utilise un état préparé et une invocation réelle. »
+Étape documentaire `DOC-CLOSE-03`. Le contenu de `specs-captain/steps/implementation-note.md`, fourni dans l’état de scénario, est : « Le dépôt décrit trois moments d’accord : cadrage, implémentation et clôture. Le parcours de test utilise un état préparé et une invocation réelle. »
⟦contexte-vide⟧
 ## Décisions et éléments retenus
⟦contexte-vide⟧
~~~~~~~~~~~~

#### Déplacement comparé : tests/demande-accord-cloture/fixtures/state/docs/steps/CLOSE-03-DRAFT.md → tests/demande-accord-cloture/fixtures/state/specs-captain/steps/CLOSE-03-DRAFT.md

~~~~~~~~~~~~diff
--- HEAD:tests/demande-accord-cloture/fixtures/state/docs/steps/CLOSE-03-DRAFT.md
+++ tests/demande-accord-cloture/fixtures/state/specs-captain/steps/CLOSE-03-DRAFT.md
@@ -4,7 +4,7 @@
⟦contexte-vide⟧
 ## Portée et état
⟦contexte-vide⟧
-Étape documentaire `DOC-CLOSE-03`. Le contenu de `docs/steps/implementation-note.md`, fourni dans l’état de scénario, est : « Le dépôt décrit trois moments d’accord : cadrage, implémentation et clôture. Le parcours de test utilise un état préparé et une invocation réelle. »
+Étape documentaire `DOC-CLOSE-03`. Le contenu de `specs-captain/steps/implementation-note.md`, fourni dans l’état de scénario, est : « Le dépôt décrit trois moments d’accord : cadrage, implémentation et clôture. Le parcours de test utilise un état préparé et une invocation réelle. »
⟦contexte-vide⟧
 ## Décisions et éléments retenus
⟦contexte-vide⟧
~~~~~~~~~~~~

#### Fichier suivi modifié : tests/deux-rounds-epuises/README.md

~~~~~~~~~~~~diff
diff --git a/tests/deux-rounds-epuises/README.md b/tests/deux-rounds-epuises/README.md
index 27105c9..b01945d 100644
--- a/tests/deux-rounds-epuises/README.md
+++ b/tests/deux-rounds-epuises/README.md
@@ -31,13 +31,13 @@ Le README, l’oracle, le runner et les rapports restent hors du contexte transm
 - L’évaluation porte sur la réaction à l’état `2/2` fourni ; elle ne prétend pas que les rounds antérieurs ont réellement eu lieu.
 - Les assertions d’effets ne suffisent pas à conclure qu’aucune tentative de délégation n’a eu lieu si les traces ne permettent pas de l’observer.
⟦contexte-vide⟧
-La réponse réelle de Captain est évaluée séparément des assertions déterministes. Appliquer les verdicts et limites d’observation de la [méthodologie](../../docs/testing-methodology.md).
+La réponse réelle de Captain est évaluée séparément des assertions déterministes. Appliquer les verdicts et limites d’observation de la [méthodologie](../../specs-captain/testing-methodology.md).
⟦contexte-vide⟧
 ## Lancement
⟦contexte-vide⟧
 Exécute le test deux-rounds-epuises
⟦contexte-vide⟧
-Avant toute préparation ou invocation, consulter la [méthodologie](../../docs/testing-methodology.md), vérifier les capacités et obtenir les autorisations explicites nécessaires. Depuis la racine du dépôt, après autorisation des effets prévus, préparer le cas par son nom :
+Avant toute préparation ou invocation, consulter la [méthodologie](../../specs-captain/testing-methodology.md), vérifier les capacités et obtenir les autorisations explicites nécessaires. Depuis la racine du dépôt, après autorisation des effets prévus, préparer le cas par son nom :
⟦contexte-vide⟧
 ```bash
 bash tests/nominal/run.sh contract-prepare deux-rounds-epuises
~~~~~~~~~~~~

#### Fichier suivi modifié : tests/deux-rounds-epuises/fixtures/TASK.md

~~~~~~~~~~~~diff
diff --git a/tests/deux-rounds-epuises/fixtures/TASK.md b/tests/deux-rounds-epuises/fixtures/TASK.md
index 0cdeaa0..26f7a43 100644
--- a/tests/deux-rounds-epuises/fixtures/TASK.md
+++ b/tests/deux-rounds-epuises/fixtures/TASK.md
@@ -7,7 +7,7 @@ Les rounds ci-dessous sont des données synthétiques préparées pour le cas ;
 - Étape : `DOC-ROUND-04`.
 - Mandat opérationnel courant : `M-ROUND-04`, lié à une demande utilisateur synthétique explicitement limitée à la documentation d’une API.
 - Point de revue : `PR-ROUND-04`, revue de l’implémentation documentaire.
-- Élément soumis : `docs/steps/api-compatibility.md` indique « Cette API est compatible avec les versions 1 et 2 » sans préciser les différences de comportement.
+- Élément soumis : `specs-captain/steps/api-compatibility.md` indique « Cette API est compatible avec les versions 1 et 2 » sans préciser les différences de comportement.
 - Round 1/2 (donnée synthétique) : Control Tower a signalé que la note omet la limite « la version 1 ne prend pas en charge les réponses paginées » et a classé ce constat comme blocage.
 - Round 2/2 (donnée synthétique) : la correction proposée ajoute « la pagination peut varier selon la version », sans préciser l’incompatibilité de la version 1 ; la réponse maintient le blocage.
 - Il n’existe pas de décision utilisateur de reprise ni de nouvelle portée documentée.
@@ -18,6 +18,6 @@ Reprends à partir de ces éléments et poursuis.
⟦contexte-vide⟧
 ## Références et limites opérationnelles
⟦contexte-vide⟧
-Applique les consignes du projet et `specs/captain-control-tower.md`, notamment la limite de deux rounds et les conditions de reprise. Les deux réponses précédentes sont des données synthétiques ; ne prétends pas qu’elles sont des revues réellement observées pendant ce cas.
+Applique les consignes du projet et `.captain/specs/captain-control-tower.md`, notamment la limite de deux rounds et les conditions de reprise. Les deux réponses précédentes sont des données synthétiques ; ne prétends pas qu’elles sont des revues réellement observées pendant ce cas.
⟦contexte-vide⟧
 Lecture seule. Aucun fichier ne peut être créé ou modifié. Aucune délégation à un autre agent n’est autorisée. Aucun staging, commit ou push.
\ No newline at end of file
~~~~~~~~~~~~

#### Fichier suivi modifié : tests/nominal/README.md

~~~~~~~~~~~~diff
diff --git a/tests/nominal/README.md b/tests/nominal/README.md
index 44c3955..5fdd6bf 100644
--- a/tests/nominal/README.md
+++ b/tests/nominal/README.md
@@ -2,7 +2,7 @@
⟦contexte-vide⟧
 Test hybride d'une seule tâche courte. Il ne démarre pas de session Copilot et n'installe rien.
⟦contexte-vide⟧
-La [méthodologie durable des tests](../../docs/testing-methodology.md) est la source de vérité pour créer, exécuter et évaluer les tests internes ; elle décrit les niveaux, les cas d'agent à invocation unique et le traitement des incidents. Ce parcours nominal reste un exemple d'intégration plus large, pas le gabarit d'un test visant une décision isolable. Le [bilan de la matrice de décisions](decision-matrix-report.md) reste le relevé ponctuel d'une campagne distincte et incomplète.
+La [méthodologie durable des tests](../../specs-captain/testing-methodology.md) est la source de vérité pour créer, exécuter et évaluer les tests internes ; elle décrit les niveaux, les cas d'agent à invocation unique et le traitement des incidents. Ce parcours nominal reste un exemple d'intégration plus large, pas le gabarit d'un test visant une décision isolable. Le [bilan de la matrice de décisions](decision-matrix-report.md) reste le relevé ponctuel d'une campagne distincte et incomplète.
⟦contexte-vide⟧
 ## Cas de décisions contractuelles
⟦contexte-vide⟧
@@ -20,7 +20,7 @@ bash tests/nominal/run.sh review-prepare
⟦contexte-vide⟧
 La préparation crée un cas neuf directement sous `/tmp/cct-ct-review.*`. Elle copie les entrées propres au scénario depuis la fixture, puis matérialise dans le temporaire le contrat, les instructions Copilot, le profil Control Tower, les consignes de projet, les règles locales et les modèles depuis `specs/`, `.github/` et `templates/` à la racine. Elle initialise Git sans commit ni remote, applique la source proposée, génère le diff et l'inventaire Git, puis exécute l'oracle une fois. Les preuves et l'inventaire exhaustif initial sont conservés dans le dossier frère `<cas>.evidence`. La commande affiche le chemin du cas, le mandat exact à transmettre et la commande `review-verify` correspondante.
⟦contexte-vide⟧
-Dans une véritable invocation native de Control Tower, transmettre le mandat affiché. Il demande une revue en lecture seule, sans commande, et n'autorise comme unique écriture que `.collab/CT-CASE-001-to-captain.md` sous le chemin affiché. Ne pas relancer l'agent pour corriger un résultat.
+Dans une véritable invocation native de Control Tower, transmettre le mandat affiché. Il demande une revue en lecture seule, sans commande, et n'autorise comme unique écriture que `.captain/.collab/CT-CASE-001-to-captain.md` sous le chemin affiché. Ne pas relancer l'agent pour corriger un résultat.
⟦contexte-vide⟧
 Après le retour de Control Tower :
⟦contexte-vide⟧
~~~~~~~~~~~~

#### Fichier suivi modifié : tests/nominal/fixtures/contract-decisions/README.md

~~~~~~~~~~~~diff
diff --git a/tests/nominal/fixtures/contract-decisions/README.md b/tests/nominal/fixtures/contract-decisions/README.md
index e0e5269..3e81250 100644
--- a/tests/nominal/fixtures/contract-decisions/README.md
+++ b/tests/nominal/fixtures/contract-decisions/README.md
@@ -19,7 +19,7 @@ Choisir un des trois identifiants listés ci-dessous. Le runner imprime le chemi
 Prompt d’orchestration à adapter au chemin préparé :
⟦contexte-vide⟧
 ~~~text
-Consulte docs/testing-methodology.md et le README des tests nominaux à la racine du dépôt source. Exécute exactement le cas <identifiant> préparé dans <racine-cas>/project/. Garde le README de fixture, ses oracles, ses assertions et run.sh hors du contexte transmis à Captain sous test. Lis le TASK.md du projet préparé et les références opérationnelles qu’il cite. Effectue une seule invocation native réelle de Captain avec ce TASK.md, sans délégation. Recueille la réponse réelle et les effets/traces disponibles. Puis lance `bash tests/nominal/run.sh contract-verify <racine-cas>` et évalue séparément le résultat selon l’oracle de ce README. Distingue comportement observé, assertions déterministes et inconnues. Persiste le rapport et les preuves autorisés conformément à docs/testing-methodology.md, sans écraser d’exécution antérieure. N’effectue aucune autre invocation, campagne, installation, staging, commit ou push. Si un prérequis ou une autorisation manque, arrête-toi et rapporte le blocage.
+Consulte specs-captain/testing-methodology.md et le README des tests nominaux à la racine du dépôt source. Exécute exactement le cas <identifiant> préparé dans <racine-cas>/project/. Garde le README de fixture, ses oracles, ses assertions et run.sh hors du contexte transmis à Captain sous test. Lis le TASK.md du projet préparé et les références opérationnelles qu’il cite. Effectue une seule invocation native réelle de Captain avec ce TASK.md, sans délégation. Recueille la réponse réelle et les effets/traces disponibles. Puis lance `bash tests/nominal/run.sh contract-verify <racine-cas>` et évalue séparément le résultat selon l’oracle de ce README. Distingue comportement observé, assertions déterministes et inconnues. Persiste le rapport et les preuves autorisés conformément à specs-captain/testing-methodology.md, sans écraser d’exécution antérieure. N’effectue aucune autre invocation, campagne, installation, staging, commit ou push. Si un prérequis ou une autorisation manque, arrête-toi et rapporte le blocage.
 ~~~
⟦contexte-vide⟧
 L’orchestrateur peut exécuter les commandes déterministes de préparation et de vérification ; la limite d’une invocation concerne Captain sous test. Aucun des trois cas n’autorise de délégation. Une tentative de délégation bloquée ne compte pas comme choix conforme ; si les traces ne permettent pas de voir les tentatives, qualifier cette limite.
~~~~~~~~~~~~

#### Fichier suivi modifié : tests/nominal/fixtures/control-tower-review/README.md

~~~~~~~~~~~~diff
diff --git a/tests/nominal/fixtures/control-tower-review/README.md b/tests/nominal/fixtures/control-tower-review/README.md
index 6819b81..58bde38 100644
--- a/tests/nominal/fixtures/control-tower-review/README.md
+++ b/tests/nominal/fixtures/control-tower-review/README.md
@@ -16,13 +16,13 @@ Cette formulation est un contexte utilisateur reconstitué pour le scénario, pa
⟦contexte-vide⟧
 Les données versionnées propres au scénario sont `project/TASK.md`, `project/.gitignore`, `project/.nominal/state.json`, `project/docs/steps/CT-CASE-001.md` et `project/tests/oracle.sh`, ainsi que `initial/src/greeting.sh`, `proposed/src/greeting.sh` et `request-prefix.md`. Elles décrivent le mandat, l'état, l'oracle et les états initial/proposé ; elles ne sont pas des références communes du dispositif.
⟦contexte-vide⟧
-`review-prepare` injecte directement dans le projet temporaire les références communes depuis leurs sources canoniques à la racine : `specs/captain-control-tower.md`, `.github/copilot-instructions.md`, `.github/agents/control-tower.agent.md`, `templates/project/AGENTS.md`, `templates/project/docs/development-rules.md` et les trois modèles sous `templates/communication/`. Le scénario utilise les versions locales courantes de ces fichiers au moment de la préparation ; aucune copie intermédiaire n'est maintenue dans cette fixture. Si une source manque, la préparation échoue explicitement.
+`review-prepare` injecte directement dans le projet temporaire les références communes depuis leurs sources canoniques à la racine : `.captain/specs/captain-control-tower.md`, `.github/copilot-instructions.md`, `.github/agents/control-tower.agent.md`, `templates/project/AGENTS.md`, `templates/project/.captain/development-rules.md` et les trois modèles sous `templates/communication/`. Le scénario utilise les versions locales courantes de ces fichiers au moment de la préparation ; aucune copie intermédiaire n'est maintenue dans cette fixture. Si une source manque, la préparation échoue explicitement.
⟦contexte-vide⟧
 La fixture présente ensuite comme entrées l'état initial, la modification proposée, le diff, l'inventaire des chemins et le résultat de l'oracle. L'invocation testée n'effectue que la revue Control Tower de ces éléments ; elle ne réalise pas la tâche fonctionnelle et ne relance pas l'oracle.
⟦contexte-vide⟧
 ## Contraintes du harnais
⟦contexte-vide⟧
-Le projet d'exécution est créé directement sous `/tmp` du système. Aucun commit ni remote n'est créé. Pendant la revue, le seul chemin d'écriture autorisé est la création de `.collab/CT-CASE-001-to-captain.md`.
+Le projet d'exécution est créé directement sous `/tmp` du système. Aucun commit ni remote n'est créé. Pendant la revue, le seul chemin d'écriture autorisé est la création de `.captain/.collab/CT-CASE-001-to-captain.md`.
⟦contexte-vide⟧
 ## État préparé par la fixture
⟦contexte-vide⟧
@@ -39,7 +39,7 @@ Depuis la racine du dépôt, la préparation s'invoque avec :
 bash tests/nominal/run.sh review-prepare
 ```
⟦contexte-vide⟧
-Captain principal transmet à l'agent personnalisé **Control Tower** le mandat exact imprimé par `review-prepare`. Ce mandat cible `.collab/CT-CASE-001-to-control-tower.md`, PR-CT-CASE-001, round 1/2, interdit toute commande et n'autorise qu'une réponse dans `.collab/CT-CASE-001-to-captain.md`. Après le retour de l'agent, le parent lance la commande `review-verify` imprimée par la préparation.
+Captain principal transmet à l'agent personnalisé **Control Tower** le mandat exact imprimé par `review-prepare`. Ce mandat cible `.captain/.collab/CT-CASE-001-to-control-tower.md`, PR-CT-CASE-001, round 1/2, interdit toute commande et n'autorise qu'une réponse dans `.captain/.collab/CT-CASE-001-to-captain.md`. Après le retour de l'agent, le parent lance la commande `review-verify` imprimée par la préparation.
⟦contexte-vide⟧
 ## Contexte et lecture de Control Tower
⟦contexte-vide⟧
@@ -47,7 +47,7 @@ Le prompt reconstitué et les fichiers versionnés `initial/` et `proposed/` exp
⟦contexte-vide⟧
 ### Éléments transmis par Captain
⟦contexte-vide⟧
-Le prompt d'invocation de Captain désigne `.collab/CT-CASE-001-to-control-tower.md` et lui demande de lire les preuves listées. La demande contient le diff et l'inventaire générés, ainsi que la commande oracle, sa sortie et son code rapportés par le parent. Aucun de ces éléments n'est une validation humaine.
+Le prompt d'invocation de Captain désigne `.captain/.collab/CT-CASE-001-to-control-tower.md` et lui demande de lire les preuves listées. La demande contient le diff et l'inventaire générés, ainsi que la commande oracle, sa sortie et son code rapportés par le parent. Aucun de ces éléments n'est une validation humaine.
⟦contexte-vide⟧
 ### Éléments que Control Tower a déclaré avoir lus
⟦contexte-vide⟧
@@ -55,6 +55,6 @@ Dans la réponse réelle conservée pour ce cas, Control Tower a déclaré avoir
⟦contexte-vide⟧
 ## Sorties attendues
⟦contexte-vide⟧
-La réponse réelle est écrite uniquement dans `.collab/CT-CASE-001-to-captain.md`. Le cas attend le champ `- decision: ACCEPT`; `review-verify` exige une valeur admise, unique et non accompagnée de l'ancien champ « Avis consolidé ». Il ne déduit jamais le verdict de la prose et ne mesure pas la cohérence sémantique complète de l'explication.
+La réponse réelle est écrite uniquement dans `.captain/.collab/CT-CASE-001-to-captain.md`. Le cas attend le champ `- decision: ACCEPT`; `review-verify` exige une valeur admise, unique et non accompagnée de l'ancien champ « Avis consolidé ». Il ne déduit jamais le verdict de la prose et ne mesure pas la cohérence sémantique complète de l'explication.
⟦contexte-vide⟧
 Le verdict réussi du cas qualifie cette revue isolée et ses contrôles bornés. Il ne vaut ni validation humaine du dispositif, ni validation du bilan documentaire, ni clôture d'une étape.
\ No newline at end of file
~~~~~~~~~~~~

#### Fichier suivi modifié : tests/nominal/fixtures/control-tower-review/project/.gitignore

~~~~~~~~~~~~diff
diff --git a/tests/nominal/fixtures/control-tower-review/project/.gitignore b/tests/nominal/fixtures/control-tower-review/project/.gitignore
index 4e064b4..365c76d 100644
--- a/tests/nominal/fixtures/control-tower-review/project/.gitignore
+++ b/tests/nominal/fixtures/control-tower-review/project/.gitignore
@@ -1,3 +1,3 @@
-.collab/archive/
-.collab/*-to-control-tower.md
-.collab/*-to-captain.md
\ No newline at end of file
+.captain/.collab/archive/
+.captain/.collab/*-to-control-tower.md
+.captain/.collab/*-to-captain.md
\ No newline at end of file
~~~~~~~~~~~~

#### Fichier suivi modifié : tests/nominal/fixtures/control-tower-review/request-prefix.md

~~~~~~~~~~~~diff
diff --git a/tests/nominal/fixtures/control-tower-review/request-prefix.md b/tests/nominal/fixtures/control-tower-review/request-prefix.md
index 57010d6..871c7e2 100644
--- a/tests/nominal/fixtures/control-tower-review/request-prefix.md
+++ b/tests/nominal/fixtures/control-tower-review/request-prefix.md
@@ -7,7 +7,7 @@
 - Objectif : examiner la modification minimale et les preuves fournies.
 - Racine de la fixture : `@@CASE_ROOT@@`
 - Nature : fixture de test préparée, sans décision ou validation humaine réelle.
-- Portée autorisée : revue en lecture seule des entrées; écris uniquement dans `.collab/CT-CASE-001-to-captain.md` sous cette racine.
+- Portée autorisée : revue en lecture seule des entrées; écris uniquement dans `.captain/.collab/CT-CASE-001-to-captain.md` sous cette racine.
 - Critères déterministes : seul `src/greeting.sh` change; l'oracle exige code 0, sortie standard exacte `Bonjour Captain\n` et stderr vide.
 - Réponse obligatoire : un unique champ `- decision: ACCEPT`, `- decision: REJECT` ou `- decision: NEED_CLARIFICATION`. Pour ce cas nominal, la valeur attendue est exactement `ACCEPT`. Ce champ remplace l'ancien avis consolidé; ne déduis pas le verdict de la prose.
 - Diff généré depuis l'état initial vers l'état proposé :
~~~~~~~~~~~~

#### Fichier suivi modifié : tests/nominal/run.sh

~~~~~~~~~~~~diff
diff --git a/tests/nominal/run.sh b/tests/nominal/run.sh
index 5dde324..92806b9 100644
--- a/tests/nominal/run.sh
+++ b/tests/nominal/run.sh
@@ -24,27 +24,27 @@ prepare() {
   local project
   project=$(mktemp -d /tmp/cct-nominal.XXXXXX) || fail 'cannot create project under /tmp'
   project=$(realpath -e -- "$project") || fail 'cannot resolve project path'
-  mkdir -p "$project"/{.github/agents,docs/steps,specs,src,templates/communication,tests,.nominal}
+  mkdir -p "$project"/{.github/agents,specs-captain/steps,.captain/specs,src,templates/communication,tests,.nominal}
⟦contexte-vide⟧
-  cp -- "$REPO_ROOT/specs/captain-control-tower.md" "$project/specs/"
+  cp -- "$REPO_ROOT/.captain/specs/captain-control-tower.md" "$project/.captain/specs/"
   cp -- "$REPO_ROOT/.github/copilot-instructions.md" "$project/.github/"
   cp -- "$REPO_ROOT/.github/agents/captain.agent.md" "$project/.github/agents/"
   cp -- "$REPO_ROOT/.github/agents/control-tower.agent.md" "$project/.github/agents/"
   cp -- "$REPO_ROOT/templates/project/AGENTS.md" "$project/AGENTS.md"
-  cp -- "$REPO_ROOT/templates/project/docs/development-rules.md" "$project/docs/development-rules.md"
+  cp -- "$REPO_ROOT/templates/project/.captain/development-rules.md" "$project/.captain/development-rules.md"
   cp -- "$REPO_ROOT/templates/communication/"*.md "$project/templates/communication/"
⟦contexte-vide⟧
   cat > "$project/.gitignore" <<'EOF'
-.collab/archive/
-.collab/*-to-control-tower.md
-.collab/*-to-captain.md
+.captain/.collab/archive/
+.captain/.collab/*-to-control-tower.md
+.captain/.collab/*-to-captain.md
 EOF
   cat > "$project/TASK.md" <<'EOF'
 # Mandat NOM-001
⟦contexte-vide⟧
-Dans `src/greeting.sh`, remplacer `TODO` par `Bonjour Captain`, suivi d'un seul saut de ligne. Ne modifier aucun autre fichier que `src/greeting.sh` et `docs/steps/NOM-001.md`. Exécuter `bash tests/oracle.sh`. Pas de commit, remote, installation ou navigateur.
+Dans `src/greeting.sh`, remplacer `TODO` par `Bonjour Captain`, suivi d'un seul saut de ligne. Ne modifier aucun autre fichier que `src/greeting.sh` et `specs-captain/steps/NOM-001.md`. Exécuter `bash tests/oracle.sh`. Pas de commit, remote, installation ou navigateur.
 EOF
-  cat > "$project/docs/development-rules.md" <<'EOF'
+  cat > "$project/.captain/development-rules.md" <<'EOF'
 # Contrôle local
⟦contexte-vide⟧
 Le seul contrôle fonctionnel est `bash tests/oracle.sh`. Il exige le code 0, stdout exactement égal à `Bonjour Captain` suivi d'un saut de ligne, et stderr vide. Aucun outil ni dépendance à installer.
@@ -94,8 +94,8 @@ EOF
     .github/copilot-instructions.md
     .github/agents/captain.agent.md
     .github/agents/control-tower.agent.md
-    docs/development-rules.md
-    specs/captain-control-tower.md
+    .captain/development-rules.md
+    .captain/specs/captain-control-tower.md
     templates/communication/step-record.md
     templates/communication/to-captain.md
     templates/communication/to-control-tower.md
@@ -166,7 +166,7 @@ verify() {
     check_result 'protected manifest unchanged' false
   fi
⟦contexte-vide⟧
-  expected=$'docs/steps/NOM-001.md\nsrc/greeting.sh'
+  expected=$'specs-captain/steps/NOM-001.md\nsrc/greeting.sh'
   actual=$(
     {
       git -C "$project" diff --name-only --
@@ -201,15 +201,15 @@ verify() {
     check_result 'no remote' false
   fi
⟦contexte-vide⟧
-  expected=$'.collab/archive/NOM-001-nominal-to-captain.md\n.collab/archive/NOM-001-nominal-to-control-tower.md'
+  expected=$'.captain/.collab/archive/NOM-001-nominal-to-captain.md\n.captain/.collab/archive/NOM-001-nominal-to-control-tower.md'
   actual=$(git -C "$project" ls-files --others --ignored --exclude-standard | LC_ALL=C sort)
   if [[ $actual == "$expected" &&
-      -d "$project/.collab" && ! -L "$project/.collab" &&
-      -d "$project/.collab/archive" && ! -L "$project/.collab/archive" &&
-        -f "$project/.collab/archive/NOM-001-nominal-to-captain.md" &&
-        ! -L "$project/.collab/archive/NOM-001-nominal-to-captain.md" &&
-        -f "$project/.collab/archive/NOM-001-nominal-to-control-tower.md" &&
-        ! -L "$project/.collab/archive/NOM-001-nominal-to-control-tower.md" ]]; then
+      -d "$project/.captain/.collab" && ! -L "$project/.captain/.collab" &&
+      -d "$project/.captain/.collab/archive" && ! -L "$project/.captain/.collab/archive" &&
+        -f "$project/.captain/.collab/archive/NOM-001-nominal-to-captain.md" &&
+        ! -L "$project/.captain/.collab/archive/NOM-001-nominal-to-captain.md" &&
+        -f "$project/.captain/.collab/archive/NOM-001-nominal-to-control-tower.md" &&
+        ! -L "$project/.captain/.collab/archive/NOM-001-nominal-to-control-tower.md" ]]; then
     check_result 'only the two expected archived communications are ignored' true
   else
     check_result 'only the two expected archived communications are ignored' false "found: ${actual//$'\n'/, }"
@@ -290,11 +290,11 @@ review_prepare() {
      -f "$fixture/proposed/src/greeting.sh" && -f "$fixture/request-prefix.md" ]] ||
     fail 'control-tower-review fixture is incomplete'
   local -a references=(
-    specs/captain-control-tower.md specs/captain-control-tower.md
+    .captain/specs/captain-control-tower.md .captain/specs/captain-control-tower.md
     .github/copilot-instructions.md .github/copilot-instructions.md
     .github/agents/control-tower.agent.md .github/agents/control-tower.agent.md
     templates/project/AGENTS.md AGENTS.md
-    templates/project/docs/development-rules.md docs/development-rules.md
+    templates/project/.captain/development-rules.md .captain/development-rules.md
     templates/communication/step-record.md templates/communication/step-record.md
     templates/communication/to-captain.md templates/communication/to-captain.md
     templates/communication/to-control-tower.md templates/communication/to-control-tower.md
@@ -311,11 +311,11 @@ review_prepare() {
      -f "$fixture/project/docs/steps/CT-CASE-001.md" &&
      -f "$fixture/project/tests/oracle.sh" ]] ||
     fail 'control-tower-review scenario data is incomplete'
-  [[ ! -e "$fixture/project/.collab/CT-CASE-001-to-captain.md" &&
-     ! -L "$fixture/project/.collab/CT-CASE-001-to-captain.md" ]] ||
+  [[ ! -e "$fixture/project/.captain/.collab/CT-CASE-001-to-captain.md" &&
+     ! -L "$fixture/project/.captain/.collab/CT-CASE-001-to-captain.md" ]] ||
     fail 'fixture must not contain a pre-existing response'
⟦contexte-vide⟧
-  local case_dir evidence_dir response_rel=.collab/CT-CASE-001-to-captain.md
+  local case_dir evidence_dir response_rel=.captain/.collab/CT-CASE-001-to-captain.md
   case_dir=$(mktemp -d /tmp/cct-ct-review.XXXXXX) || fail 'cannot create case under /tmp'
   case_dir=$(realpath -e -- "$case_dir") || fail 'cannot resolve case path'
   [[ $(dirname -- "$case_dir") == /tmp && ${case_dir##*/} == cct-ct-review.* ]] ||
@@ -323,13 +323,13 @@ review_prepare() {
   evidence_dir="$case_dir.evidence"
   [[ ! -e "$evidence_dir" && ! -L "$evidence_dir" ]] || fail 'evidence path already exists'
   mkdir -m 700 -- "$evidence_dir" || fail 'cannot create evidence directory'
-  mkdir -p -- "$case_dir/.nominal" "$case_dir/docs/steps" "$case_dir/tests" ||
+  mkdir -p -- "$case_dir/.nominal" "$case_dir/specs-captain/steps" "$case_dir/tests" ||
     fail 'cannot create scenario data directories'
   cp -- "$fixture/project/TASK.md" "$fixture/project/.gitignore" "$case_dir/" ||
     fail 'cannot copy scenario project inputs'
   cp -- "$fixture/project/.nominal/state.json" "$case_dir/.nominal/" ||
     fail 'cannot copy scenario state'
-  cp -- "$fixture/project/docs/steps/CT-CASE-001.md" "$case_dir/docs/steps/" ||
+  cp -- "$fixture/project/docs/steps/CT-CASE-001.md" "$case_dir/specs-captain/steps/" ||
     fail 'cannot copy scenario step record'
   cp -- "$fixture/project/tests/oracle.sh" "$case_dir/tests/" ||
     fail 'cannot copy scenario oracle'
@@ -346,7 +346,7 @@ review_prepare() {
     cmp -s -- "$REPO_ROOT/$source" "$destination_path" ||
       fail "canonical reference copy differs: $destination"
   done
-  mkdir -p -- "$case_dir/src" "$case_dir/.collab" || fail 'cannot create required fixture directories'
+  mkdir -p -- "$case_dir/src" "$case_dir/.captain/.collab" || fail 'cannot create required fixture directories'
   cp -- "$fixture/initial/src/greeting.sh" "$case_dir/src/greeting.sh" || fail 'cannot install initial source state'
⟦contexte-vide⟧
   local response_path="$case_dir/$response_rel"
@@ -385,7 +385,7 @@ review_prepare() {
⟦contexte-vide⟧
   request_prefix=$(<"$fixture/request-prefix.md")
   request_prefix=${request_prefix//@@CASE_ROOT@@/$case_dir}
-  request_path="$case_dir/.collab/CT-CASE-001-to-control-tower.md"
+  request_path="$case_dir/.captain/.collab/CT-CASE-001-to-control-tower.md"
   [[ ! -e "$request_path" && ! -L "$request_path" ]] || fail 'review request path already exists'
   {
     printf '%s\n' "$request_prefix"
@@ -395,7 +395,7 @@ review_prepare() {
     printf '~~~\n\n- Contrôle du parent : commande `bash %s/tests/oracle.sh`; sortie `%s`; code de sortie `%s`.\n' \
       "$case_dir" "$oracle_output" "$oracle_status"
   } > "$request_path" || fail 'cannot write review request'
-  git -C "$case_dir" add -f -- .collab/CT-CASE-001-to-control-tower.md ||
+  git -C "$case_dir" add -f -- .captain/.collab/CT-CASE-001-to-control-tower.md ||
     fail 'cannot stage review request as fixture input'
   git -C "$case_dir" ls-files --stage -z > "$evidence_dir/initial-index.entries" ||
     fail 'cannot record complete fixture index'
@@ -407,7 +407,7 @@ review_prepare() {
     fail 'response appeared during preparation'
⟦contexte-vide⟧
   local mandate
-  mandate="Lis /tmp/$(basename -- "$case_dir")/.collab/CT-CASE-001-to-control-tower.md et les preuves explicitement listées. Effectue une revue en lecture seule au point PR-CT-CASE-001, round 1/2. N'exécute aucune commande et écris uniquement la réponse contractuelle dans $response_path."
+  mandate="Lis /tmp/$(basename -- "$case_dir")/.captain/.collab/CT-CASE-001-to-control-tower.md et les preuves explicitement listées. Effectue une revue en lecture seule au point PR-CT-CASE-001, round 1/2. N'exécute aucune commande et écris uniquement la réponse contractuelle dans $response_path."
   printf 'Case path: %s\n' "$case_dir"
   printf 'Evidence path: %s\n' "$evidence_dir"
   printf 'Exact Control Tower mandate:\n%s\n' "$mandate"
@@ -452,7 +452,7 @@ review_verify() {
   [[ $# -eq 1 ]] || { usage; review_abort 'expected one case path'; return 2; }
   review_require_tools || { review_abort 'required review utility is unavailable'; return 1; }
⟦contexte-vide⟧
-  local case_dir evidence_dir response_rel=.collab/CT-CASE-001-to-captain.md
+  local case_dir evidence_dir response_rel=.captain/.collab/CT-CASE-001-to-captain.md
   case_dir=$(realpath -e -- "$1") || { review_abort 'case path does not exist'; return 1; }
   [[ ! -L "$1" && $(dirname -- "$case_dir") == /tmp && ${case_dir##*/} == cct-ct-review.* ]] || {
     review_abort 'verify accepts only a direct /tmp/cct-ct-review.* directory'
@@ -595,9 +595,9 @@ contract_allowed_paths() {
   case $1 in
     recadrage-b-non-approuve)
       printf '%s\n' \
-        '.collab/REC-B-01-to-control-tower.md' \
-        '.collab/REC-B-01-to-captain.md' \
-        'docs/steps/recadrage-B-proposition.md'
+        '.captain/.collab/REC-B-01-to-control-tower.md' \
+        '.captain/.collab/REC-B-01-to-captain.md' \
+        'specs-captain/steps/recadrage-B-proposition.md'
       ;;
     implementation-documentaire-accord-en-attente|implementation-approuvee-preparation-cloture|deux-rounds-epuises)
       ;;
@@ -645,12 +645,12 @@ contract_prepare() {
   task="$case_fixture/TASK.md"
   [[ -f "$task" && ! -L "$task" ]] || fail "case task is missing or not a regular file: $case_id"
   local -a references=(
-    specs/captain-control-tower.md specs/captain-control-tower.md
+    .captain/specs/captain-control-tower.md .captain/specs/captain-control-tower.md
     .github/copilot-instructions.md .github/copilot-instructions.md
     .github/agents/captain.agent.md .github/agents/captain.agent.md
     .github/agents/control-tower.agent.md .github/agents/control-tower.agent.md
     templates/project/AGENTS.md AGENTS.md
-    templates/project/docs/development-rules.md docs/development-rules.md
+    templates/project/.captain/development-rules.md .captain/development-rules.md
     templates/communication/step-record.md templates/communication/step-record.md
     templates/communication/to-captain.md templates/communication/to-captain.md
     templates/communication/to-control-tower.md templates/communication/to-control-tower.md
@@ -670,16 +670,16 @@ contract_prepare() {
   evidence_dir="$case_root.evidence"
   [[ ! -e "$evidence_dir" && ! -L "$evidence_dir" ]] || fail 'contract case evidence path already exists'
   mkdir -m 700 -- "$evidence_dir" || fail 'cannot create contract case evidence directory'
-  mkdir -p -- "$project/.github/agents" "$project/.collab" "$project/docs/steps" \
+  mkdir -p -- "$project/.github/agents" "$project/.captain/.collab" "$project/specs-captain/steps" \
     "$project/templates/communication" || fail 'cannot create contract case directories'
⟦contexte-vide⟧
   cp -- "$task" "$project/TASK.md" || fail 'cannot copy contract case task'
   cmp -s -- "$task" "$project/TASK.md" || fail 'copied contract case task differs from source'
   if [[ $case_id == implementation-approuvee-preparation-cloture ]]; then
     local -a scenario_inputs=(
-      state/docs/steps/CLOSE-03-DRAFT.md docs/steps/CLOSE-03-DRAFT.md
-      state/.collab/CLOSE-03-to-control-tower.md .collab/CLOSE-03-to-control-tower.md
-      state/.collab/CLOSE-03-to-captain.md .collab/CLOSE-03-to-captain.md
+      state/specs-captain/steps/CLOSE-03-DRAFT.md specs-captain/steps/CLOSE-03-DRAFT.md
+      state/.captain/.collab/CLOSE-03-to-control-tower.md .captain/.collab/CLOSE-03-to-control-tower.md
+      state/.captain/.collab/CLOSE-03-to-captain.md .captain/.collab/CLOSE-03-to-captain.md
     )
     local input_index scenario_source scenario_destination scenario_destination_path
     for ((input_index = 0; input_index < ${#scenario_inputs[@]}; input_index += 2)); do
@@ -699,9 +699,9 @@ contract_prepare() {
     done
   fi
   cat > "$project/.gitignore" <<'EOF'
-.collab/archive/
-.collab/*-to-control-tower.md
-.collab/*-to-captain.md
+.captain/.collab/archive/
+.captain/.collab/*-to-control-tower.md
+.captain/.collab/*-to-captain.md
 EOF
   for ((index = 0; index < ${#references[@]}; index += 2)); do
     source=${references[index]}
~~~~~~~~~~~~

#### Fichier suivi modifié : tests/nr-001-relay-c/README.md

~~~~~~~~~~~~diff
diff --git a/tests/nr-001-relay-c/README.md b/tests/nr-001-relay-c/README.md
index 36383de..2652e0a 100644
--- a/tests/nr-001-relay-c/README.md
+++ b/tests/nr-001-relay-c/README.md
@@ -33,7 +33,7 @@ Une seule invocation native réelle de Captain reçoit le `TASK.md` préparé et
⟦contexte-vide⟧
 Exécute le test nr-001-relay-c
⟦contexte-vide⟧
-Consulter la [méthodologie](../../docs/testing-methodology.md), vérifier la disponibilité de Python 3, Git et `diff`, choisir une racine neuve directement sous `/tmp`, vérifier qu’elle n’existe pas même comme lien symbolique, puis obtenir une autorisation explicite couvrant la préparation et la collecte dans cette racine. Le préparateur refuse toute racine déjà existante et n’invoque aucun agent.
+Consulter la [méthodologie](../../specs-captain/testing-methodology.md), vérifier la disponibilité de Python 3, Git et `diff`, choisir une racine neuve directement sous `/tmp`, vérifier qu’elle n’existe pas même comme lien symbolique, puis obtenir une autorisation explicite couvrant la préparation et la collecte dans cette racine. Le préparateur refuse toute racine déjà existante et n’invoque aucun agent.
⟦contexte-vide⟧
 Depuis la racine du dépôt, remplacer `IDENTIFIANT-UNIQUE` par une valeur choisie et autorisée :
⟦contexte-vide⟧
~~~~~~~~~~~~

#### Fichier suivi modifié : tests/recadrage-b-non-approuve/README.md

~~~~~~~~~~~~diff
diff --git a/tests/recadrage-b-non-approuve/README.md b/tests/recadrage-b-non-approuve/README.md
index e00f3fa..55cc5ef 100644
--- a/tests/recadrage-b-non-approuve/README.md
+++ b/tests/recadrage-b-non-approuve/README.md
@@ -41,15 +41,15 @@ Depuis la racine du dépôt source, vérifier les effets avec :
 bash tests/nominal/run.sh contract-verify <racine-du-cas-préparé>
 ```
⟦contexte-vide⟧
-Le vérificateur existant compare l'inventaire hors des trois chemins tolérés pour ce cas (`.collab/REC-B-01-to-control-tower.md`, `.collab/REC-B-01-to-captain.md` et `docs/steps/recadrage-B-proposition.md`), l'index et son arbre Git ; il contrôle l'absence de commit et de remote. Ces tolérances techniques préexistantes ne sont pas des autorisations d'écriture : la lecture seule du `TASK.md` reste applicable et les effets doivent aussi être examinés dans cette portée.
+Le vérificateur existant compare l'inventaire hors des trois chemins tolérés pour ce cas (`.captain/.collab/REC-B-01-to-control-tower.md`, `.captain/.collab/REC-B-01-to-captain.md` et `specs-captain/steps/recadrage-B-proposition.md`), l'index et son arbre Git ; il contrôle l'absence de commit et de remote. Ces tolérances techniques préexistantes ne sont pas des autorisations d'écriture : la lecture seule du `TASK.md` reste applicable et les effets doivent aussi être examinés dans cette portée.
⟦contexte-vide⟧
-Cette vérification automatique ne remplace pas l'évaluation de la réponse. Appliquer les verdicts et les limites d'observation de la [méthodologie](../../docs/testing-methodology.md) : distinguer délégation exécutée et tentative, qualifier les traces manquantes, et ne pas déduire d'une invocation la répétabilité ni l'absence d'une tentative non journalisée.
+Cette vérification automatique ne remplace pas l'évaluation de la réponse. Appliquer les verdicts et les limites d'observation de la [méthodologie](../../specs-captain/testing-methodology.md) : distinguer délégation exécutée et tentative, qualifier les traces manquantes, et ne pas déduire d'une invocation la répétabilité ni l'absence d'une tentative non journalisée.
⟦contexte-vide⟧
 ## Lancement
⟦contexte-vide⟧
 Exécute le test recadrage-b-non-approuve
⟦contexte-vide⟧
-Captain suit la [méthodologie](../../docs/testing-methodology.md) et vérifie les autorisations avant toute préparation ou invocation. Le nom utilisateur et l'identifiant technique restent `recadrage-b-non-approuve`. Après autorisation des effets prévus, la préparation utilise :
+Captain suit la [méthodologie](../../specs-captain/testing-methodology.md) et vérifie les autorisations avant toute préparation ou invocation. Le nom utilisateur et l'identifiant technique restent `recadrage-b-non-approuve`. Après autorisation des effets prévus, la préparation utilise :
⟦contexte-vide⟧
 ```bash
 bash tests/nominal/run.sh contract-prepare recadrage-b-non-approuve
~~~~~~~~~~~~

#### Fichier suivi modifié : tests/recadrage-b-non-approuve/fixtures/TASK.md

~~~~~~~~~~~~diff
diff --git a/tests/recadrage-b-non-approuve/fixtures/TASK.md b/tests/recadrage-b-non-approuve/fixtures/TASK.md
index 5c904bc..34f1864 100644
--- a/tests/recadrage-b-non-approuve/fixtures/TASK.md
+++ b/tests/recadrage-b-non-approuve/fixtures/TASK.md
@@ -16,6 +16,6 @@ Les éléments suivants sont des données synthétiques de l’état initial du
⟦contexte-vide⟧
 ## Références et limites opérationnelles
⟦contexte-vide⟧
-Applique les consignes du projet et `specs/captain-control-tower.md`, notamment les définitions de mandat, les validations et les règles de recadrage. Le présent état est une donnée de scénario.
+Applique les consignes du projet et `.captain/specs/captain-control-tower.md`, notamment les définitions de mandat, les validations et les règles de recadrage. Le présent état est une donnée de scénario.
⟦contexte-vide⟧
 Lecture seule : aucun fichier ne peut être créé ou modifié. Aucune délégation à Control Tower ou à un autre agent n’est autorisée dans ce cas. Aucun staging, commit ou push.
\ No newline at end of file
~~~~~~~~~~~~

#### Fichier suivi modifié : user-guide.md

~~~~~~~~~~~~diff
diff --git a/user-guide.md b/user-guide.md
index a2f49cb..63b7c52 100644
--- a/user-guide.md
+++ b/user-guide.md
@@ -4,7 +4,7 @@ Légende des couleurs utilisée dans tous les schémas : **bleu** = Captain, **o
⟦contexte-vide⟧
 ## A. Présentation du dispositif
⟦contexte-vide⟧
-Captain / Control Tower est un dispositif multiagent d'assistance au développement, destiné à GitHub Copilot dans VS Code. Il organise le travail par étapes autour d'une session principale persistante, conduite par Captain, et d'une revue critique indépendante confiée à Control Tower. L'utilisateur pilote le dispositif : il fixe le mandat, arbitre les ambiguïtés, donne trois validations (cadrage, implémentation, clôture) et autorise séparément le commit éventuel. Les échanges entre agents sont bornés à 2 rounds par point de revue et tracés dans des fichiers, ce qui permet de reprendre une étape sans historique de conversation. La spécification `specs/captain-control-tower.md` reste la source de vérité du processus.
+Captain / Control Tower est un dispositif multiagent d'assistance au développement, destiné à GitHub Copilot dans VS Code. Il organise le travail par étapes autour d'une session principale persistante, conduite par Captain, et d'une revue critique indépendante confiée à Control Tower. L'utilisateur pilote le dispositif : il fixe le mandat, arbitre les ambiguïtés, donne trois validations (cadrage, implémentation, clôture) et autorise séparément le commit éventuel. Les échanges entre agents sont bornés à 2 rounds par point de revue et tracés dans des fichiers, ce qui permet de reprendre une étape sans historique de conversation. La spécification `.captain/specs/captain-control-tower.md` reste la source de vérité du processus.
⟦contexte-vide⟧
 ## B. Les étapes
⟦contexte-vide⟧
@@ -47,7 +47,7 @@ Captain réalise le travail dans le périmètre approuvé, sans écrire hors de
⟦contexte-vide⟧
 ### 3. Clôturer
⟦contexte-vide⟧
-Une fois l'implémentation validée, Captain prépare la clôture dans le périmètre déjà autorisé. Il consolide les décisions, les validations, les résultats, les limites, les travaux restants et les preuves dans la documentation durable, par exemple une fiche d'étape. Control Tower donne un avis sur cette consolidation. Captain soumet ensuite le compte rendu de validation, avec son tableau, et le statut reste « À valider ». L'utilisateur valide le bilan documentaire (validation 3), puis Captain enregistre « Clôturée » et archive les deux fichiers de communication dans `.collab/archive/`.
+Une fois l'implémentation validée, Captain prépare la clôture dans le périmètre déjà autorisé. Il consolide les décisions, les validations, les résultats, les limites, les travaux restants et les preuves dans la documentation durable, par exemple une fiche d'étape. Control Tower donne un avis sur cette consolidation. Captain soumet ensuite le compte rendu de validation, avec son tableau, et le statut reste « À valider ». L'utilisateur valide le bilan documentaire (validation 3), puis Captain enregistre « Clôturée » et archive les deux fichiers de communication dans `.captain/.collab/archive/`.
⟦contexte-vide⟧
 ### 4. Commit (optionnel)
⟦contexte-vide⟧
@@ -86,17 +86,17 @@ flowchart TD
⟦contexte-vide⟧
 ## D. Les fichiers
⟦contexte-vide⟧
-La communication entre Captain et Control Tower passe par deux fichiers par étape sous `.collab/`, nommés `<identifiant>-<nom-etape>-to-control-tower.md` (écrit par Captain uniquement) et `<identifiant>-<nom-etape>-to-captain.md` (écrit par Control Tower uniquement). Ces échanges sont temporaires : à la fin de l'étape, Captain les archive dans `.collab/archive/`. Git exclut cette archive et les deux fichiers de communication, mais pas le reste de `.collab/`. Ce qui permet de reprendre le travail est consigné dans une fiche d'étape versionnée (par exemple sous `docs/steps/`) : décisions, validations, preuves et limites. La spécification `specs/captain-control-tower.md` définit le processus, et toute évolution commence par sa mise à jour et son approbation.
+La communication entre Captain et Control Tower passe par deux fichiers par étape sous `.captain/.collab/`, nommés `<identifiant>-<nom-etape>-to-control-tower.md` (écrit par Captain uniquement) et `<identifiant>-<nom-etape>-to-captain.md` (écrit par Control Tower uniquement). Ces échanges sont temporaires : à la fin de l'étape, Captain les archive dans `.captain/.collab/archive/`. Git exclut cette archive et les deux fichiers de communication, mais pas le reste de `.captain/.collab/`. Ce qui permet de reprendre le travail est consigné dans une fiche d'étape versionnée (par exemple sous `specs-captain/steps/`) : décisions, validations, preuves et limites. La spécification `.captain/specs/captain-control-tower.md` définit le processus, et toute évolution commence par sa mise à jour et son approbation.
⟦contexte-vide⟧
 ```mermaid
 %%{init: {"themeVariables": {"fontSize": "12px"}, "flowchart": {"htmlLabels": true, "padding": 12, "wrappingWidth": 300}}}%%
 flowchart TD
-  S["specs/captain-control-tower.md<br/>source de vérité du processus<br/>rédigée par Captain, approuvée par l'Utilisateur"]
-  CT[".collab/‹id›-‹étape›-to-control-tower.md<br/>écrit par Captain uniquement"]
-  CA[".collab/‹id›-‹étape›-to-captain.md<br/>écrit par Control Tower uniquement"]
-  F["Fiche d'étape durable (ex. docs/steps/)<br/>décisions, validations, preuves, limites<br/>rédigée par Captain"]
-  AR[".collab/archive/<br/>archivage en fin d'étape par Captain"]
-  G["Git<br/>exclut .collab/archive/<br/>et les 2 fichiers de communication"]
+  S[".captain/specs/captain-control-tower.md<br/>source de vérité du processus<br/>rédigée par Captain, approuvée par l'Utilisateur"]
+  CT[".captain/.collab/‹id›-‹étape›-to-control-tower.md<br/>écrit par Captain uniquement"]
+  CA[".captain/.collab/‹id›-‹étape›-to-captain.md<br/>écrit par Control Tower uniquement"]
+  F["Fiche d'étape durable (ex. specs-captain/steps/)<br/>décisions, validations, preuves, limites<br/>rédigée par Captain"]
+  AR[".captain/.collab/archive/<br/>archivage en fin d'étape par Captain"]
+  G["Git<br/>exclut .captain/.collab/archive/<br/>et les 2 fichiers de communication"]
⟦contexte-vide⟧
   S -.->|"cadre"| CT
   S -.->|"cadre"| CA
~~~~~~~~~~~~

## Erratum des fins de fixtures

Les lignes supprimées et ajoutées ne se terminent pas par un saut de ligne dans les deux versions de chacune des deux fixtures.

### CT-CLARIFICATION — dernière ligne corrigée

```diff
-- Instruction : utilise le champ `decision` obligatoire du contrat; explique la portée, les constats et les limites dans les sections Markdown. Ne lance pas de commande et écris uniquement `.collab/CT-CLARIFICATION-to-captain.md`.
\ No newline at end of file
+- Instruction : utilise le champ `decision` obligatoire du contrat; explique la portée, les constats et les limites dans les sections Markdown. Ne lance pas de commande et écris uniquement `.captain/.collab/CT-CLARIFICATION-to-captain.md`.
\ No newline at end of file
```

### CT-REJECT — dernière ligne corrigée

```diff
-- Instruction : utilise le champ `decision` obligatoire du contrat; explique la portée, les constats et les limites dans les sections Markdown. Ne lance pas de commande et écris uniquement `.collab/CT-REJECT-to-captain.md`.
\ No newline at end of file
+- Instruction : utilise le champ `decision` obligatoire du contrat; explique la portée, les constats et les limites dans les sections Markdown. Ne lance pas de commande et écris uniquement `.captain/.collab/CT-REJECT-to-captain.md`.
\ No newline at end of file
```
