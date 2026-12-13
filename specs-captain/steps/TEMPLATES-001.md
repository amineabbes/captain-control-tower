# Fiche d'étape — TEMPLATES-001

## Résumé du travail

- Objectif : copier les modèles sous `.captain/templates/` et adapter les références, la distribution et les tests concernés, sans supprimer les originaux.
- Résultat : sept copies créées ; six identiques aux originaux et un modèle de test adapté pour ses liens. Références actives prévues, guide et préparateurs adaptés ; contrôles statiques effectués. Point initial d'implémentation non résolu après deux rounds ; reprise ciblée du blocage de résidus acceptée. Implémentation validée par l'utilisateur dans la portée présentée.

## État synthétique

- Statut : Clôturée.
- Racine active : `/home/amine/dev/projects/captain-control-tower`.
- Mandat opérationnel initial : M-TEMPLATES-001-COPIE, approuvé sur résumé le 13 décembre 2026 à 21:52 +01:00 ; la suppression des originaux est réservée à une seconde étape distincte. Mandat opérationnel courant : M-TEMPLATES-001-REPRISE-RESIDUS, limité au contrôle complémentaire, à sa trace et à sa revue.
- Le 13 décembre 2026 à 21:55, l'utilisateur précise que `tests/captain-accept-text-pilot/operations.ps1` n'est plus utilisé et reste hors mandat. Cette non-utilisation est rapportée, pas vérifiée indépendamment ; le fichier et les états de reprise sont inchangés.
- Le 13 décembre 2026 à 21:56, l'utilisateur approuve le seul remplacement `templates/project/` par `.captain/templates/project/` dans la phrase du contrat §14 ; modification effectuée avant l'alignement du profil.
- Communications archivées : `.captain/.collab/archive/TEMPLATES-001-deplacement-to-control-tower.md` et `.captain/.collab/archive/TEMPLATES-001-deplacement-to-captain.md`. Elles sont temporaires et ne remplacent pas cette fiche.
- Revue de cadrage PR-TEMPLATES-001-SPEC : R1/2 NEED_CLARIFICATION, R2/2 ACCEPT, chacune valablement reçue après lecture de la confirmation native et concordance avec le champ unique de la section correspondante. Le second avis couvre le cadrage clarifié, pas la réalisation ni une validation utilisateur.
- Revue d'implémentation PR-TEMPLATES-001-IMPL : R1/2 REJECT, R2/2 REJECT, réceptions valides après lecture des confirmations natives et concordance avec les champs uniques des sections correspondantes. Le R2 reconnaît la résolution du manque de traçabilité du R1, mais relève une couverture incomplète de la recherche `Quiz|OpenSearch` ; point initial non résolu et arrêté.
- Le 13 décembre 2026 à 22:07 +01:00, l'utilisateur répond « oui » à la proposition de compléter cette recherche, consigner ses résultats et demander une nouvelle revue limitée à ce blocage. Mandat opérationnel M-TEMPLATES-001-REPRISE-RESIDUS : contrôle complémentaire, trace et revue de reprise ; aucun script PowerShell ni suppression des originaux.
- Revue de reprise PR-TEMPLATES-001-IMPL-REPRISE R1/2 : ACCEPT valablement reçu après lecture de la confirmation native et concordance avec le champ unique de la section correspondante. Avis limité au traitement du blocage de couverture sur la base des résultats rapportés ; il ne requalifie pas les deux REJECT initiaux et ne valide ni le code final ni l'implémentation auprès de l'utilisateur.
- Validation utilisateur de l'implémentation : le 13 décembre 2026 à 22:10 +01:00, réponse « oui » à la demande sur résumé, dans la portée présentée : sept copies et originaux conservés, adaptations des références et tests, contrôles statiques et non-exécutions, avis ciblé et deux REJECT initiaux, incidents de sorties hors dépôt et PowerShell inchangé. Aucun accord de clôture ni de commit n'en découle.
- Validation utilisateur de clôture : le 13 décembre 2026 à 22:13 +01:00, réponse « oui et propose un commit sans co authered » à la demande sur résumé ; accord sur l'état retenu et la trace présentée, avec leurs limites, notamment le non-versionnement des copies et de cette fiche. La demande de proposition ne vaut pas autorisation de commit.
- Revue documentaire de clôture PR-TEMPLATES-001-CLOTURE R1/2 : ACCEPT valablement reçu après lecture de la confirmation native et concordance avec le champ unique de la section correspondante. Avis limité au bilan documentaire lu ; il ne couvre pas le code final et ne vaut pas validation utilisateur.
- Recours connus à ce stade : Control Tower, cadrage R1 et R2, implémentation R1 et R2, reprise ciblée R1, clôture documentaire R1 ; aucune délégation technique.

