# Consignes du dépôt

Ce dépôt distribue le dispositif Captain / Control Tower et reste documentaire à ce stade.

- Le processus est défini par [`.captain/specs/captain-control-tower.md`](.captain/specs/captain-control-tower.md), source normative.
- Les contrôles et conventions propres à ce dépôt sont décrits dans [`.captain/development-rules.md`](.captain/development-rules.md).
- N’impose aucun runtime, gestionnaire de paquets ou outil de build qui n’est pas nécessaire à une tâche documentaire.
- Aucun agent ne crée, modifie, déplace ou supprime un fichier de travail hors de la racine du dépôt actif, sauf autorisation explicite de l’utilisateur couvrant l’opération et la destination. Une permission technique ou une mention dans ce fichier ne constitue pas cette autorisation.
- Cette règle s’applique aussi aux temporaires et aux effets de commandes, outils, scripts ou sous-processus déclenchés par l’agent, ainsi qu’aux chemins résolus via liens symboliques. Avant une action dont des effets hors dépôt sont prévisibles, les signaler et attendre l’autorisation requise. En cas d’incertitude sur la racine ou la destination, s’arrêter.
- Les données internes de VS Code/Copilot créées indépendamment d’une action de l’agent ne sont pas des écritures de travail de l’agent ; cette distinction ne dispense pas les commandes lancées par l’agent de respecter le contrat (§5).
- Ces règles sont procédurales et ne garantissent pas que le sandbox impose techniquement les restrictions.
