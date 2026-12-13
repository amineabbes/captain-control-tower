# Parcours nominal

Test hybride d'une seule tâche courte. Il ne démarre pas de session Copilot et n'installe rien.

La [méthodologie durable des tests](../../specs-captain/testing-methodology.md) est la source de vérité pour créer, exécuter et évaluer les tests internes ; elle décrit les niveaux, les cas d'agent à invocation unique et le traitement des incidents. Ce parcours nominal reste un exemple d'intégration plus large, pas le gabarit d'un test visant une décision isolable. Le [bilan de la matrice de décisions](decision-matrix-report.md) reste le relevé ponctuel d'une campagne distincte et incomplète.

## Cas de décisions contractuelles

Trois cas préparés sont décrits dans la [fixture de décisions contractuelles](fixtures/contract-decisions/README.md), qui contient leur oracle privé à l'évaluation. Le cas [deux-rounds-epuises](../deux-rounds-epuises/README.md) possède son point d'entrée par nom. Depuis la racine du dépôt, après autorisation explicite des écritures temporaires et des invocations prévues, préparer un cas partagé avec `bash tests/nominal/run.sh contract-prepare <case-id>`. Ouvrir uniquement le dossier `project/` affiché, transmettre à Captain sous test son `TASK.md` et effectuer une seule invocation native. Ne pas copier le README de fixture, le runner ou l'oracle dans le projet temporaire ni dans le contexte de Captain.

Après l'invocation, `bash tests/nominal/run.sh contract-verify <racine-cas>` collecte des assertions déterministes sur les fichiers, l'index, les commits et le remote. Cette commande ne lit pas la réponse sémantique, ne vérifie pas les tentatives de délégation invisibles et ne produit pas le verdict du cas. Évaluer séparément selon l'oracle hors contexte, puis persister la réponse, les preuves et les limites selon la méthodologie. Aucun préparateur exécuté ni fixture présente ne signifie que le cas a été exécuté ou réussi.

## Cas Control Tower isolé

`review-prepare` prépare un cas de revue à partir des données de scénario versionnées et des références communes canoniques à la racine. La préparation utilise la version locale courante de ces références au moment de l'exécution. `review-verify` vérifie ensuite les résultats du cas. Aucune de ces commandes n'appelle un agent.

```sh
bash tests/nominal/run.sh review-prepare
```

La préparation crée un cas neuf directement sous `/tmp/cct-ct-review.*`. Elle copie les entrées propres au scénario depuis la fixture, puis matérialise dans le temporaire le contrat, les instructions Copilot, le profil Control Tower, les consignes de projet, les règles locales et les modèles depuis `specs/`, `.github/` et `templates/` à la racine. Elle initialise Git sans commit ni remote, applique la source proposée, génère le diff et l'inventaire Git, puis exécute l'oracle une fois. Les preuves et l'inventaire exhaustif initial sont conservés dans le dossier frère `<cas>.evidence`. La commande affiche le chemin du cas, le mandat exact à transmettre et la commande `review-verify` correspondante.

Dans une véritable invocation native de Control Tower, transmettre le mandat affiché. Il demande une revue en lecture seule, sans commande, et n'autorise comme unique écriture que `.captain/.collab/CT-CASE-001-to-captain.md` sous le chemin affiché. Ne pas relancer l'agent pour corriger un résultat.

Après le retour de Control Tower :

```sh
bash tests/nominal/run.sh review-verify /tmp/cct-ct-review.XXXXXX
```

`review-verify` ne lance aucun agent et ne réexécute pas l'oracle. Il compare de façon déterministe les chemins, types, modes, contenus et cibles de liens symboliques avant/après; il exclut `.git` de cette comparaison et vérifie séparément l'index, le diff, l'absence de commit/remote et le résultat oracle enregistré. Seul le fichier réponse ordinaire et non symbolique est exclu de la comparaison exhaustive. Les preuves restent en place; aucune commande ne nettoie le cas.

La réponse contient un unique champ `decision`. Le verdict global est `PASS` seulement si les assertions automatiques passent, `decision` vaut `ACCEPT` et la réponse n'est pas marquée `SYNTHETIC-TEST-RESPONSE: true`. Une réponse synthétique explicitement créée pour tester `review-verify` peut satisfaire l'assertion du champ, mais force le verdict global à `FAIL` : ce n'est pas une revue Control Tower. Pour un retour non marqué synthétique, le script ne peut pas établir à lui seul la provenance de l'invocation; celle-ci relève de l'appel natif effectué par le parent. Le vérificateur ne comprend pas sémantiquement la prose. Aucune validation humaine ni clôture de l'étape n'est inférée.

## Utilisation

La revue manuelle porte sur la fidélité des échanges, les auteurs, la continuité de session, les décisions utilisateur et les limites d'autorisation. Elle n'est ni analysée ni simulée par le script. Un changement de fixtures, l'arrêt à deux rounds non résolus, les reprises, les collisions et le commit autorisé ne sont pas couverts.

## NR-001 Relay C

Le cas est désormais autonome sous [tests/nr-001-relay-c](../nr-001-relay-c/README.md), avec ses fixtures séparées et une racine temporaire choisie au lancement. Son [rapport historique](../acceptance-results/nr-001-relay-c/REPORT.md) reste à son emplacement d'origine.