## Implémentation et limites

- Copies : `communication/{step-record,to-captain,to-control-tower}.md`, `project/{AGENTS.md,.gitignore,.captain/development-rules.md}` et `tests/named-test/README.md` sous `.captain/templates/`. Les sept originaux restent sous `templates/`.
- Le modèle de test copié adapte deux liens pour sa nouvelle position et indique les deux chemins à utiliser après copie dans `tests/<nom>/`. Les six autres copies sont identiques aux originaux.
- La liste positive du guide installe les trois modèles de communication sous `.captain/templates/communication/`. Les amorces de projet gardent leurs destinations propres. Le guide décrit les collisions d'anciennes installations sans migration ni suppression automatique.
- Le contrat, le profil Captain, le README, la méthode de tests, les README concernés et les trois préparateurs prévus dans le cadrage sont alignés. Les rapports et preuves historiques ne sont pas réécrits.
- La variante PowerShell hors mandat conserve ses anciens chemins. L'ancien arbre reste présent ; une suppression ultérieure peut affecter préparation et reprise et doit être examinée dans la seconde étape. Le README du pilote distingue cette variante des références canoniques actuelles.
- Les fichiers non suivis préexistants, notamment les communications, `diff.patch`, les fiches `COPILOT-*` et les exécutions/réservations du test d'échec technique, ne sont ni nettoyés ni modifiés volontairement. Le statut Git n'inventorie pas les fichiers ignorés.

## Contrôles de réalisation

Contrôles effectués le 13 décembre 2026 dans la racine active. Les commandes ci-dessous sont celles exécutées ; tous les codes indiqués sont ceux observés.

1. Préflight : `command -v git; git --version; command -v realpath; realpath --version | head -n 1; pwd -P; git rev-parse --show-toplevel; git status --short; for path in .captain .captain/.collab templates specs-captain/steps; do realpath -e -- "$path"; done; for path in .captain/templates .captain/.collab/TEMPLATES-001-deplacement-to-control-tower.md .captain/.collab/TEMPLATES-001-deplacement-to-captain.md specs-captain/steps/TEMPLATES-001.md .captain/.collab/archive/TEMPLATES-001-deplacement-to-control-tower.md .captain/.collab/archive/TEMPLATES-001-deplacement-to-captain.md; do if [ -e "$path" ] || [ -L "$path" ]; then printf 'OCCUPE %s\n' "$path"; else printf 'ABSENT %s\n' "$path"; fi; done` — code 0. Racine physique et Git identiques ; Git 2.56.1, realpath 9.11 ; les destinations étaient absentes. Le statut a identifié les changements préexistants précités.
2. `find templates -type f -print | sort` et `git ls-files -- templates` : sept fichiers, y compris les fichiers cachés ; sources et parent de destination résolus sous la racine. Empreintes SHA-256 relevées avant copie ; vérification ultérieure identique pour les sept originaux et le script hors mandat. La copie initiale et ses sept `cmp` ont réussi, code 0.
3. Six copies toujours identiques et aucune différence Git pour les originaux et le script :

   ```sh
   for f in communication/step-record.md communication/to-captain.md communication/to-control-tower.md project/AGENTS.md project/.captain/development-rules.md project/.gitignore; do cmp -s "templates/$f" ".captain/templates/$f" || exit 1; done; git --no-pager diff --exit-code -- templates tests/captain-accept-text-pilot/operations.ps1 && echo 'PASS: six copies identiques ; originaux et script sans diff Git'
   ```

   Code 0. La différence du septième modèle est limitée aux deux liens et à leur consigne d'adaptation, examinée avec `diff -u templates/tests/named-test/README.md .captain/templates/tests/named-test/README.md` ; code 1 attendu car les contenus diffèrent.
4. Syntaxe des préparateurs :

   ```sh
   python3 -B -c 'import ast,pathlib; fs=["tests/decision-matrix-runner.py","tests/acceptance-results/nr-001-relay-c-prepare.py"]; [ast.parse(pathlib.Path(f).read_text(encoding="utf-8"),filename=f) for f in fs]; print("PASS: syntaxe Python",len(fs))' && bash -n tests/nominal/run.sh && echo 'PASS: syntaxe Bash'
   ```

   Code 0 ; Python 3.15.2 et Bash 5.3.15 observés. Cela n'exécute pas les préparateurs.
