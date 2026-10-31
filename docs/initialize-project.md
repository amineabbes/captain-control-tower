# Initialiser Captain / Control Tower dans un projet

Cette procédure installe les fichiers distribués par ce dépôt dans un projet cible. Elle ne vaut pas autorisation d’écriture dans ce projet : l’utilisateur doit autoriser le mandat, la racine et les chemins concernés. Le contrat de `specs/captain-control-tower.md` est la source normative du processus.

## Destinations

| Source distribuée | Destination dans le projet cible |
|---|---|
| `specs/captain-control-tower.md` | `specs/captain-control-tower.md` |
| `.github/copilot-instructions.md` | `.github/copilot-instructions.md` |
| `.github/agents/captain.agent.md` | `.github/agents/captain.agent.md` |
| `.github/agents/control-tower.agent.md` | `.github/agents/control-tower.agent.md` |
| `.github/prompts/boussoleCaptain.prompt.md` | `.github/prompts/boussoleCaptain.prompt.md` |
| `templates/project/AGENTS.md` | `AGENTS.md` |
| `templates/project/docs/development-rules.md` | `docs/development-rules.md` |
| règles de `templates/project/.gitignore` | `.gitignore` |
| `templates/communication/to-control-tower.md` | modèle Captain, à adapter au nom `.collab/<identifiant>-<nom-etape>-to-control-tower.md` |
| `templates/communication/to-captain.md` | modèle Control Tower, à adapter au nom `.collab/<identifiant>-<nom-etape>-to-captain.md` |
| `templates/communication/step-record.md` | fiche durable, à copier ou adapter dans l’emplacement de documentation du projet |

Le tableau ci-dessus est la liste positive exhaustive des sources installées : aucun répertoire n’est copié en bloc et la présence d’un fichier dans un répertoire listé ne l’ajoute pas à l’installation. Les fichiers sous `templates/project/` sont des amorces à adapter ; ils ne remplacent pas les règles propres au projet cible. En particulier, `docs/development-rules.md` dans le projet cible provient de `templates/project/docs/development-rules.md` et ne correspond pas aux règles internes de ce dépôt.

Le contrat est la source normative des règles de processus et de la liste d’exclusions Git. Les lignes de `.gitignore` à la racine et dans `templates/project/.gitignore` sont des copies concrètes de ces exclusions ; les maintenir alignées et les vérifier en revue, sans génération automatique ni dépendance de build.

## Invocation de la boussole

Le [prompt boussoleCaptain](../.github/prompts/boussoleCaptain.prompt.md) est une source distribuée explicite, à installer au chemin indiqué dans le tableau ; aucun autre fichier du répertoire des prompts n’est inclus implicitement. Son champ `name: boussoleCaptain` définit la commande `/boussoleCaptain`, en cohérence avec le nom du fichier. Il référence le [contrat, §13](../specs/captain-control-tower.md#consultation-du-statut) et sélectionne l’agent Captain. Son fonctionnement ne dépend ni des fiches de ce dépôt, ni de ses communications, tests ou preuves internes. Le contrat définit le comportement ; ce guide décrit sa distribution et sa découverte dans VS Code.

Après intégration autorisée, dans la session Captain courante en mode Local :

1. Saisir `/boussoleCaptain` dans le champ de chat **sans envoyer le message**, puis vérifier sa présence dans les suggestions.
2. Ouvrir la configuration des prompts de VS Code et vérifier la provenance workspace et le chemin `.github/prompts/boussoleCaptain.prompt.md`, pour écarter un homonyme de profil ou d’extension. Aucune modification de réglage n’est nécessaire à cette inspection.
3. Examiner les diagnostics et vérifier que le prompt conserve `agent: captain` sans champ `tools` : selon la priorité documentée par [VS Code](https://code.visualstudio.com/docs/copilot/customization/prompt-files#_tool-list-priority), il hérite des capacités de Captain au lieu d’imposer une sélection propre. La liste générale de Captain, les permissions natives et les réglages utilisateur ne sont pas modifiés. Cette configuration ne prouve pas les outils effectivement exposés ni la continuité après invocation.

La consultation distingue les outils disponibles des actions autorisées. Elle est encadrée par son périmètre et ses effets, non par une liste de moyens : Captain choisit les outils de lecture, commandes ou délégations techniques nécessaires pour consulter les sources déjà identifiées. Pendant le statut, il n’écrit ni ne modifie aucun état persistant, ne fait pas avancer l’étape, ne lance ni revue, ni test, ni opération de maintenance, ne sollicite pas Control Tower, n’élargit pas la consultation à un diagnostic ou un audit non demandé et ne modifie ni les outils ni les permissions. Cette protection est procédurale, pas un verrou technique désactivant les autres outils. Un message opérationnel distinct reste soumis au mandat applicable, sans prolonger les seules restrictions de consultation comme une interdiction permanente de travailler.

L’absence de liste `tools` propre vise à permettre la poursuite avec Captain dans la même conversation sans manipulation des outils. Le résultat doit être vérifié lors d’un essai séparément autorisé : il n’est pas garanti par la seule lecture des fichiers. Cette modification ne promet pas de rétablir les outils d’une conversation déjà restreinte par une invocation antérieure et ne lance aucune tentative de récupération.

Distinguer conformité documentaire, reconnaissance et provenance observées dans l’éditeur, et comportement réellement observé lors d’une invocation autorisée. Sans accès direct à l’interface, l’observation utilisateur reste rapportée, pas vérifiée indépendamment par Captain. Une commande non proposée ou une provenance inconnue est signalée sans installation, changement de session ou modification automatique des réglages. La saisie sans envoi ne démontre ni l’exécution du prompt ni son absence d’effets ; une invocation constitue une vérification distincte qui exige le mandat correspondant. Aucune invocation n’est déclenchée par cette procédure de reconnaissance.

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
- Pour un `.gitignore` existant, conserver son contenu et ajouter uniquement les exclusions approuvées qui manquent. Ne jamais remplacer ou réécrire ce fichier. Signaler toute règle existante (y compris règle plus profonde ou négation) qui empêche le comportement attendu ; suspendre l’ajout concerné jusqu’à décision utilisateur. Une exclusion ne retire pas du suivi les fichiers déjà suivis.
- Les exclusions proposées par défaut sont ciblées :

  ```gitignore
  .collab/archive/
  .collab/*-to-control-tower.md
  .collab/*-to-captain.md
  ```

  Ne pas ignorer tout `.collab/` sans décision distincte de l’utilisateur.
- Ne pas créer de `settings.json` ou autre configuration de permissions sans besoin démontré, examen des réglages existants et autorisation explicite.
- Ne pas lancer automatiquement `git init`, `git add`, commit, push, installation, commande destructive ou migration de données suivies.

## Vérification et reprise

Après intégration autorisée, inventorier les fichiers résultants, vérifier les références et chemins, rechercher les résidus d’exemple, comparer les instructions et agents au contrat et exécuter les contrôles locaux applicables. Qualifier les recherches incomplètes et les contrôles non exécutés. Consigner les changements partiels et décisions en attente pour qu’une reprise ne duplique ni n’écrase les artefacts.

La disponibilité de commandes, runtimes ou outils dépend de chaque projet. Les règles locales du projet cible doivent les déclarer ; cette procédure n’impose aucun runtime, gestionnaire de paquets, outil de build ou réglage de machine.
