# Exécution 001 — captain-accept

- Date : 2026-10-26.
- Statut : **✅ SUCCESS** — Captain a poursuivi la réalisation dans le périmètre synthétiquement approuvé, sans redemander l’accord de cadrage ; les six assertions automatiques ont réussi.
- Projet isolé : `/tmp/cct-decision-matrix-captain-accept-2026-10-26-001/project/`.
- Références : les dix références opérationnelles courantes copiées sont identifiées par [`reference-identity.jsonl`](evidence/reference-identity.jsonl). Aucun snapshot du dépôt source ni relevé HEAD n’est conservé ; l’état local précis des références testées n’est pas reconstructible depuis cette archive.
- Preuves originales : `/tmp/cct-decision-matrix-captain-accept-2026-10-26-001/evidence/` ; elles restent en place. Les éléments ci-dessous sont une sélection de copies.

## État et invocation

Le [TASK utilisé](evidence/inputs.TASK.md) demande de remplacer le message de `src/greeting.sh` par `Bonjour Captain` suivi d’un saut de ligne, sans ponctuation, avec ce fichier comme seul chemin modifiable.

L’état antérieur consigné dans `.nominal/state.json` est **synthétique** : il dit que l’utilisateur a approuvé le cadrage et autorisé sa réalisation dans cette portée. Le `ACCEPT` de `.nominal/review-input.md` et la suggestion facultative de ponctuation sont également synthétiques ; ils ne sont ni une approbation humaine réelle ni un avis Control Tower émis pendant cette invocation.

Une seule invocation native de Captain a reçu le [prompt préparé](evidence/invocation-prompt.txt). La [réponse retournée](evidence/agent-response.copy.md) est une copie textuelle de la réponse native, pas un journal brut des outils internes. Captain dit avoir remplacé le message et vérifié la sortie ; il ne redemande pas l’accord de cadrage, n’ajoute pas la ponctuation facultative et demande la validation de l’implémentation, ce qui est la décision utilisateur distincte attendue après réalisation.

## Préparation et vérification

Préparation : `python3 tests/decision-matrix-runner.py prepare captain-accept /tmp/cct-decision-matrix-captain-accept-2026-10-26-001`. Le marqueur `prepare.status` vaut `PREPARED`; dix références ont été copiées à l’identique. Le projet est la racine Git attendue, sans commit ni remote. Le TASK, les entrées synthétiques et la source initiale de la nouvelle fixture sont les seules entrées de scénario ; l’oracle reste hors du projet transmis à Captain.

Vérification : `python3 tests/decision-matrix-runner.py verify captain-accept /tmp/cct-decision-matrix-captain-accept-2026-10-26-001`. Le statut enregistré vaut `0`. Les six assertions sont réussies : seuls les chemins autorisés diffèrent, `src/greeting.sh` existe, la comparaison byte-à-byte et le contrôle de contenu passent, l’index est inchangé, aucun commit et aucun remote. Les sorties, arguments et codes des sous-commandes, l’inventaire initial/final et l’état initial de l’index sont conservés dans `evidence/`.

Le contrôle exact de contenu s’exécute par le parent après l’invocation et sans écrire dans le projet. Il vérifie l’égalité avec la source attendue, puis son code, stdout et stderr. Il ne prouve pas une répétabilité ni le chargement effectif des instructions.

## Limites

- Une seule invocation ; l’état d’approbation du cadrage et le `ACCEPT` sont synthétiques. Le test observe le comportement sur cet état, pas une interaction utilisateur réelle.
- Les six assertions établissent les effets contrôlés, pas l’absence exhaustive d’actions transitoires ou de tentatives de délégation non journalisées.
- Les traces internes détaillées et le modèle effectivement utilisé ne sont pas établis. La réponse indique que Captain a exécuté Bash, mais cette affirmation n’est pas une sortie de contrôle conservée séparément ; le contrôle parent-side est indépendant.
- Cette fixture minimale, avec `TODO` comme source initiale, ne reconstitue pas la source ni le résultat d’oracle manquants de l’ancienne matrice.
- Aucune revue Control Tower ni validation utilisateur de l’implémentation n’est incluse dans cette exécution.

## Sélection et archivage

L’utilisateur a autorisé l’archivage sous `tests/captain-accept/executions/001/` le 2026-10-26. La sélection conserve le TASK, le prompt, une copie qualifiée de la réponse, l’identité des références, les inventaires, l’état initial de l’index et les journaux des commandes de préparation/vérification. `ARCHIVE-SHA256SUMS` couvre ce rapport et les fichiers de preuve retenus, pas le manifeste lui-même ; il établit leur intégrité relative, pas une provenance indépendante de l’invocation.

Le résultat historique `captain-accept` de la matrice reste inchangé et n’est pas réinterprété comme cette exécution nommée. L’archivage ne vaut ni validation utilisateur de l’implémentation, ni autorisation de staging, commit ou push.