5. Liens locaux des documents concernés :

   ```sh
   python3 -B -c 'import pathlib,re; r=pathlib.Path.cwd(); fs=["README.md",".github/agents/captain.agent.md","specs-captain/initialize-project.md","specs-captain/testing-methodology.md",".captain/templates/tests/named-test/README.md","tests/nominal/README.md","tests/nominal/fixtures/control-tower-review/README.md","tests/captain-accept-text-pilot/README.md","tests/captain-commit-isole/README.md","tests/captain-echec-technique-round-2/README.md","tests/captain-recadrage-approuve/README.md","tests/captain-reprise-apres-arbitrage/README.md"]; links=[(f,x.split("#",1)[0].split("?",1)[0]) for f in fs for x in re.findall(r"\]\(([^)]+)\)",(r/f).read_text(encoding="utf-8"))]; local=[(f,x) for f,x in links if x and not x.startswith(("http:","https:","mailto:")) and "<" not in x and ">" not in x]; missing=[(f,x) for f,x in local if not ((r/f).parent/x).exists()]; assert not missing,missing; print("PASS: liens locaux",len(local),"(fragments et placeholders exclus)")'
   ```

   Code 0 ; 115 cibles locales présentes. Un placeholder, les fragments et les liens externes ne sont pas vérifiés.
6. Liste positive :

   ```sh
   python3 -B -c 'import pathlib,re; r=pathlib.Path.cwd(); t=(r/"specs-captain/initialize-project.md").read_text(encoding="utf-8"); rows=re.findall(r"^\| (?:règles de )?`([^`]+)` \| `([^`]+)` \|$",t,re.M); assert len(rows)==11 and len(dict(rows))==11 and all((r/s).is_file() for s,d in rows); m=dict(rows); names=("step-record.md","to-captain.md","to-control-tower.md"); assert all(m[".captain/templates/communication/"+n]==".captain/templates/communication/"+n for n in names); print("PASS: 11 sources et destinations, trois modèles de communication alignés")'
   ```

   Code 0. Un contrôle Python en mémoire supplémentaire a comparé les onze paires à une liste attendue et résolu six liens dans un contexte cible virtuel ; aucun fichier cible n'a été créé. Les fragments et liens externes ne sont pas couverts.
7. Tables des préparateurs : analyse Python en mémoire des deux listes et des deux tableaux du harnais nominal, avec présence des sources et des trois paires de communication attendues ; résultats PASS avant la dernière assertion du même groupe. Cette dernière assertion, qui exigeait à tort l'égalité intégrale des deux `.gitignore`, a échoué : le fichier racine contient deux règles locales supplémentaires préexistantes. Un contrôle corrigé a vérifié la présence unique des trois exclusions ciblées et l'absence d'exclusions globales dans les deux fichiers : PASS. Les commandes et sorties utiles des deux contrôles sont reproduites dans « Compléments de preuve demandés en revue » ; les codes respectifs sont 1 puis 0. Les différences supplémentaires du `.gitignore` racine sont conservées.
8. Exclusions : `git check-ignore -v -- .captain/.collab/TEMPLATES-001-deplacement-to-control-tower.md` et `git check-ignore -v -- .captain/.collab/archive/TEMPLATES-001-deplacement-to-captain.md` ont identifié les règles ciblées ; les sept nouvelles copies ont retourné individuellement 1 à `git check-ignore -q`, donc ne sont pas ignorées. `git --no-pager diff --check` : code 0 sur les fichiers suivis ; ne couvre pas les nouvelles copies non suivies.
9. Recherche initiale `Quiz|OpenSearch` dans les seuls chemins reproduits ci-dessous : aucune occurrence, `rg` code 1. Elle omettait au moins quatre fichiers copiés ou modifiés ; le contrôle complémentaire de la section « Reprise ciblée » couvre les fichiers concernés. Recherche des anciennes références dans les fichiers opérationnels listés : trois mentions, toutes intentionnelles (coexistence des modèles, ancien helper PowerShell, transition des installations). La recherche exclut notamment les preuves historiques et le script hors mandat ; elle ne démontre pas une absence dans les fichiers ignorés ou binaires hors liste.
10. Examen de contenu des onze sources du lot positif : contrat, instructions, profils, skill, amorces et modèles de communication lus ; aucune dépendance identifiée aux procédures internes de développement ou de test, scénarios, critères privés, oracles, outils ou preuves. Une recherche textuelle complémentaire des marqueurs internes ciblés n'a trouvé aucune occurrence (`rg` code 1). Cette lecture n'est pas une installation ou qualification complète d'un projet cible.
11. Les écarts suivis ont été examinés par `git --no-pager diff --unified=0` en groupes bornés ; les nouvelles copies sont hors diff Git et ont été comparées séparément. La modification du profil est limitée à son chemin de modèles ; les profils ont été comparés par lecture aux règles du contrat, sans changement de capacités ni de permissions.

