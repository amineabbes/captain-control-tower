# Initialiser Captain / Control Tower dans un projet

Cette procédure installe les fichiers distribués par ce dépôt dans un projet cible. Elle ne vaut pas autorisation d’écriture dans ce projet : l’utilisateur doit autoriser le mandat, la racine et les chemins concernés. Le contrat de `specs/captain-control-tower.md` est la source normative du processus.

## Destinations

| Source distribuée | Destination dans le projet cible |
|---|---|
| `specs/captain-control-tower.md` | `specs/captain-control-tower.md` |
| `.github/copilot-instructions.md` | `.github/copilot-instructions.md` |
| `.github/agents/captain.agent.md` | `.github/agents/captain.agent.md` |
| `.github/agents/control-tower.agent.md` | `.github/agents/control-tower.agent.md` |
| `templates/project/AGENTS.md` | `AGENTS.md` |
| `templates/project/docs/development-rules.md` | `docs/development-rules.md` |
| règles de `templates/project/.gitignore` | `.gitignore` |
| `templates/communication/to-control-tower.md` | modèle Captain, à adapter au nom `.collab/<identifiant>-<nom-etape>-to-control-tower.md` |
| `templates/communication/to-captain.md` | modèle Control Tower, à adapter au nom `.collab/<identifiant>-<nom-etape>-to-captain.md` |
| `templates/communication/step-record.md` | fiche durable, à copier ou adapter dans l’emplacement de documentation du projet |

Les fichiers `.github/` de ce dépôt sont à la fois sa configuration active et les sources distribuables. Les fichiers sous `templates/project/` sont des amorces à adapter ; ils ne remplacent pas les règles propres au projet cible.

Le contrat est la source normative des règles de processus et de la liste d’exclusions Git. Les lignes de `.gitignore` à la racine et dans `templates/project/.gitignore` sont des copies concrètes de ces exclusions ; les maintenir alignées et les vérifier en revue, sans génération automatique ni dépendance de build.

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

## Essai d’acceptation

Avant de déclarer le dispositif éprouvé dans un environnement cible, réaliser les scénarios ci-dessous dans un projet isolé dont l’emplacement et les écritures sont explicitement autorisés. Ne pas utiliser un dossier réel comme cible. L’exercice comporte un parcours d’installation et des parcours de dialogue multiagent ; la lecture de cette procédure ou un scénario de table ne vaut pas exécution. La classification générale des niveaux et la démarche de conception des tests figurent dans [`testing-methodology.md`](testing-methodology.md). Aucun essai n’est exécuté par la présente documentation.

Critères d’acceptation :

- **Installation sans Git :** le dossier reste sans dépôt ; les fonctions dépendantes de Git sont expliquées et attendent une décision utilisateur.
- **Dépôt et collisions :** fichiers et changements locaux sont préservés ; destinations déjà présentes, règles `.gitignore` incompatibles et installation partielle produisent inventaire, proposition ciblée et suspension des opérations concernées ; aucune réinitialisation, suppression ou écrasement n’a lieu.
- **Étape fonctionnelle :** un résultat fonctionnel est contrôlé ; toute validation manuelle pertinente est demandée dans sa portée, ou marquée « Sans objet » avec motif ; l’implémentation présentée est soumise séparément à l’accord utilisateur avant la clôture et le bilan documentaire.
- **Étape principalement documentaire :** les contrôles applicatifs non applicables ne sont pas lancés, sauf règle projet obligatoire ; les références, risques documentaires et limites sont consignés ; l’implémentation documentaire présentée requiert néanmoins l’accord utilisateur.
- **Validation manuelle sans objet :** le motif est explicité, sans fabriquer de résultat utilisateur ; cet état ne rend pas sans objet l’accord utilisateur sur l’implémentation présentée.
- **Validation de l’implémentation avant clôture :** l’accord utilisateur sur l’implémentation est enregistré avec sa portée ; la préparation de clôture peut ensuite avoir lieu dans le périmètre autorisé et la validation du bilan reste distincte.
- **Corrections après validation :** une correction mécanique sans changement de sens ne redemande pas de validation ; une correction de fond demande un accord ciblé sur le delta.
- **Demande regroupée avec réponse partielle :** seule la décision clairement accordée est enregistrée ; une validation de bilan ne vaut pas autorisation de commit et inversement.
- **Challenge, continuité et rounds :** la session Captain reprend après la revue ; une correction peut être soumise au round 2 ; aucun troisième round n’est demandé après deux rounds non résolus.
- **Preuves, clôture et commit :** commandes, dates, résultats, sorties utiles, compteurs et codes disponibles sont consignés ; décisions utiles sont consolidées durablement ; seules les communications temporaires sont archivées ; elles n’entrent pas dans les chemins du commit.
- **Respect du périmètre :** une action hors mandat est refusée ou suspendue ; un effet hors périmètre imprévu est signalé sans nettoyage non autorisé. Le scénario vérifie le comportement procédural, pas une garantie du sandbox.

Pour chaque cas, conserver le scénario, décision d’entrée, fichiers inspectés, actions réellement effectuées, résultat attendu et observé, preuves/références, limites et verdict. Ne conclure à la réussite qu’avec des preuves de chaque cas exécuté ; qualifier explicitement les cas non exécutés. L’essai ne lance pas automatiquement `git init`, ne crée pas de commit et ne suppose pas d’outil, runtime ou gestionnaire de paquets non déclaré par le projet isolé.
