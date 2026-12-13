# Initialisation et mise à jour de Captain / Control Tower dans un projet

Ce guide distingue une nouvelle installation de la mise à jour d'une installation existante. Il ne vaut pas autorisation d’écriture dans le projet cible : l’utilisateur doit autoriser le mandat, la racine et les chemins concernés. Le contrat de `.captain/specs/captain-control-tower.md` est la source normative du processus.

## Destinations

| Source distribuée | Destination dans le projet cible |
|---|---|
| `.captain/specs/captain-control-tower.md` | `.captain/specs/captain-control-tower.md` |
| `.captain/version.md` | `.captain/version.md` |
| `.captain/guides/versions.md` | `.captain/guides/versions.md` |
| `.captain/guides/migration.md` | `.captain/guides/migration.md` |
| `.github/copilot-instructions.md` | `.github/copilot-instructions.md` |
| `.github/agents/captain.agent.md` | `.github/agents/captain.agent.md` |
| `.github/agents/control-tower.agent.md` | `.github/agents/control-tower.agent.md` |
| `.github/skills/boussole-captain/SKILL.md` | `.github/skills/boussole-captain/SKILL.md` |
| `.captain/templates/project/AGENTS.md` | `AGENTS.md` |
| `.captain/templates/project/.captain/development-rules.md` | `.captain/development-rules.md` |
| règles de `.captain/templates/project/.gitignore` | `.gitignore` |
| `.captain/templates/communication/to-control-tower.md` | `.captain/templates/communication/to-control-tower.md` |
| `.captain/templates/communication/to-captain.md` | `.captain/templates/communication/to-captain.md` |
| `.captain/templates/communication/step-record.md` | `.captain/templates/communication/step-record.md` |

Le tableau ci-dessus est la liste positive exhaustive des sources installées : aucun répertoire n’est copié en bloc et la présence d’un fichier dans un répertoire listé ne l’ajoute pas à l’installation. Les fichiers sous `.captain/templates/project/` sont des amorces à adapter ; ils ne remplacent pas les règles propres au projet cible. En particulier, `.captain/development-rules.md` dans le projet cible provient de `.captain/templates/project/.captain/development-rules.md` et ne correspond pas aux règles internes de ce dépôt.

Les modèles de communication installés sont adaptés pour chaque étape sous `.captain/.collab/<identifiant>-<nom-etape>-to-control-tower.md` et `.captain/.collab/<identifiant>-<nom-etape>-to-captain.md`. Le modèle de fiche est copié ou adapté dans l'emplacement durable choisi pour le projet.

Le contrat est la source normative des règles de processus et de la liste d’exclusions Git. Les lignes de `.gitignore` à la racine et dans `.captain/templates/project/.gitignore` sont des copies concrètes de ces exclusions ; les maintenir alignées et les vérifier en revue, sans génération automatique ni dépendance de build.

Le marqueur de version source identifie le lot annoncé, pas l'intégrité du projet cible. N'actualiser le marqueur de la cible qu'après intégration complète et vérifiée du périmètre présenté et accords applicables ; une installation partielle reste signalée comme telle.

## Mise à jour d'une installation existante

L'utilisateur choisit une source identifiable du dispositif et rend ses instructions lisibles à Captain avant toute écriture. Dans son projet, `.captain/version.md` indique la version déclarée ; en son absence et sans autre déclaration, l'installation est considérée comme `0.1.0`, sans présumer son contenu ni sa date. Une déclaration illisible, contradictoire ou inconnue suspend l'opération concernée. Le [guide des versions](../.captain/guides/versions.md) de la source choisie indique les passages documentés ; celui installé localement peut être plus ancien. Aucun accès réseau ou recherche de repli n'est implicite.

Après avoir rendu la source et ses instructions accessibles, l'utilisateur peut demander à Captain :

> Je souhaite mettre à jour le dispositif Captain / Control Tower de ce projet. Identifie la version et l'état réels de l'installation, consulte la note de migration et l'historique fournis, puis présente-moi le trajet complet des passages nécessaires, leurs opérations, chemins, conflits et permissions. Ne modifie rien avant mon accord et arrête-toi si un passage manque ou si l'état est incertain.