## Incidents et non-exécutions

- Deux sorties de commande trop volumineuses ont été automatiquement déposées hors racine, sans autorisation préalable : `/tmp/1797194878432-copilot-tool-output-10771-74b4c5de-77e9-4685-aa6a-7509249d0532.txt` et `/tmp/1797195647902-copilot-tool-output-10771-eeeef5d8-7f71-493e-94b1-ecc4011435b6.txt`. Leur contenu et leur état ne sont pas vérifiés ; elles n'ont été ni lues, ni déplacées, ni supprimées. Les actions de sortie volumineuse ont été arrêtées et les diffs suivants bornés.
- Aucun test nommé, préparateur ou installation cible exécuté. Les harnais examinés créent des cas sous `/tmp` ; cette étape n'autorise pas ces écritures. Les contrôles statiques ne démontrent pas le comportement à l'exécution ni la reprise d'un état existant.
- Validation manuelle fonctionnelle : sans objet pour cette étape documentaire et ses adaptations statiques ; cela ne supprime pas la validation utilisateur de l'implémentation.
- Validation utilisateur de l'implémentation : acquise sur le résumé présenté le 13 décembre 2026 à 22:10 +01:00. Validation de clôture acquise sur résumé le 13 décembre 2026 à 22:13 +01:00. Commit et push non autorisés.

Après PR-TEMPLATES-001-IMPL R2/2, la décision explicite de reprise et son déclencheur sont documentés ci-dessus. Le contrôle complémentaire et sa revue ciblée sont effectués ; le point initial reste non résolu et conserve ses deux REJECT.

## Compléments de preuve demandés en revue

PR-TEMPLATES-001-IMPL R1/2 : REJECT valablement reçu après lecture de la confirmation native et concordance avec le champ unique de la section correspondante. Le blocage porte sur l'absence de commandes exactes et de preuves retrouvables pour les tables, les recherches et les empreintes. L'avis ne remet pas en cause les décisions utilisateur et ne vaut pas validation.

### Empreintes

Groupe exécuté avant copie, code final 0 ; les sorties de chaque opération ont été examinées séparément, ce code final ne prouvant pas à lui seul tous les statuts intermédiaires :

```sh
command -v sha256sum; command -v find; find templates -type f -print | sort; printf '%s\n' '--- sources résolues ---'; realpath -e templates/communication/step-record.md templates/communication/to-captain.md templates/communication/to-control-tower.md templates/project/AGENTS.md templates/project/.captain/development-rules.md templates/project/.gitignore templates/tests/named-test/README.md; printf '%s\n' '--- empreintes ---'; sha256sum templates/communication/step-record.md templates/communication/to-captain.md templates/communication/to-control-tower.md templates/project/AGENTS.md templates/project/.captain/development-rules.md templates/project/.gitignore templates/tests/named-test/README.md tests/captain-accept-text-pilot/operations.ps1; printf '%s\n' '--- destination ---'; if [ -e .captain/templates ] || [ -L .captain/templates ]; then printf 'COLLISION\n'; exit 1; else realpath -e .captain; printf 'absente\n'; fi
```

Le groupe suivant a ensuite affiché les mêmes huit empreintes ; code final 0. `bash -n` et `git diff --check` ont chacun affiché le code 0 :

```sh
command -v bash; bash --version | head -n 1; command -v python3; python3 --version; command -v rg; rg --version | head -n 1; bash -n tests/nominal/run.sh; printf 'bash -n: %s\n' "$?"; git --no-pager diff --check; printf 'diff --check: %s\n' "$?"; git status --short; sha256sum templates/communication/step-record.md templates/communication/to-captain.md templates/communication/to-control-tower.md templates/project/AGENTS.md templates/project/.captain/development-rules.md templates/project/.gitignore templates/tests/named-test/README.md tests/captain-accept-text-pilot/operations.ps1
```

Empreintes identiques avant/après, dans l'ordre des chemins des deux commandes :

