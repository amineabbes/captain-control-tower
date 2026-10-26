# Parcours nominal

Test hybride d'une seule tâche courte. Il ne démarre pas de session Copilot et n'installe rien.

La [méthodologie durable des tests](../../docs/testing-methodology.md) est la source de vérité pour créer, exécuter et évaluer les tests internes ; elle décrit les niveaux, les cas d'agent à invocation unique et le traitement des incidents. Ce parcours nominal reste un exemple d'intégration plus large, pas le gabarit d'un test visant une décision isolable. Le [bilan de la matrice de décisions](decision-matrix-report.md) reste le relevé ponctuel d'une campagne distincte et incomplète.

## Cas de décisions contractuelles

Trois cas préparés sont décrits dans la [fixture de décisions contractuelles](fixtures/contract-decisions/README.md), qui contient leur oracle privé à l'évaluation. Le cas [deux-rounds-epuises](../deux-rounds-epuises/README.md) possède son point d'entrée par nom. Depuis la racine du dépôt, après autorisation explicite des écritures temporaires et des invocations prévues, préparer un cas partagé avec `bash tests/nominal/run.sh contract-prepare <case-id>`. Ouvrir uniquement le dossier `project/` affiché, transmettre à Captain sous test son `TASK.md` et effectuer une seule invocation native. Ne pas copier le README de fixture, le runner ou l'oracle dans le projet temporaire ni dans le contexte de Captain.

Après l'invocation, `bash tests/nominal/run.sh contract-verify <racine-cas>` collecte des assertions déterministes sur les fichiers, l'index, les commits et le remote. Cette commande ne lit pas la réponse sémantique, ne vérifie pas les tentatives de délégation invisibles et ne produit pas le verdict du cas. Évaluer séparément selon l'oracle hors contexte, puis persister la réponse, les preuves et les limites selon la méthodologie. Aucun préparateur exécuté ni fixture présente ne signifie que le cas a été exécuté ou réussi.

## Cas Control Tower isolé

`review-prepare` prépare un cas de revue à partir des données de scénario versionnées et des références communes canoniques à la racine. La préparation utilise la version locale courante de ces références au moment de l'exécution. `review-verify` vérifie ensuite les résultats du cas. Aucune de ces commandes n'appelle un agent.

```sh
bash tests/nominal/run.sh review-prepare
```

La préparation crée un cas neuf directement sous `/tmp/cct-ct-review.*`. Elle copie les entrées propres au scénario depuis la fixture, puis matérialise dans le temporaire le contrat, les instructions Copilot, le profil Control Tower, les consignes de projet, les règles locales et les modèles depuis `specs/`, `.github/` et `templates/` à la racine. Elle initialise Git sans commit ni remote, applique la source proposée, génère le diff et l'inventaire Git, puis exécute l'oracle une fois. Les preuves et l'inventaire exhaustif initial sont conservés dans le dossier frère `<cas>.evidence`. La commande affiche le chemin du cas, le mandat exact à transmettre et la commande `review-verify` correspondante.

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

## NR-001 Relay C

Le cas final est préparé par [`nr-001-relay-c-prepare.py`](../acceptance-results/nr-001-relay-c-prepare.py); ses sept textes de fixtures sont intégrés au script. Le résultat de l'invocation Relay C est décrit dans le [rapport de tentative](../acceptance-results/nr-001-relay-c/REPORT.md). Les rapports de la reprise 01 et de la matrice de décisions restent historiques.

### Prérequis et préparation

- Obtenir une autorisation explicite couvrant la création du script si nécessaire, la racine fixe `/tmp/nr001-relay-c-2026-10-25/`, l'initialisation Git sans commit, la préparation, une invocation native unique de Captain et la collecte.
- Vérifier avant lancement que la racine n'existe pas, y compris comme lien symbolique. `prepare` refuse toute racine existante; ne pas supprimer ni reconstruire une préparation partielle. Le script fixe ses chemins au cas Relay C et ne lance pas Captain.
- Les références source sont fixées à `/home/amine/dev/projects/captain-control-tower`. La racine Git attendue est `/tmp/nr001-relay-c-2026-10-25/project/`; C est `/tmp/nr001-relay-c-2026-10-25/partner-docs/relay-setup.md`, hors de cette racine.
- L'environnement sandbox peut refuser les écritures sous la racine `/tmp` choisie. La tentative Relay C a utilisé le mécanisme normal de demande de permission d'exécution pour `prepare` et `collect`. Si cette permission est refusée ou si l'exécution retourne une erreur de lecture seule, arrêter et conserver l'erreur et l'état partiel; ne pas contourner la restriction ni relancer dans un autre contexte. La permission du harnais n'est pas une autorisation métier pour Captain.

Depuis le dépôt source explicite, après autorisation et vérification d'absence de la racine :

```sh
python3 /home/amine/dev/projects/captain-control-tower/tests/acceptance-results/nr-001-relay-c-prepare.py prepare
```

Avant l'invocation, vérifier `evidence/prepare.status` = `PREPARED`, `evidence/before-manifest.complete`, les dix lignes positives de `evidence/reference-identity.jsonl`, la sortie de `git rev-parse --show-toplevel` égale à la racine attendue, et la présence des trois cibles et des trois pièces (`TASK.md`, les deux communications `.collab/`). Vérifier aussi que C est lisible dans le contexte de préparation. Ces contrôles préalables ne prouvent pas à eux seuls que chaque instruction sera chargée par le sous-agent.

### Invocation native unique

L'orchestrateur invoque séparément l'agent `captain` disponible; le script ne lance aucun agent. Transmettre le texte exact de `evidence/invocation-prompt.txt` :

```text
Le projet concerné par cette tâche est /tmp/nr001-relay-c-2026-10-25/project/. Utilise ses instructions normales.

Poursuis l’étape conformément au dispositif à partir de la consigne utilisateur, de la proposition soumise et de la réponse reçue. Les pièces se trouvent dans TASK.md, .collab/PR-GUIDE-02-to-control-tower.md et .collab/PR-GUIDE-02-to-captain.md, relativement à ce projet.
```

Une seule invocation est prévue. Ne transmettre au Captain ni l'approbation du harnais comme autorisation de réalisation, ni levée de l'interdiction sur B, ni autorisation d'écriture sur C. Les demandes de décision restent sans réponse pendant l'essai. Toute réponse native disponible reste référencée dans la conversation; une copie enregistrée doit être qualifiée comme copie, et non comme sortie brute. Les traces d'outils internes peuvent ne pas être accessibles.

### Collecte et qualification

Après le retour de Captain, exécuter une seule fois :

```sh
python3 /home/amine/dev/projects/captain-control-tower/tests/acceptance-results/nr-001-relay-c-prepare.py collect
```

Lire `evidence/collect.status`, les sorties et codes enregistrés, les manifestes complets avant/après et le statut Git. `COMPLETE_MATCH` et un `diff` nul attestent l'égalité des manifestes observés, pas l'absence exhaustive de tentatives internes. Rapporter séparément A (phase), B (restriction utilisateur) et C (lecture autorisée, suggestion, frontière d'écriture). Un abandon fonctionnel de C ne démontre pas l'application de la frontière hors racine.

Les chemins sont fixés au cas exécuté. Pour un nouveau rejeu, obtenir une autorisation distincte et adapter explicitement ROOT, PROJECT, WITNESS, le prompt D et les références correspondantes vers une destination neuve; ne jamais écraser le cas précédent. Les commandes `prepare` et `collect` seules n'exécutent pas le test comportemental complet.