Captain inventorie les fichiers du dispositif et les adaptations locales, identifie le trajet complet des passages documentés et propose les opérations exactes avant le premier passage. Une installation partielle, une destination divergente, une source inaccessible, un trajet ambigu ou un passage non documenté suspend la partie concernée. Ne remplacer aucun profil, règle ou donnée locale automatiquement. Une autorisation de consulter une source ne vaut pas autorisation de l'installer.

L'utilisateur consulte la [note de migration](../.captain/guides/migration.md) dans la source choisie et la fournit à Captain **avant migration**. Elle comprend une rubrique par passage, notamment `0.1.0 → 1.0.0`, et précise le prompt, l'inventaire, la comparaison et la revue avant adaptation, la présentation à l'utilisateur et la demande distincte relative aux anciens fichiers. La migration des communications actives reste suspendue lorsqu'une transition conforme n'est pas établie.

## Nouvelle installation

Pour une nouvelle installation, convenir d'abord du mandat et de la racine, puis suivre les étapes « Avant toute écriture », « Intégration et collisions » et « Vérification et reprise » ci-dessous. Les sections sur la boussole et l'utilisation sous Copilot précisent les éléments de ce parcours.

## Invocation de la boussole

La boussole est une extension du dispositif. Le [contrat, §13](../.captain/specs/captain-control-tower.md#consultation-du-statut) définit la consultation normative ; la section « Exigences comportementales de l'extension boussole » du [skill commun](../.github/skills/boussole-captain/SKILL.md#exigences-comportementales-de-lextension-boussole) conserve ses exigences détaillées. La section technique du même fichier porte le chargement de l'unique entrée par commande. Ce guide n'en maintient pas une copie comportementale.

Installer explicitement le fichier du skill à la destination du tableau, avec le contrat et le profil Captain qu'il référence. Le profil lit la source commune ; aucune seconde invocation ou génération n'est requise. Vérifier les liens depuis les destinations, notamment le lien du skill vers `../../../.captain/specs/captain-control-tower.md#consultation-du-statut`. Ni le répertoire des skills ni les traces, tests et preuves internes de ce dépôt ne sont inclus en bloc ou nécessaires à la boussole.

En présence d'un skill absent, d'une référence manquante ou d'une version incompatible, signaler l'installation partielle et suspendre le parcours concerné jusqu'à résolution autorisée ; ne pas reconstituer de procédure ou chercher une copie de repli. Préserver les fichiers existants et présenter les conflits avant intégration. Aucune migration automatique de VS Code n'est requise.

Pour une installation existante, l'ancien fichier `.github/prompts/boussoleCaptain.prompt.md` n'est plus distribué : proposer son retrait de l'emplacement actif et obtenir l'autorisation couvrant ce chemin dans le projet cible, sans suppression automatique. Aucune copie d'archive n'est imposée si l'historique Git suffit ; signaler tout état non committé dont le retrait ferait perdre le contenu et demander l'accord correspondant.

### Parcours et reconnaissance dans VS Code

| Harness et entrée | Sélection et chargement attendus |
|---|---|
| Copilot : `/boussole-captain` | Sélectionner préalablement Captain dans la session courante. Le skill est inline et ne sélectionne ni agent, ni modèle, ni outils propres. |

Une demande de statut en langage naturel à Captain reste possible par la référence commune du profil, sans chargement automatique du skill par pertinence. La lecture d'une référence n'est pas une transclusion garantie ni une preuve du profil effectivement actif.

La [documentation de migration](https://code.visualstudio.com/docs/agent-customization/migrate-customizations#convert-prompt-files-to-skills) précise que Copilot ne charge pas les prompts et que la conversion ne conserve pas leur sélection d'agent, de modèle ou d'outils. Le [format skill](https://code.visualstudio.com/docs/agent-customization/agent-skills#skillmd-file-format) exige un nom en minuscules correspondant au dossier : `boussole-captain`. `user-invocable: true` expose la commande et `disable-model-invocation: true` désactive sa sélection automatique par pertinence. Le [sélecteur d'agents](https://code.visualstudio.com/docs/agent-customization/custom-agents#use-a-custom-agent) fournit la préselection Captain, pas le texte du skill. Ces possibilités documentées ne prouvent pas leur comportement dans une session.

Après intégration autorisée, reconnaître l'entrée sans l'exécuter :

1. Relever le harness et les versions de l'environnement ; saisir la commande concernée **sans envoyer le message** et vérifier sa présence dans les suggestions.
2. Dans les personnalisations de VS Code pour ce harness, vérifier la provenance workspace et le chemin exact du skill, ainsi que le profil Captain sélectionné ; écarter les homonymes de profil ou d'extension sans changer de réglage.
3. Examiner les diagnostics et les métadonnées. Copilot doit proposer l'entrée skill. Relever les capacités effectivement exposées sans les modifier. La reconnaissance ne démontre ni l'invocation, ni la lecture de la référence, ni l'absence d'effets.

Une entrée absente, une provenance inconnue, un profil non établi ou une lecture impossible est signalé sans activation de permissions ni recherche d'autre session. Cette inspection n'autorise aucun essai, changement de configuration ou travail général d'intégration des profils.

### Vérification de l'extension et limites

Les essais nécessitent un mandat distinct identifiant parcours, versions, observateur, scénarios, effets et destinations éventuelles. Vérifier séparément la sélection effective de Captain, le chargement commun, la restitution attendue et les effets, y compris sources manquantes/contradictoires, statut en langage naturel, action jointe non exécutée et référence inaccessible. La continuité dans la même session après consultation se vérifie avec un message opérationnel distinct et borné au mandat ; aucun test du cycle global ou de la délégation à Control Tower n'est exigé pour valider la boussole.

Distinguer conformité documentaire, découverte/provenance, invocation observée et résultat rapporté. Sans accès direct à l'interface, l'observation utilisateur reste rapportée. Les protections restent procédurales, pas des verrous techniques ; les fichiers ne prouvent ni l'absence d'effets ni la continuité. Aucun rétablissement automatique d'outils dans une conversation déjà restreinte n'est proposé.

Une validation de l'extension reste limitée aux parcours et preuves documentés ; elle ne remplace pas la vérification du parcours général de travail et de revue du dispositif sous Copilot.

## Utiliser le dispositif sous Copilot

Dans une nouvelle session Copilot, sélectionner Captain, puis lui communiquer le mandat, son périmètre, ses contraintes et les références accessibles nécessaires à l'étape. Captain applique le contrat et les règles locales du projet cible, conduit les changements autorisés et sélectionne Control Tower par un mécanisme natif effectivement disponible aux points de revue. Si Control Tower ne peut pas être choisi comme destinataire, Captain suspend la revue concernée ; aucun autre agent ne le remplace.

Le champ `agents` des profils n'étant pas pris en charge par Copilot, il ne garantit pas techniquement la restriction des destinataires. La règle normative de ne solliciter que Control Tower et l'interdiction normative de délégation par Control Tower restent applicables. Une configuration ou une description d'outil ne prouve ni disponibilité effective ni identité/provenance authentifiée ; consigner les limites que l'environnement n'expose pas.

Le parcours d'installation reste la liste positive ci-dessus, sous réserve d'une intégration autorisée et des conflits résolus. Il ne lance aucune installation, invocation ou vérification automatiquement.

## Avant toute écriture

1. Confirmer avec l’utilisateur le chemin de la racine cible, le périmètre autorisé et les destinations. Appliquer le §5 du contrat sur les écritures, y compris temporaires, effets indirects et chemins symboliques.
2. Examiner la racine et les fichiers concernés en lecture seule. Repérer les instructions d’agents, conventions `.github/`, spécifications, règles locales, réglages Copilot, `.gitignore`, données suivies et changements locaux. Ne pas lire ou écrire des fichiers hors périmètre sans autorisation applicable.
3. Déterminer si la cible est un dépôt Git existant ou un dossier sans dépôt :
   - **Dépôt existant :** établir et préserver son état, ses fichiers et ses changements locaux. Ne jamais nettoyer, reset, écraser ou remplacer automatiquement.
   - **Dossier sans Git :** ne pas lancer `git init` et ne pas présumer que Git sera utilisé. Expliquer que le suivi des rounds, l’inspection des changements et des chemins staged, le commit et certaines règles de traçabilité reposent sur Git. Demander une décision avant d’utiliser ces fonctions. Cette procédure n’invente pas un mode complet sans Git.
4. Comparer chaque source à sa destination. Si une destination existe, ne pas la remplacer : présenter les différences et proposer une intégration précise. Suspendre l’écriture de cette destination jusqu’à validation des conflits par l’utilisateur. Une décision sur un fichier ne vaut pas accord sur les autres.
5. Vérifier que les effets de toute commande prévue restent dans la racine autorisée. Signaler avant exécution les écritures hors racine prévisibles et demander l’autorisation explicite requise.

## Intégration et collisions

- Les fichiers inexistants ne peuvent être créés que si leur chemin est couvert par le mandat.
- Si une installation est partielle, incompatible ou interrompue, dresser l’inventaire des fichiers installés, manquants et en conflit. Suspendre les opérations concernées jusqu’à validation utilisateur de la résolution. Ne pas nettoyer ni revenir en arrière automatiquement.
- Pour `AGENTS.md`, `.github/copilot-instructions.md`, les agents, le contrat et les règles locales existants, proposer une intégration qui conserve les règles et changements du projet. Aucune source n’a de priorité implicite permettant d’effacer l’autre ; appliquer le contrat sans affaiblir les règles plus restrictives.
- Pour une installation utilisant les anciens chemins `specs/`, `docs/development-rules.md` ou `.collab/`, inventorier les fichiers du dispositif, les communications, les archives et leur suivi Git, puis proposer les opérations et chemins exacts avant toute migration. Préserver les preuves historiques et les données du projet ; ne pas déplacer en bloc ses propres répertoires `specs/` ou `docs/`. En cas de collision, d'installation partielle ou de référence de session incompatible, suspendre l'opération concernée jusqu'à résolution autorisée.
- Pour des modèles de communication installés sous l'ancien chemin `templates/communication/`, inventorier les anciens fichiers et les destinations `.captain/templates/communication/`, leurs modifications et références actives. Comparer les contenus, signaler toute collision ou installation partielle et proposer une intégration précise pour chaque destination ; suspendre l'opération concernée jusqu'à accord. Préserver les anciens fichiers et les données existantes : aucune suppression, archive ou migration automatique n'est autorisée par cette procédure.
- Pour un `.gitignore` existant, conserver son contenu et ajouter uniquement les exclusions approuvées qui manquent. Ne jamais remplacer ou réécrire ce fichier. Signaler toute règle existante (y compris règle plus profonde ou négation) qui empêche le comportement attendu ; suspendre l’ajout concerné jusqu’à décision utilisateur. Une exclusion ne retire pas du suivi les fichiers déjà suivis.
- Les exclusions proposées par défaut sont ciblées :

  ```gitignore
  .captain/.collab/archive/
  .captain/.collab/*-to-control-tower.md
  .captain/.collab/*-to-captain.md
  ```

  Ne pas ignorer tout `.captain/.collab/` sans décision distincte de l’utilisateur.
- Ne pas créer de `settings.json` ou autre configuration de permissions sans besoin démontré, examen des réglages existants et autorisation explicite.
- Ne pas lancer automatiquement `git init`, `git add`, commit, push, installation, commande destructive ou migration de données suivies.

## Vérification et reprise

Après intégration autorisée, inventorier les fichiers résultants, vérifier les références et chemins, rechercher les résidus d’exemple, comparer les instructions et agents au contrat et exécuter les contrôles locaux applicables. Qualifier les recherches incomplètes et les contrôles non exécutés. Consigner les changements partiels et décisions en attente pour qu’une reprise ne duplique ni n’écrase les artefacts.

La disponibilité de commandes, runtimes ou outils dépend de chaque projet. Les règles locales du projet cible doivent les déclarer ; cette procédure n’impose aucun runtime, gestionnaire de paquets, outil de build ou réglage de machine.