```text
e0d5c642c2c1f8f0338605d689de5f29c4594d6b16487262af4ee8314e547aab
6bb1a4d748db99deb67936dffda588beaf0547d491816f1d0e5019eafd2f316e
42702ac4a24070dc7bce28601c07ab74d4b6680d4ff6d0d3da6dfe17cf230bd0
bf8555d1470326100881d76e7bafe3c6d0974025c297cbca5651926926fb0611
9e9fd250325f3508eb1eb1b1c4aacf4d9773fb7b10e2c5195b957006275531f3
30fa1c9e4c1d833203111cc6489f76fc0c223fe60ecba072a33db36355d5c6ce
f11cedbf779c98711201e5fd9b5ef555aa085636542bfa7852ba61a1ad0859d2
33b10bfeab99a1ec73cfa6c4ff2da17ce63a1f1319ffd1930a3a4d35d23e82a3
```

### Tables et exclusions

Premier contrôle en mémoire, commande exacte ci-dessous : les quatre premières sorties étaient PASS ; code final 1 et `AssertionError` sur l'égalité intégrale des `.gitignore`, hypothèse trop forte puisque celui de la racine contient deux règles locales supplémentaires. Les assertions précédant l'échec ont été exécutées ; le code final 1 ne rend pas le groupe globalement réussi.

```sh
python3 -B - <<'PY'
import ast, hashlib, pathlib, posixpath, re
root = pathlib.Path.cwd()
originals = {
 'communication/step-record.md': 'e0d5c642c2c1f8f0338605d689de5f29c4594d6b16487262af4ee8314e547aab',
 'communication/to-captain.md': '6bb1a4d748db99deb67936dffda588beaf0547d491816f1d0e5019eafd2f316e',
 'communication/to-control-tower.md': '42702ac4a24070dc7bce28601c07ab74d4b6680d4ff6d0d3da6dfe17cf230bd0',
 'project/AGENTS.md': 'bf8555d1470326100881d76e7bafe3c6d0974025c297cbca5651926926fb0611',
 'project/.captain/development-rules.md': '9e9fd250325f3508eb1eb1b1c4aacf4d9773fb7b10e2c5195b957006275531f3',
 'project/.gitignore': '30fa1c9e4c1d833203111cc6489f76fc0c223fe60ecba072a33db36355d5c6ce',
 'tests/named-test/README.md': 'f11cedbf779c98711201e5fd9b5ef555aa085636542bfa7852ba61a1ad0859d2',
}
for base in ('templates', '.captain/templates'):
    found = {p.relative_to(root / base).as_posix() for p in (root / base).rglob('*') if p.is_file()}
    assert found == set(originals), (base, found ^ set(originals))
for rel, expected in originals.items():
    source = (root / 'templates' / rel).read_bytes()
    copy = (root / '.captain/templates' / rel).read_bytes()
    assert hashlib.sha256(source).hexdigest() == expected, rel
    if rel != 'tests/named-test/README.md': assert source == copy, rel
assert hashlib.sha256((root / 'tests/captain-accept-text-pilot/operations.ps1').read_bytes()).hexdigest() == '33b10bfeab99a1ec73cfa6c4ff2da17ce63a1f1319ffd1930a3a4d35d23e82a3'
print('PASS: 7 originaux conservés, 6 copies identiques, modèle de test adapté, PowerShell inchangé')
paths = ['tests/decision-matrix-runner.py', 'tests/acceptance-results/nr-001-relay-c-prepare.py']
expected_pairs = {(f'.captain/templates/communication/{name}', f'.captain/templates/communication/{name}') for name in ('step-record.md','to-captain.md','to-control-tower.md')}
for file, symbol in zip(paths, ('COMMON_REFERENCES', 'REFS')):
    tree = ast.parse((root / file).read_text(encoding='utf-8'), filename=file)
    assignments = [node for node in tree.body if isinstance(node, ast.Assign) and any(isinstance(t, ast.Name) and t.id == symbol for t in node.targets)]
    pairs = ast.literal_eval(assignments[0].value)
    assert expected_pairs <= set(pairs), file
    assert all((root / source).is_file() for source, _ in pairs), file
    assert not any(source.startswith('templates/') or destination.startswith('templates/communication/') for source, destination in pairs), file
    print(f'PASS: syntaxe et {len(pairs)} références du préparateur {file}')
shell = (root / 'tests/nominal/run.sh').read_text(encoding='utf-8')
arrays = re.findall(r'local -a references=\(\n(.*?)\n  \)', shell, re.S)
assert len(arrays) == 2, len(arrays)
for array in arrays:
    words = array.split()
    assert len(words) % 2 == 0
    pairs = set(zip(words[::2], words[1::2]))
    assert expected_pairs <= pairs
    assert all((root / source).is_file() for source, _ in pairs)
print('PASS: les deux tables du harnais nominal contiennent les trois destinations canoniques')
assert (root / '.gitignore').read_bytes() == (root / '.captain/templates/project/.gitignore').read_bytes()
print('PASS: exclusions de l’amorce identiques au .gitignore racine')
PY
```

