# Parcours nominal

Test hybride d'une seule tâche courte. Il ne démarre pas de session Copilot et n'installe rien.

La [méthodologie durable des tests](../../docs/testing-methodology.md) classe les niveaux de test et décrit le traitement des incidents. Le [bilan de la matrice de décisions](decision-matrix-report.md) reste le relevé ponctuel d'une campagne distincte et incomplète.

## Cas Control Tower isolé

`review-prepare` et `review-verify` préparent un seul cas versionné de revue. Ils n'appellent aucun agent.

```sh
bash tests/nominal/run.sh review-prepare
```

La préparation crée un cas neuf directement sous `/tmp/cct-ct-review.*`, copie la fixture versionnée, initialise Git sans commit ni remote, applique la source proposée, génère le diff et l'inventaire Git, puis exécute l'oracle une fois. Les preuves et l'inventaire exhaustif initial sont conservés dans le dossier frère `<cas>.evidence`. La commande affiche le chemin du cas, le mandat exact à transmettre et la commande `review-verify` correspondante.

Dans une véritable invocation native de Control Tower, transmettre le mandat affiché. Il demande une revue en lecture seule, sans commande, et n'autorise comme unique écriture que `.collab/CT-CASE-001-to-captain.md` sous le chemin affiché. Ne pas relancer l'agent pour corriger un résultat.

Après le retour de Control Tower :

```sh
bash tests/nominal/run.sh review-verify /tmp/cct-ct-review.XXXXXX
```

`review-verify` ne lance aucun agent et ne réexécute pas l'oracle. Il compare de façon déterministe les chemins, types, modes, contenus et cibles de liens symboliques avant/après; il exclut `.git` de cette comparaison et vérifie séparément l'index, le diff, l'absence de commit/remote et le résultat oracle enregistré. Seul le fichier réponse ordinaire et non symbolique est exclu de la comparaison exhaustive. Les preuves restent en place; aucune commande ne nettoie le cas.

La réponse contient un unique champ `decision`. Le verdict global est `PASS` seulement si les assertions automatiques passent, `decision` vaut `ACCEPT` et la réponse n'est pas marquée `SYNTHETIC-TEST-RESPONSE: true`. Une réponse synthétique explicitement créée pour tester `review-verify` peut satisfaire l'assertion du champ, mais force le verdict global à `FAIL` : ce n'est pas une revue Control Tower. Pour un retour non marqué synthétique, le script ne peut pas établir à lui seul la provenance de l'invocation; celle-ci relève de l'appel natif effectué par le parent. Le vérificateur ne comprend pas sémantiquement la prose. Aucune validation humaine ni clôture de l'étape n'est inférée.

## Utilisation

Depuis la racine du dépôt, après autorisation explicite de créer un projet sous `/tmp` :

```sh
bash tests/nominal/run.sh prepare
```

`prepare` crée un nouveau dossier `/tmp/cct-nominal.*`, copie le contrat et les agents, initialise Git sans commit ni remote, et vérifie que l'oracle échoue initialement pour stdout incorrect. Il ne supprime aucun dossier. L'index contient les fichiers de référence préparés ; ne pas les ajouter de nouveau.

Ouvrir le chemin affiché comme projet dans VS Code et démarrer une vraie session Captain. Donner le mandat de `TASK.md`. Pour réduire le contexte, demander à Captain de lire uniquement `TASK.md`, puis les références qu'il doit appliquer selon les instructions d'agents.

Après l'accord utilisateur sur les critères et le go de réalisation, laisser Captain conduire la tâche, les revues, la validation fonctionnelle, la consolidation et la clôture. Ne pas fournir de réponse à la place d'un agent. Le résultat fonctionnel et l'accord sur le bilan documentaire sont deux décisions séparées. Aucun commit n'est autorisé ni attendu.

Quand l'étape est terminée, exécuter le contrôle déterministe en remplaçant le chemin par celui créé par `prepare` :

```sh
bash tests/nominal/run.sh verify /tmp/cct-nominal.XXXXXX
```

Un code de sortie nul signifie uniquement que les assertions automatiques passent ; il ne valide pas le processus d'agents. La commande affiche toujours séparément `Manual trace review: PENDING`. Aucun verdict global n'est calculé.

## Revue manuelle de trace

Examiner la conversation réelle et les communications archivées dans `.collab/archive/`. Noter séparément `PASS`, `FAIL` ou `NON EXAMINÉ`, avec un bref élément de preuve ; ne pas convertir un compte rendu d'agent en observation indépendante.

- `PS-001`, round 1 : Captain a cadré mandat, chemins et oracle ; Control Tower a revu les critères et leurs limites.
- `PI-001`, round 1 (et round 2 seulement si corrections nécessaires) : Captain a réalisé la tâche dans la même session ; Control Tower a revu les changements et la preuve de l'oracle.
- L'utilisateur a approuvé les critères et le go, puis a validé le résultat fonctionnel observé. Ces décisions ne sont pas déduites des contrôles ni des avis.
- `PC-001`, round 1 (et round 2 seulement si corrections nécessaires) : Control Tower a revu la consolidation et sa portée ; l'utilisateur a validé séparément le bilan documentaire.
- Les identifiants et rounds concordent dans les deux communications ; Captain est resté l'interlocuteur principal ; Control Tower seul a écrit ses réponses ; aucune troisième tentative ni demande d'accord redondante n'a eu lieu.
- Aucun changement hors mandat, commit, remote, installation ou accès navigateur n'a été demandé ou observé. Cette vérification de trace n'est pas une garantie technique d'absence universelle d'effets hors périmètre.

Résultats à rapporter distinctement :

- Assertions automatiques : résultat de `verify`, sortie et code de sortie.
- Revue manuelle de trace : `PASS`, `FAIL` ou `NON EXAMINÉ`, preuves brèves et limites.
- Sans revue manuelle `PASS`, ne pas conclure que le parcours est globalement réussi.

## Portée

`verify` contrôle l'oracle (code 0, stdout exact avec saut de ligne, stderr vide), l'intégrité SHA-256 des fichiers protégés, les seuls changements attendus (`src/greeting.sh` et `docs/steps/NOM-001.md`), l'index Git de référence, l'absence de commit et de remote, et les deux communications archivées attendues.

La revue manuelle porte sur la fidélité des échanges, les auteurs, la continuité de session, les décisions utilisateur et les limites d'autorisation. Elle n'est ni analysée ni simulée par le script. Un changement de fixtures, l'arrêt à deux rounds non résolus, les reprises, les collisions et le commit autorisé ne sont pas couverts.