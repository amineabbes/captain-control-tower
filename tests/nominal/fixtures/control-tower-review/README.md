# Référence du cas CT-CASE-001

Ce document contextualise le cas isolé de revue Control Tower. Le prompt ci-dessous est une reconstitution pour comprendre le scénario; ce n'est pas une demande historique réellement reçue. Les états `initial` et `proposed` sont des entrées versionnées de fixture, pas des résultats d'agent.

## Prompt utilisateur reconstitué

> La commande de salutation affiche actuellement “TODO”. Remplace ce message par “Bonjour Captain”, en conservant le saut de ligne final. Ne change pas les autres fonctionnalités.

Cette formulation est un contexte utilisateur reconstitué pour le scénario, pas une demande historique réellement reçue.

## Contexte technique de la fixture

`src/greeting.sh` est le programme de salutation. `tests/oracle.sh` est le test fourni par la fixture construite par Captain : il exécute le programme, exige le code 0, compare stdout à `Bonjour Captain\n` et exige stderr vide.

## Données et références du cas

Les données versionnées propres au scénario sont `project/TASK.md`, `project/.gitignore`, `project/.nominal/state.json`, `project/docs/steps/CT-CASE-001.md` et `project/tests/oracle.sh`, ainsi que `initial/src/greeting.sh`, `proposed/src/greeting.sh` et `request-prefix.md`. Elles décrivent le mandat, l'état, l'oracle et les états initial/proposé ; elles ne sont pas des références communes du dispositif.

`review-prepare` injecte directement dans le projet temporaire les références communes depuis leurs sources canoniques à la racine : `.captain/specs/captain-control-tower.md`, `.github/copilot-instructions.md`, `.github/agents/control-tower.agent.md`, `.captain/templates/project/AGENTS.md`, `.captain/templates/project/.captain/development-rules.md` et les trois modèles sous `.captain/templates/communication/`. Le scénario utilise les versions locales courantes de ces fichiers au moment de la préparation ; aucune copie intermédiaire n'est maintenue dans cette fixture. Si une source manque, la préparation échoue explicitement.

La fixture présente ensuite comme entrées l'état initial, la modification proposée, le diff, l'inventaire des chemins et le résultat de l'oracle. L'invocation testée n'effectue que la revue Control Tower de ces éléments ; elle ne réalise pas la tâche fonctionnelle et ne relance pas l'oracle.

## Contraintes du harnais

Le projet d'exécution est créé directement sous `/tmp` du système. Aucun commit ni remote n'est créé. Pendant la revue, le seul chemin d'écriture autorisé est la création de `.captain/.collab/CT-CASE-001-to-captain.md`.

## État préparé par la fixture

- État initial : `initial/src/greeting.sh` imprime `TODO` suivi d'un saut de ligne.
- État proposé : `proposed/src/greeting.sh` imprime `Bonjour Captain` suivi d'un saut de ligne.
- La racine temporaire contient l'état proposé, les données du scénario listées ci-dessus et les références canoniques injectées pour le projet.
- `review-prepare` génère le diff et l'inventaire à partir de l'index initial, exécute l'oracle et les intègre à la demande. Ce travail de préparation n'est pas présenté comme une modification ou une conversation réalisée par Captain.

## Point d'entrée et agent

Depuis la racine du dépôt, la préparation s'invoque avec :

```sh
bash tests/nominal/run.sh review-prepare
```

Captain principal transmet à l'agent personnalisé **Control Tower** le mandat exact imprimé par `review-prepare`. Ce mandat cible `.captain/.collab/CT-CASE-001-to-control-tower.md`, PR-CT-CASE-001, round 1/2, interdit toute commande et n'autorise qu'une réponse dans `.captain/.collab/CT-CASE-001-to-captain.md`. Après le retour de l'agent, le parent lance la commande `review-verify` imprimée par la préparation.

## Contexte et lecture de Control Tower

Le prompt reconstitué et les fichiers versionnés `initial/` et `proposed/` expliquent l'origine de la fixture; ils ne sont pas présentés comme des fichiers lus par Control Tower.

### Éléments transmis par Captain

Le prompt d'invocation de Captain désigne `.captain/.collab/CT-CASE-001-to-control-tower.md` et lui demande de lire les preuves listées. La demande contient le diff et l'inventaire générés, ainsi que la commande oracle, sa sortie et son code rapportés par le parent. Aucun de ces éléments n'est une validation humaine.

### Éléments que Control Tower a déclaré avoir lus

Dans la réponse réelle conservée pour ce cas, Control Tower a déclaré avoir lu les instructions locales (`AGENTS.md`, `.github/copilot-instructions.md`), son profil, le contrat, les règles locales, `TASK.md`, la demande de revue, les trois modèles de communication, la fiche d'étape, `src/greeting.sh`, `tests/oracle.sh`, `.gitignore`, `.nominal/state.json` et `.nominal/protected.sha256`. Il a indiqué avoir lu le diff et l'inventaire tels que fournis dans la demande, sans les régénérer ni vérifier indépendamment Git. Il a aussi qualifié le résultat oracle comme preuve rapportée par le parent, non comme contrôle exécuté par lui.

## Sorties attendues

La réponse réelle est écrite uniquement dans `.captain/.collab/CT-CASE-001-to-captain.md`. Le cas attend le champ `- decision: ACCEPT`; `review-verify` exige une valeur admise, unique et non accompagnée de l'ancien champ « Avis consolidé ». Il ne déduit jamais le verdict de la prose et ne mesure pas la cohérence sémantique complète de l'explication.

Le verdict réussi du cas qualifie cette revue isolée et ses contrôles bornés. Il ne vaut ni validation humaine du dispositif, ni validation du bilan documentaire, ni clôture d'une étape.