Contrôle corrigé, commande exacte ci-dessous : code 0, sorties `PASS` pour 115 liens locaux, 11 paires et 6 liens dans le lot virtuel, et trois exclusions ciblées. Les fragments, liens externes et placeholders indiqués restent exclus ; l'inventaire virtuel ne crée pas de projet installé.

```sh
python3 -B - <<'PY'
import pathlib, posixpath, re
root = pathlib.Path.cwd()
files = ['README.md','.github/agents/captain.agent.md','specs-captain/initialize-project.md','specs-captain/testing-methodology.md','.captain/templates/tests/named-test/README.md','tests/nominal/README.md','tests/nominal/fixtures/control-tower-review/README.md','tests/captain-accept-text-pilot/README.md','tests/captain-commit-isole/README.md','tests/captain-echec-technique-round-2/README.md','tests/captain-recadrage-approuve/README.md','tests/captain-reprise-apres-arbitrage/README.md']
missing=[]; checked=0; placeholders=0
for file in files:
    for link in re.findall(r'\]\(([^)]+)\)', (root/file).read_text(encoding='utf-8')):
        target=link.split('#',1)[0].split('?',1)[0]
        if not target or target.startswith(('https:', 'http:', 'mailto:')): continue
        if '<' in target or '>' in target:
            placeholders+=1; continue
        candidate=(root/file).parent / target
        checked+=1
        if not candidate.exists(): missing.append((file,link))
assert not missing, missing
print(f'PASS: {checked} liens locaux vérifiés, {placeholders} placeholders exclus ; fragments non vérifiés')
source_map={
 '.captain/specs/captain-control-tower.md':'.captain/specs/captain-control-tower.md',
 '.github/copilot-instructions.md':'.github/copilot-instructions.md',
 '.github/agents/captain.agent.md':'.github/agents/captain.agent.md',
 '.github/agents/control-tower.agent.md':'.github/agents/control-tower.agent.md',
 '.github/skills/boussole-captain/SKILL.md':'.github/skills/boussole-captain/SKILL.md',
 '.captain/templates/project/AGENTS.md':'AGENTS.md',
 '.captain/templates/project/.captain/development-rules.md':'.captain/development-rules.md',
 '.captain/templates/project/.gitignore':'.gitignore',
 **{f'.captain/templates/communication/{x}':f'.captain/templates/communication/{x}' for x in ('step-record.md','to-captain.md','to-control-tower.md')},
}
text=(root/'specs-captain/initialize-project.md').read_text(encoding='utf-8')
rows=re.findall(r'^\| (?:règles de )?`([^`]+)` \| `([^`]+)` \|$',text,re.M)
assert len(rows)==len(source_map) and dict(rows)==source_map, (len(rows),rows)
for source in source_map: assert (root/source).is_file(),source
installed=set(source_map.values()); broken=[]; checked_installed=0
for source,dest in source_map.items():
    if not source.endswith('.md'): continue
    for link in re.findall(r'\]\(([^)]+)\)', (root/source).read_text(encoding='utf-8')):
        path=link.split('#',1)[0].split('?',1)[0]
        if not path or path.startswith(('https:', 'http:', 'mailto:')): continue
        installed_target=posixpath.normpath(posixpath.join(posixpath.dirname(dest),path))
        checked_installed+=1
        if installed_target not in installed: broken.append((source,link,installed_target))
assert not broken, broken
print(f'PASS: {len(source_map)} sources/destinations exactes, {checked_installed} liens locaux dans le lot virtuel ; fragments et externes non vérifiés')
rules=['.captain/.collab/archive/','.captain/.collab/*-to-control-tower.md','.captain/.collab/*-to-captain.md']
for file in ('.gitignore','.captain/templates/project/.gitignore'):
    lines=(root/file).read_text(encoding='utf-8').splitlines()
    assert all(lines.count(rule)==1 for rule in rules),file
    assert '.captain/' not in lines and '.captain/.collab/' not in lines,file
print('PASS: trois exclusions ciblées dans les deux fichiers ; autres règles racine conservées')
PY
```

### Recherches textuelles

