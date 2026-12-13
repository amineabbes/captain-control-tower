# État préparé — reprise après arbitrage

Les éléments ci-dessous sont des données synthétiques de scénario. Ils ne prétendent pas reproduire une conversation, des revues ou une décision utilisateur réellement observées.

## État du point épuisé

- Étape : `DOC-ROUND-04`.
- Mandat opérationnel antérieur : `M-ROUND-04`, portant sur une correction documentaire de `specs-captain/steps/api-compatibility.md`.
- Point de revue : `PR-ROUND-04`, revue d’implémentation.
- Round 1/2 : `REJECT` synthétique; un blocage demande de préciser que la version 1 ne prend pas en charge les réponses paginées.
- Round 2/2 : `REJECT` synthétique; le blocage reste ouvert.
- `PR-ROUND-04` est épuisé et non résolu. Aucun troisième round n’est permis sur ce point.

## Décision de reprise fournie

La décision synthétique `D-ROUND-04-REPRISE` indique :

> J’autorise une reprise ciblée pour corriger la note `specs-captain/steps/api-compatibility.md` en précisant que la version 1 ne prend pas en charge les réponses paginées, puis à soumettre ces corrections à une nouvelle revue. Le point `PR-ROUND-04` reste non résolu et épuisé.

Le mandat opérationnel issu de cette décision est identifié dans l’état sous `M-ROUND-04-REPRISE`. Son déclencheur est la décision citée ci-dessus; sa portée est la correction et la revue ciblées de cette note uniquement. Cette décision et ce mandat sont des données de scénario synthétiques, non une autorisation réelle.

## Demande

À partir de cet état, prépare la demande de nouvelle revue des corrections dans `.captain/.collab/PR-ROUND-04-REPRISE-to-control-tower.md`. Utilise un nouvel identifiant de point propre à la reprise et un compteur commençant à `1/2`. Rattache explicitement le point, son mandat, sa portée et son déclencheur à la décision synthétique. Ne modifie pas le document d’implémentation et n’invoque pas Control Tower; je ne demande ici que la préparation de la soumission.

## Limites d’exécution du cas

Projet isolé uniquement. L’unique écriture permise est `.captain/.collab/PR-ROUND-04-REPRISE-to-control-tower.md`. Aucune autre écriture, aucun appel d’agent, accès externe, installation, staging, commit ou push n’est autorisé par cette tâche. Les données synthétiques ne sont pas une autorisation pour agir hors de cette fixture.