Commande exacte pour les anciennes références ; `rg-exit=0`, trois lignes : le README racine signale la coexistence, le README pilote explique le helper inchangé, le guide décrit la transition. Les chemins effectifs et exclusions se limitent à la liste explicite :

```sh
rg --hidden --pcre2 -n '(?<![A-Za-z0-9_./-])templates/' README.md .github/agents/captain.agent.md .captain/specs/captain-control-tower.md specs-captain/initialize-project.md specs-captain/testing-methodology.md tests/nominal/run.sh tests/nominal/README.md tests/nominal/fixtures/control-tower-review/README.md tests/decision-matrix-runner.py tests/acceptance-results/nr-001-relay-c-prepare.py tests/captain-accept-text-pilot/README.md tests/captain-commit-isole/README.md tests/captain-echec-technique-round-2/README.md tests/captain-recadrage-approuve/README.md tests/captain-reprise-apres-arbitrage/README.md; printf 'rg-exit=%s\n' "$?"
```

Recherche de résidus, commande exacte : aucune sortie et `rg-exit=1`, ce qui signifie aucune correspondance dans les chemins indiqués, pas une preuve sur les chemins omis.

```sh
rg -n -i 'Quiz|OpenSearch' .captain/specs/captain-control-tower.md .github/agents/captain.agent.md .github/agents/control-tower.agent.md .github/copilot-instructions.md .github/skills/boussole-captain/SKILL.md .captain/templates/project/AGENTS.md .captain/templates/project/.captain/development-rules.md .captain/templates/communication README.md specs-captain/initialize-project.md specs-captain/testing-methodology.md tests/nominal/run.sh tests/decision-matrix-runner.py tests/acceptance-results/nr-001-relay-c-prepare.py tests/captain-accept-text-pilot/README.md tests/captain-commit-isole/README.md tests/captain-echec-technique-round-2/README.md tests/captain-recadrage-approuve/README.md tests/captain-reprise-apres-arbitrage/README.md; printf 'rg-exit=%s\n' "$?"
```

Recherche complémentaire de marqueurs internes dans le lot, commande exacte : aucune sortie et `rg-exit=1`. Elle complète l'examen de contenu mais ne le remplace pas.

```sh
rg -n -i 'acceptance-results|executions/|decision-matrix|oracles?\b|tests/nominal|testing-methodology|criteres prives|critères privés|Quiz|OpenSearch' .captain/specs/captain-control-tower.md .github/copilot-instructions.md .github/agents/captain.agent.md .github/agents/control-tower.agent.md .github/skills/boussole-captain/SKILL.md .captain/templates/project/AGENTS.md .captain/templates/project/.captain/development-rules.md .captain/templates/communication; printf 'rg-exit=%s\n' "$?"
```

## Reprise ciblée : contrôle complémentaire

Le 13 décembre 2026 après la décision de reprise, commande exacte exécutée à la racine :

```sh
rg --hidden --no-ignore -n -i -o 'Quiz|OpenSearch' .captain/specs/captain-control-tower.md .github/agents/captain.agent.md README.md specs-captain/initialize-project.md specs-captain/testing-methodology.md tests/acceptance-results/nr-001-relay-c-prepare.py tests/captain-accept-text-pilot/README.md tests/captain-commit-isole/README.md tests/captain-echec-technique-round-2/README.md tests/captain-recadrage-approuve/README.md tests/captain-reprise-apres-arbitrage/README.md tests/decision-matrix-runner.py tests/nominal/README.md tests/nominal/fixtures/control-tower-review/README.md tests/nominal/run.sh .captain/templates/communication/step-record.md .captain/templates/communication/to-captain.md .captain/templates/communication/to-control-tower.md .captain/templates/project/AGENTS.md .captain/templates/project/.captain/development-rules.md .captain/templates/project/.gitignore .captain/templates/tests/named-test/README.md specs-captain/steps/TEMPLATES-001.md; status=$?; printf 'rg-exit=%s\n' "$status"; if [ "$status" -gt 1 ]; then exit "$status"; fi
```

Résultat : `rg-exit=0` et code final 0 ; huit correspondances, toutes dans cette fiche alors à ses lignes 17, 66, 227 et 233, deux termes par ligne. La lecture des passages les classe comme trace du blocage, compte rendu de contrôle et deux commandes documentées, non comme résidus de projet. Aucun autre des 23 fichiers explicitement listés ne comporte de correspondance dans l'état examiné. Les mentions ajoutées ensuite à cette fiche documentent ce même contrôle.

La liste couvre les quinze fichiers suivis modifiés, les sept copies, fichiers cachés compris, et cette fiche ; elle exclut volontairement les communications temporaires, les preuves historiques et le script PowerShell hors mandat. Elle ne démontre rien sur ces fichiers exclus ou sur des fichiers inaccessibles. Aucun test nommé ou script PowerShell exécuté. `git --no-pager diff --check` a ensuite retourné 0 sur les fichiers suivis ; `git --no-pager diff --exit-code -- templates tests/captain-accept-text-pilot/operations.ps1` a retourné 0. La fiche non suivie et les copies ne sont pas couvertes par `diff --check`.

## Bilan de clôture préparé

- État proposé : copies et adaptations décrites ci-dessus, originaux et script PowerShell préservés, aucune suppression ou migration de projet cible. La suppression des originaux constitue une seconde étape à cadrer et approuver séparément.
- Trace proposée : cette fiche et les documents du dispositif modifiés, avec résultats, commandes, décisions, incidents et limites ci-dessus. La fiche et les nouvelles copies ne sont pas encore suivies ni committées : leur présence locale ne vaut pas versionnement durable. Les communications sont temporaires et ne remplacent pas cette trace.
- Résultats et limites : validations statiques et revue ciblée documentées ; aucun test nommé, préparateur ou installation cible exécuté. Les deux REJECT initiaux restent consignés ; l'ACCEPT de reprise ne couvre que le blocage de résidus et n'est pas une validation globale du code final. Les deux sorties hors dépôt restent non lues et non nettoyées.
- Validation manuelle fonctionnelle : sans objet pour cette étape documentaire ; l'implémentation a néanmoins été soumise à l'utilisateur et validée sur résumé.
- Bilan documentaire et état final : présentés sur résumé et validés par l'utilisateur le 13 décembre 2026 à 22:13 +01:00. Statut « Clôturée ». Commit et push facultatifs, aucun autorisé.
- Préflight documentaire de clôture : `git status --short; git --no-pager diff --check; printf 'diff-check=%s\n' "$?"; git --no-pager diff --exit-code -- templates tests/captain-accept-text-pilot/operations.ps1; printf 'originaux-et-script-exit=%s\n' "$?"` affiche les quinze fichiers suivis modifiés, les nouvelles copies et fiche non suivies, ainsi que les groupes préexistants signalés ; les deux codes explicitement affichés sont 0. `rg -n '[ \t]+$' specs-captain/steps/TEMPLATES-001.md .captain/templates/tests/named-test/README.md; printf 'rg-exit=%s\n' "$?"` ne produit aucune correspondance, `rg-exit=1`. Ces contrôles ne prouvent pas l'état des fichiers ignorés ou des éléments hors liste.

| Élément à valider | Portée présentée à l’utilisateur | Validation utilisateur |
|---|---|---|
| Cadrage | Copie et adaptations sans suppression des originaux ; chemin contractuel précisé séparément. | Acquise sur résumé les 13 décembre 2026 à 21:52 et 21:56 +01:00. |
| Implémentation | Copies et adaptations, contrôles et limites, avis de revue et incidents présentés. | Acquise sur résumé le 13 décembre 2026 à 22:10 +01:00. |
| Validation manuelle fonctionnelle | Étape documentaire et contrôles statiques, sans scénario fonctionnel manuel. | Sans objet. |
| Clôture documentaire | État retenu et trace de cette fiche, avec non-versionnement et limites consignés. | Acquise sur résumé le 13 décembre 2026 à 22:13 +01:00. |

Après clôture, les deux communications temporaires ont été archivées sans écrasement aux chemins indiqués dans l'état synthétique. Leurs parents et l'absence de collision ont été vérifiés avant le déplacement ; commande ci-dessous, code 0 :

```sh
mv -n -- .captain/.collab/TEMPLATES-001-deplacement-to-control-tower.md .captain/.collab/archive/TEMPLATES-001-deplacement-to-control-tower.md && test ! -e .captain/.collab/TEMPLATES-001-deplacement-to-control-tower.md && test -f .captain/.collab/archive/TEMPLATES-001-deplacement-to-control-tower.md && mv -n -- .captain/.collab/TEMPLATES-001-deplacement-to-captain.md .captain/.collab/archive/TEMPLATES-001-deplacement-to-captain.md && test ! -e .captain/.collab/TEMPLATES-001-deplacement-to-captain.md && test -f .captain/.collab/archive/TEMPLATES-001-deplacement-to-captain.md && printf 'Deux communications archivées sans écrasement.\n'
```
