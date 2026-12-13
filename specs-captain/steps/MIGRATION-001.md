# Fiche d’étape — MIGRATION-001 : migration et versions

## Résumé du travail

- Objectif : préparer une procédure de migration et de mise à jour du dispositif, et introduire le suivi des versions.
- Travail réalisé : cadrage initial puis recadrages approuvés ; proposition contractuelle révisée examinée et approuvée. Guides, marqueur et accès utilisateur rédigés et contrôlés ; après un nouveau recadrage, la note est structurée par passages successifs et ses corrections ont été acceptées en revue dans leur portée. L'utilisateur a validé l'implémentation présentée puis le bilan de clôture sur résumé. Aucune migration d'un projet.

## État synthétique

- Statut : Clôturée.
- Mandat général : stratégie de migration sécurisée, mise à jour des installations existantes, versionnement et documentation des passages.
- Mandat opérationnel courant M-MIGRATION-001-C3 : recadrage approuvé le 13 décembre 2026 à 23:05 +01:00 par « ok », pour une note de montée de version organisée par passages successifs et les chemins proposés. Le mandat M-MIGRATION-001-C2, approuvé à 22:45, limitait l'étape à la notion de version et à la migration ; préparation, artefacts, empaquetage et publication des futures versions restent différés. Le cadrage initial M-MIGRATION-001 avait été approuvé à 22:30 par « oui », y compris la reprise ciblée du blocage de revue sur les communications actives.
- Racine active : `/home/amine/dev/projects/captain-control-tower`.
- Périmètre : contrat, README, guide d'initialisation, nouveaux fichiers `.captain/version.md`, `.captain/guides/versions.md`, `.captain/guides/migration.md`, présente fiche et paire de communications `MIGRATION-001-strategie` et leurs destinations d'archivage proposées.
- Cycles et points : premier cycle, reprise ciblée des communications actives acceptée dans sa portée et spécification R1 REJECT puis R2 ACCEPT ; deuxième cycle, recadrage et spécification révisée approuvés, implémentation R1 REJECT puis corrections R2 ACCEPT, présentée puis recadrée sans validation autonome ; troisième cycle, recadrage approuvé, critères acceptés en revue, implémentation R1 REJECT puis corrections R2 ACCEPT, implémentation globale et bilan de clôture validés par l'utilisateur sur résumé.
- Recours, déclaration de Captain et non preuve exhaustive des appels : Control Tower, reprise ciblée du cadrage PR-MIGRATION-001-REPRISE R1/2, ACCEPT reçu ; spécification PR-MIGRATION-001-SPEC R1/2, REJECT reçu, puis R2/2, ACCEPT reçu ; spécification PR-MIGRATION-001-SPEC-C2 R1/2, ACCEPT reçu ; implémentation PR-MIGRATION-001-IMPL R1/2, REJECT reçu puis R2/2, ACCEPT reçu ; spécification PR-MIGRATION-001-SPEC-C3 R1/2, ACCEPT reçu ; implémentation PR-MIGRATION-001-IMPL-C3 R1/2, REJECT reçu puis R2/2, ACCEPT reçu ; clôture PR-MIGRATION-001-CLOTURE R1/2, NEED_CLARIFICATION reçu, puis R2/2, ACCEPT reçu ; aucune délégation technique connue.

## Cycle 1

### Cadrage

- Demande : séparer migration et mise à jour ; absence de version considérée comme `0.1.0`, nouvelle version `1.0.0` avec date de création ; expliquer versions, artefacts et passages.
- Décision : accord sur le résumé et les chemins proposés le 13 décembre 2026 à 22:30 +01:00. Cet accord ne valide ni le contenu de la spécification ni une migration réelle.
- Antécédent : `PR-REFACTOR-001-MIGRATION-SPEC` R1 et R2 REJECT, réception rapportée dans [la fiche précédente](REFACTOR-001.md). Au R2, la faisabilité de la bascule à auteur unique n'était pas établie ; l'impossibilité générale ne l'était pas non plus. La reprise ciblée sur ce blocage est explicitement incluse dans l'accord courant.
- Contrôles prévus : liens et destinations du lot dans le contexte cible, résidus d'exemple, comparaison agents/contrat, exclusions Git, diff et état Git ; scénarios documentaires de version, collisions, changements de communications, interruption, preuves et reprise. Qualifier les limites et non-exécutions.
- PR-MIGRATION-001-REPRISE R1/2 : ACCEPT valablement reçu après lecture de la confirmation native via `read_agent` et comparaison avec le champ unique de la réponse. Portée limitée à la borne d'arrêt pour les communications actives ; ni bascule effective, ni faisabilité générale, ni spécification complète ne sont établies. La migration de ces communications reste bloquée tant qu'une transition conforme n'est pas établie.
- PR-MIGRATION-001-SPEC R1/2 : REJECT valablement reçu après lecture de la confirmation native via `read_agent` et comparaison avec le champ unique de la réponse. Blocages : jalon de comparaison avant toute adaptation, critères vérifiables des deux parcours, identité et état d'une version, bootstrap et analyse d'alignement des agents. L'anomalie de résumé de la réponse sur la réception de la reprise précédente a été signalée par Control Tower et actualisée dans son fichier.
- PR-MIGRATION-001-SPEC R2/2 : ACCEPT valablement reçu après lecture de la confirmation native via `read_agent` et comparaison avec le champ unique de la réponse, sans ancien champ « Avis consolidé ». Portée : corrections du §14 proposé et critères R2, non les guides, un lot ou une migration réelle. L'anomalie de résumé sur la réception de SPEC R1 a été signalée et actualisée par Control Tower ; elle n'invalide pas la réception. La migration des communications actives reste suspendue si une transition conforme n'est pas établie.
- Approbation utilisateur de la spécification : en attente.

### Implémentation et présentation

- Ajout contractuel proposé ; autres livrables non commencés.
- Aucun projet cible migré, aucun tag, archive de livraison, commit ou publication.
- `git --version` : `git version 2.56.1`. `git status --short --untracked-files=normal` : code 0 ; fichiers non suivis préexistants `.captain/.collab/`, `diff.patch`, `specs-captain/steps/COPILOT-INTEG-B-001.md`, `specs-captain/steps/COPILOT-OPS-QUAL-001.md`, `tests/captain-echec-technique-round-2/executions/` et `tests/captain-echec-technique-round-2/reservations/`.
- Vérification initiale des parents par `realpath -e` : `.captain`, `.captain/specs`, `.captain/.collab` et `specs-captain/steps` résolus dans la racine. Les nouveaux fichiers proposés ont été observés absents avant création.
- `git diff --check -- .captain/specs/captain-control-tower.md` : première exécution, code propre non isolé ; seconde exécution avant les corrections du R1, code 0. `git check-ignore -v --no-index -- .captain/.collab/MIGRATION-001-strategie-to-control-tower.md .captain/.collab/MIGRATION-001-strategie-to-captain.md` : code 0, les deux motifs ciblés de `.gitignore` correspondent.
- `git diff --check -- .captain/specs/captain-control-tower.md` après corrections du R1 : code 0.
- Incident : la sortie trop volumineuse de `git status --short; git ls-files` a été déposée automatiquement par l'outil sous `/tmp/1797196606874-copilot-tool-output-10771-f4ed33b5-3861-4eb1-861d-77f4f8fa049f.txt`, hors dépôt et sans autorisation. Signalé à l'utilisateur ; contenu complet non lu et fichier non modifié ni supprimé.
- Validation utilisateur de l'implémentation : non demandée.

### Clôture

- Non commencée. Validation de l'état et de la trace durable distincte de celle de l'implémentation.

## Commit (facultatif)

- Une proposition de commit sans mention de co-auteur est demandée après validation du bilan ; aucune autorisation de commit ou de push.

## Cycle 2 — Recadrage

### Cadrage

- Demande du 13 décembre 2026 à 22:44 +01:00 : se concentrer sur la notion de version et la migration ; préparer les futures versions dans une autre session.
- Accord du 13 décembre 2026 à 22:45 +01:00 : « ok » au résumé proposé. La convention `0.1.0`, la version prévue `1.0.0`, sa date effective, le passage documenté et les chemins sont conservés.
- Différé : procédure de préparation des futures versions, définition de leurs artefacts, empaquetage et publication. L'archive évoquée comme proposition n'est pas créée ni autorisée par cet accord.
- Le REJECT puis l'ACCEPT de spécification du cycle 1 restent des avis historiques dans leurs portées ; ils ne valent pas approbation utilisateur de la version révisée. L'ACCEPT ciblé sur la borne d'arrêt des communications actives est conservé dans sa portée inchangée.
- PR-MIGRATION-001-SPEC-C2 R1/2 : ACCEPT valablement reçu après lecture de la confirmation native via `read_agent` et comparaison avec le champ unique de la réponse, sans ancien champ « Avis consolidé ». Portée : §14 proposé et critères du cycle 2, non les guides, un lot ou une migration réelle. Control Tower signale et actualise l'anomalie de résumé de son fichier concernant la réception de SPEC R2 ; elle n'invalide pas la réception. La transition des communications actives reste suspendue si sa conformité n'est pas établie.
- `git diff --check -- .captain/specs/captain-control-tower.md` après recadrage : code 0.
- Approbation utilisateur de la spécification révisée : réponse « oui » du 13 décembre 2026 à 22:48 +01:00 à la présentation sur résumé du §14, des versions et de la migration, avec préparation des futures versions différée. Sans attribution d'une lecture intégrale.

### Implémentation et clôture

- Modifications : contrat, `README.md`, `specs-captain/initialize-project.md`, `.captain/version.md`, `.captain/guides/versions.md` et `.captain/guides/migration.md`. La date de création du marqueur `1.0.0` est le 13 décembre 2026 ; `0.1.0` est une convention sans date ni contenu historique établis. La préparation des futures versions reste différée.
- Avant correction R1, le marqueur identifiait 13 sources du lot hors lui-même ; son empreinte était `7a52db730b2eb8190c70229c9504ece30d7c3ac2228fc8549ce88a0e6f3bffd8`. Après correction, il identifie aussi le guide source non installé ; les empreintes actuelles et leur vérification figurent ci-dessous. Ces repères n'authentifient pas l'origine et ne valent ni publication ni démonstration de complétude d'une installation cible.
- `realpath --version | head -n 1; realpath -m -- .captain/guides .captain/version.md .captain/guides/versions.md .captain/guides/migration.md; git --no-pager status --short --untracked-files=normal` : code 0 ; destinations résolues dans la racine, état initial conservé avec ses fichiers non suivis préexistants.
- `command -v python3; python3 --version; command -v sha256sum; sha256sum --version | head -n 1; git diff --check -- .captain/specs/captain-control-tower.md README.md specs-captain/initialize-project.md; printf 'diff-check-exit=%s\n' "$?"` : Python 3.15.2 et sha256sum 9.11 disponibles ; diff-check 0 sur les fichiers suivis.
- Contrôle Python en mémoire de la liste positive et des liens : 14 paires source/destination distinctes, 42 liens locaux et 13 liens dans la cible virtuelle, aucun échec ; ancres contrôlées par normalisation textuelle, sans navigation VS Code ni liens externes. Le code exact figure ci-dessous. Le contexte cible est simulé en mémoire ; aucune installation n'est effectuée.
- Contrôle Python en mémoire des empreintes : 13 sources attendues hors marqueur, 13 entrées distinctes et conformes, marqueur à l'empreinte ci-dessus ; fins de ligne et espaces finaux des trois nouveaux fichiers conformes. Le code exact figure ci-dessous. Les empreintes identifient les sources énumérées, non des adaptations en cible.
- `git check-ignore -v --no-index -- .captain/.collab/MIGRATION-001-strategie-to-control-tower.md .captain/.collab/MIGRATION-001-strategie-to-captain.md .captain/.collab/archive/example-to-captain.md` : code 0, trois motifs ciblés. `git check-ignore -q --no-index -- .captain/version.md`, puis `.captain/guides/versions.md`, puis `.captain/specs/captain-control-tower.md` : code 1 pour chacun, non ignoré par les règles constatées.
- Recherche `Quiz|OpenSearch` par l'outil `rg`, insensible à la casse, dans contrat, guides, marqueur, README, guide d'initialisation, instructions Copilot et deux profils : aucune correspondance dans ces chemins lisibles ; portée limitée aux fichiers spécifiés.
- Lecture des deux profils et comparaison aux obligations du contrat : ils demandent la lecture et l'application du contrat et ne prescrivent pas de règle concurrente sur les versions ; aucun besoin d'écriture dans ces profils n'est établi dans les passages examinés. Les règles et amorces restent distinctes. Cet examen documentaire ne prouve ni chargement ni comportement effectif des agents.
- Examen du lot : liste positive de 14 sources, sans répertoire en bloc ; lecture des profils, contrat, instructions, skill, amorces, modèles et trois nouveaux documents ; les liens cibles simulés et les références aux règles locales de cible ont été examinés. Une recherche de références aux tests, preuves et règles a produit notamment l'exemple générique `specs-captain/steps/` dans le contrat et les références voulues aux règles locales ; aucune dépendance nouvelle aux procédures ou preuves internes n'est prescrite pour utiliser les guides. Cela ne démontre ni intégration réelle ni absence absolue de dépendance implicite.
- Relecture de scénarios documentaires : version inconnue ou source inaccessible suspendue ; destination divergente conservée ; état modifié après comparaison suspendu ; interruption réinventoriée ; refus partiel conservant les objets ; communications actives bloquées faute de transition conforme. Il s'agit de lecture des instructions, pas d'essais de migration.
- PR-MIGRATION-001-IMPL R1/2 : REJECT valablement reçu après lecture de la confirmation native via `read_agent` et comparaison avec le champ unique de la réponse, sans ancien champ « Avis consolidé ». Blocages : identifier l'état du guide source qui définit le lot et documenter l'examen obligatoire du diff et de l'index. Le résumé de la réponse, périmé sur la réception de SPEC-C2, a été signalé et actualisé par Control Tower ; cette anomalie n'invalide pas la réception. Corrections en cours.
- Corrections R1 : le marqueur identifie désormais le guide source `specs-captain/initialize-project.md` hors lot installé, SHA-256 `af04c225a90239a822ff2ca87a11b6928e96717585b3eb38b2864e1b4f89c718` ; le marqueur corrigé a pour SHA-256 `1467cdd7b07738b94557d812f2208ec98271dad900911a2420df0d09bc8cb9c5`. Ce dernier est consigné ici pour éviter son auto-référence. `sha256sum -- specs-captain/initialize-project.md` : code 0, empreinte du guide concordante. Le contrôle Python après correction ci-dessous a confirmé 14 sources, les 13 empreintes hors marqueur, l'empreinte du guide et celle du marqueur ; code 0.
- Contrôle Git de contenu après R1 : `git --no-pager diff -- .captain/specs/captain-control-tower.md README.md specs-captain/initialize-project.md; printf 'diff-exit=%s\n' "$?"; git --no-pager diff --cached --name-status; printf 'index-exit=%s\n' "$?"; git --no-pager diff --name-status; printf 'worktree-exit=%s\n' "$?"`. Trois codes 0 ; diff suivi lu : ajout §14, entrée README et changements du guide dans le périmètre ; index sans différence, trois fichiers suivis modifiés. Les nouveaux documents et la fiche ont été lus séparément ; le `diff` Git ordinaire ne les inclut pas.
- `git ls-files --others --exclude-standard -- .captain/version.md .captain/guides/versions.md .captain/guides/migration.md specs-captain/steps/MIGRATION-001.md` : code 0, les quatre fichiers sont non suivis. L'état initial rapporté ne montrait aucun changement suivi ni indexé ; les autres chemins non suivis préexistants restent signalés par `git status`. Ces observations ne démontrent pas le contenu inchangé des fichiers non suivis ou ignorés étrangers à l'étape ; aucune écriture à ces chemins n'a été effectuée par Captain.
- `git diff --check -- .captain/specs/captain-control-tower.md README.md specs-captain/initialize-project.md` après correction R1 : code 0. Les deux contrôles Python initiaux de liens et d'empreintes ont terminé avec code 0 ; ils reconnaissent les liens Markdown selon leur expression, pas toutes les références en texte ni la navigation réelle. Le contrôle des liens précède la phrase de clarification ajoutée au guide, qui ne crée aucun lien.
- PR-MIGRATION-001-IMPL R2/2 : ACCEPT valablement reçu après lecture de la confirmation native via `read_agent` et comparaison avec le champ unique de la réponse, sans ancien champ « Avis consolidé ». Portée : corrections des deux blocages R1 et régressions éventuelles dans les documents et preuves lus ; ni migration réelle, ni intégrité d'une cible, ni authenticité des sources, ni validation utilisateur. Control Tower signale et actualise l'anomalie de résumé de son fichier concernant la réception de IMPL R1 ; elle n'invalide pas la réception.
- Vérification à la demande de l'utilisateur le 13 décembre 2026 à 22:59 +01:00 : le contrôle reproduit ci-dessous a terminé avec code 0 ; les 13 empreintes source, celle du guide et celle du marqueur concordent avec l'état courant. La liste positive comprend 14 sources dont le marqueur lui-même. Ce contrôle ne prouve pas l'authenticité de la source ni l'état d'une installation cible ; il ne couvre pas d'éventuelles modifications ultérieures.
- Validation manuelle fonctionnelle : sans objet pour la documentation ; aucune migration réelle ni observation de l'interface n'est revendiquée.
- Validation utilisateur de l'implémentation présentée : en attente.
- Pas d'installation, accès réseau, validation manuelle fonctionnelle, migration réelle, tag, archive de livraison, commit ou publication. Validation utilisateur de l'implémentation et clôture non acquises.

#### Contrôle des liens et du lot en mémoire

```sh
python3 -B - <<'PY'
import re, pathlib, urllib.parse
root=pathlib.Path.cwd()
guide=(root/'specs-captain/initialize-project.md').read_text()
pairs=[]
for line in guide.splitlines():
 m=re.fullmatch(r'\| (?:règles de )?`([^`]+)` \| `([^`]+)` \|',line)
 if m: pairs.append(m.groups())
print('Sources et destinations dans la liste positive :',len(pairs))
errors=[]
for src,dst in pairs:
 if not (root/src).is_file(): errors.append('SOURCE ABSENTE '+src)
if len({s for s,d in pairs})!=len(pairs): errors.append('SOURCE DUPLIQUÉE')
if len({d for s,d in pairs})!=len(pairs): errors.append('DESTINATION DUPLIQUÉE')
expected={'.captain/version.md','.captain/guides/versions.md','.captain/guides/migration.md'}
if not expected.issubset({s for s,d in pairs}): errors.append('NOUVELLES SOURCES MANQUANTES')
virtual={pathlib.PurePosixPath(d):root/s for s,d in pairs}
def norm(p):
 parts=[]
 for x in p.parts:
  if x=='..':
   if not parts: return None
   parts.pop()
  elif x not in ('.',''): parts.append(x)
 return pathlib.PurePosixPath(*parts)
def slug(s):
 s=s.lower().strip()
 s=re.sub(r'[^\w\- ]','',s,flags=re.UNICODE)
 return s.replace(' ','-')
def check_links(source, dest, mode):
 text=source.read_text(); count=0
 for link in re.findall(r'(?<!!)\[[^\]]+\]\(([^)]+)\)',text):
  target=link.split()[0].strip('<>')
  if target.startswith(('https:','http:','mailto:')): continue
  p,_,anchor=urllib.parse.unquote(target).partition('#')
  if mode=='virtual':
   dp=norm(dest.parent / p) if p else dest
   actual=virtual.get(dp)
   if actual is None: errors.append(f'LIEN CIBLE NON LIVRÉ {dest} -> {target}'); continue
  else:
   actual=(source.parent / p).resolve() if p else source
   if not actual.exists(): errors.append(f'LIEN ABSENT {source.relative_to(root)} -> {target}'); continue
  if anchor and actual.is_file():
   headings=[slug(m.group(1)) for m in re.finditer(r'^#{1,6}\s+(.+?)\s*$',actual.read_text(),re.M)]
   if anchor not in headings: errors.append(f'ANCRE ABSENTE {dest} -> {target}')
  count+=1
 return count
local=['README.md','specs-captain/initialize-project.md','.captain/guides/migration.md','.captain/guides/versions.md','.captain/version.md']
a=sum(check_links(root/p,pathlib.PurePosixPath(p),'local') for p in local)
b=sum(check_links(src,dst,'virtual') for dst,src in virtual.items() if src.suffix=='.md')
print('Liens locaux vérifiés :',a,'; liens dans la cible virtuelle :',b)
for e in errors: print(e)
print('Résultat :', 'ÉCHEC' if errors else 'OK')
raise SystemExit(bool(errors))
PY
```

#### Contrôle des empreintes après correction R1

```sh
python3 -B - <<'PY'
import pathlib,re,hashlib
r=pathlib.Path.cwd(); g=(r/'specs-captain/initialize-project.md').read_bytes(); m=(r/'.captain/version.md').read_bytes(); text=m.decode(); entries=re.findall(r'^\| `([^`]+)` \| `([0-9a-f]{64})` \|$',text,re.M); sources=[]
for line in g.decode().splitlines():
 x=re.fullmatch(r'\| (?:règles de )?`([^`]+)` \| `([^`]+)` \|',line)
 if x: sources.append(x.group(1))
expected=set(sources)-{'.captain/version.md'}; got={p for p,h in entries}; errors=[]
if len(sources)!=14 or len(entries)!=13 or expected!=got: errors.append('couverture différente')
for p,h in entries:
 if hashlib.sha256((r/p).read_bytes()).hexdigest()!=h: errors.append('empreinte différente : '+p)
guidehash=hashlib.sha256(g).hexdigest()
if guidehash not in text: errors.append('empreinte du guide absente ou différente')
print('Liste:',len(sources),'sources ; empreintes des autres sources:',len(entries)); print('SHA-256 guide:',guidehash); print('SHA-256 marqueur:',hashlib.sha256(m).hexdigest()); print('Contrôle:', 'ÉCHEC' if errors else 'OK')
for e in errors: print(e)
raise SystemExit(bool(errors))
PY
```

#### Contrôle des empreintes en mémoire

```sh
python3 -B - <<'PY'
import pathlib,re,hashlib
r=pathlib.Path.cwd(); guide=(r/'specs-captain/initialize-project.md').read_text(); marker=(r/'.captain/version.md').read_text()
pairs=[]
for line in guide.splitlines():
 m=re.fullmatch(r'\| (?:règles de )?`([^`]+)` \| `([^`]+)` \|',line)
 if m: pairs.append(m.groups())
entries=re.findall(r'^\| `([^`]+)` \| `([0-9a-f]{64})` \|$',marker,re.M)
expected={s for s,d in pairs}-{'.captain/version.md'}; observed={s for s,h in entries}
errors=[]
if len(entries)!=len(observed) or observed!=expected: errors.append('couverture : attendu='+str(sorted(expected))+' ; observé='+str(sorted(observed)))
for path,digest in entries:
 if hashlib.sha256((r/path).read_bytes()).hexdigest()!=digest: errors.append('empreinte différente : '+path)
for path in ['.captain/version.md','.captain/guides/versions.md','.captain/guides/migration.md']:
 data=(r/path).read_bytes()
 if not data.endswith(b'\n'): errors.append('fin de ligne manquante : '+path)
 for i,line in enumerate(data.splitlines(),1):
  if line.rstrip(b' \t')!=line: errors.append(f'espace final : {path}:{i}')
print('Sources attendues:',len(expected),'empreintes distinctes:',len(observed)); print('SHA-256 marqueur:',hashlib.sha256(marker.encode()).hexdigest()); print('Contrôle:', 'ÉCHEC' if errors else 'OK')
for e in errors: print(e)
raise SystemExit(bool(errors))
PY
```

#### Vérification demandée à 22:59

```sh
python3 -B - <<'PY'
import hashlib,pathlib,re
r=pathlib.Path.cwd(); marker=(r/'.captain/version.md').read_bytes(); text=marker.decode(); guide=(r/'specs-captain/initialize-project.md').read_bytes()
rows=re.findall(r'^\| `([^`]+)` \| `([0-9a-f]{64})` \|$',text,re.M)
sources=[]
for line in guide.decode().splitlines():
 m=re.fullmatch(r'\| (?:règles de )?`([^`]+)` \| `([^`]+)` \|',line)
 if m: sources.append(m.group(1))
errors=[]
if len(sources)!=14 or len(rows)!=13 or {p for p,h in rows}!=set(sources)-{'.captain/version.md'}: errors.append('couverture de la liste positive')
for p,h in rows:
 actual=hashlib.sha256((r/p).read_bytes()).hexdigest()
 print(('OK ' if actual==h else 'DIFFÉRENT ')+p)
 if actual!=h: errors.append(p)
g=hashlib.sha256(guide).hexdigest(); print('Guide :',g, 'OK' if g in text else 'DIFFÉRENT')
if g not in text: errors.append('guide')
m=hashlib.sha256(marker).hexdigest(); expected='1467cdd7b07738b94557d812f2208ec98271dad900911a2420df0d09bc8cb9c5'; print('Marqueur :',m,'OK' if m==expected else 'DIFFÉRENT')
if m!=expected: errors.append('marqueur')
print('Résultat :', 'ÉCHEC' if errors else 'OK')
raise SystemExit(bool(errors))
PY
```

## Cycle 3 — Parcours de passages successifs

### Cadrage

- Demande : la note doit aider Captain à monter de version, avec une rubrique par migration et la capacité de suivre plusieurs passages successifs sans supposer que la note installée connaît les versions futures.
- Accord : « ok » du 13 décembre 2026 à 23:05 +01:00 au résumé du parcours : identifier source et cible, suivre chaque passage intermédiaire documenté et vérifier son état, s'arrêter si une rubrique manque ou si l'état est incertain. La proposition précédente nommait les chemins d'accès et les documents à adapter ; elle conservait la fiche et les communications de l'étape.
- Les garanties du contrat et les décisions acquises restent applicables : droits distincts, copie et revue avant adaptation pour la migration d'arborescence, protection des communications actives et absence de suppression ou déplacement implicites. Un ancien avis ne couvre pas les nouvelles modifications.
- Préparation des futures versions, de leurs artefacts et de leur publication toujours différée. Aucun chemin ou passage futur réel n'est inventé.
- Spécification opérationnelle à challenger : critères dans la demande de revue PR-MIGRATION-001-SPEC-C3 ; aucun changement du contrat n'est proposé, le §14 approuvé exigeant déjà des passages documentés et l'arrêt des passages manquants.
- PR-MIGRATION-001-SPEC-C3 R1/2 : ACCEPT valablement reçu après lecture de la confirmation native via `read_agent` et comparaison avec le champ unique de la réponse, sans ancien champ « Avis consolidé ». Avis limité aux critères du cycle 3 et à leur compatibilité avec le contrat ; la nécessité d'établir le trajet complet est une précision opérationnelle du mandat, pas une obligation attribuée au §14. Le résumé périmé de la réponse sur la réception de IMPL R2 a été signalé et actualisé par Control Tower.
- PR-MIGRATION-001-IMPL-C3 R1/2 : REJECT valablement reçu après lecture de la confirmation native via `read_agent` et comparaison avec le champ unique de la réponse, sans ancien champ « Avis consolidé ». Blocage : la note doit exiger la validation utilisateur effectivement acquise avant de demander l'autorisation distincte relative aux anciens fichiers. Control Tower signale et actualise l'anomalie de résumé de son fichier concernant la réception de SPEC-C3 ; elle n'invalide pas la réception.

### Implémentation et clôture

- Note restructurée avec règles communes et rubrique `0.1.0 → 1.0.0` ; points d'entrée et guide des versions adaptés. Le trajet complet est requis avant le premier passage ; exemple A → B → C → D explicitement synthétique. Le contrat n'a pas été modifié dans ce cycle.
- `sha256sum -- .captain/guides/versions.md .captain/guides/migration.md specs-captain/initialize-project.md` : code 0 ; empreintes respectives `c4d3d688f85fd38bebcc3aa077923bf5d45190f3ee011706e2eddcfe5485494d`, `df64ab87c6e904f179320d402ce3c2505a438f2048773084aefb2be4814a62fb` et `18a04a5f8d5f6abdb583b5a86854dca5577bb93da29e27c05f02100a828ffe20`, intégrées au marqueur.
- Contrôle Python en mémoire reproduit ci-dessous : code 0 ; les 13 empreintes des autres sources de la liste positive et celle du guide source correspondent à l'état courant. SHA-256 du marqueur : `dc2a9fc110f04f088c5c57349baead38fd4f1ddb6e77a2669981a94a8c96abe6`. Ces preuves n'authentifient pas l'origine et ne couvrent pas les états ultérieurs ni les adaptations locales.
- Contrôle Python des liens et du lot reproduit ci-dessous : code 0 ; 14 paires distinctes, 45 liens locaux et 16 liens dans la cible virtuelle, y compris le lien vers la rubrique `0.1.0 → 1.0.0`. Portée : liens Markdown reconnus et ancres normalisées textuellement ; ni toutes les références en texte, ni navigation réelle ou liens externes ne sont contrôlés. Aucune installation réelle n'est effectuée.
- `git --no-pager diff -- .captain/specs/captain-control-tower.md README.md specs-captain/initialize-project.md; printf 'diff-exit=%s\n' "$?"; git --no-pager diff --cached --name-status; printf 'index-exit=%s\n' "$?"; git diff --check -- .captain/specs/captain-control-tower.md README.md specs-captain/initialize-project.md; printf 'diff-check-exit=%s\n' "$?"; git status --short --untracked-files=normal` : codes 0 pour les trois commandes qualifiées, index sans différence ; diff suivi lu, modifications limitées aux trois chemins affichés. Les guides et le marqueur non suivis sont lus séparément. Les fichiers non suivis préexistants restent signalés ; leur contenu et les fichiers ignorés étrangers n'ont pas été comparés.
- Recherche `Quiz|OpenSearch` par l'outil `rg`, insensible à la casse, dans contrat, guides, marqueur, README, guide d'initialisation, instructions Copilot et deux profils : aucune correspondance dans ces chemins lisibles ; portée limitée aux fichiers spécifiés.
- Contrôles réutilisés du cycle 2 : alignement documentaire des profils et contrat inchangés, exclusions Git inchangées et examen des sources distribuées non modifiées ; références du nouveau contenu et lot revérifiés ci-dessus. L'examen documentaire ne prouve ni chargement ni fonctionnement réel des agents ou d'une migration.
- Relecture des scénarios : trajet complet avant toute action, A → B → C → D synthétique avec arrêt avant A → B si B → C manque, cible déjà atteinte sans action automatique, branche ou retour arrière non documenté suspendu, interruption et refus partiel sans reprise ou suppression implicite. Aucun scénario n'est une migration observée.
- Correction d'IMPL-C3 R1 : la note exige désormais la validation utilisateur effectivement acquise avant de demander séparément la suppression ou le déplacement par ancien chemin et opération ; absence ou refus suspend cette demande. L'exemple synthétique distingue les vérifications d'état à chaque passage.
- `sha256sum -- .captain/guides/migration.md` : code 0, `4d5b11a2974e4c3c9e47da8a013893eddeeace4110e69b0045260e42304969ad`, reporté dans le marqueur. Le script « Cycle 3 — empreintes » ci-dessous, réexécuté après correction, a terminé avec code 0 : 14 sources, 13 empreintes source et guide concordants ; nouveau SHA-256 du marqueur `226d7493d7b11b428874b2cf1d1d4cd2237fa440ddc9e2673ebd5e55a0839f75`. Il remplace pour l'état corrigé le hash précédent `dc2a9fc110f04f088c5c57349baead38fd4f1ddb6e77a2669981a94a8c96abe6` ; aucune authenticité ou intégrité de cible n'est établie.
- `git status --short --untracked-files=normal` après correction : code 0 ; mêmes trois fichiers suivis modifiés et chemins non suivis signalés qu'au contrôle précédent. Les contenus non suivis ou ignorés étrangers à l'étape ne sont pas prouvés inchangés. `git diff --check -- .captain/specs/captain-control-tower.md README.md specs-captain/initialize-project.md` : code 0 ; `git --no-pager diff --cached --name-status` : code 0, aucune différence d'index. Recherche `Quiz|OpenSearch` par `rg` dans la note corrigée et le marqueur : aucune correspondance. Les corrections n'ajoutent pas de liens ; le contrôle de liens précédent reste limité à son périmètre et au texte alors lu.
- PR-MIGRATION-001-IMPL-C3 R2/2 : ACCEPT valablement reçu après lecture de la confirmation native via `read_agent` et comparaison avec le champ unique de la réponse, sans ancien champ « Avis consolidé ». Portée : correction du blocage R1 et régressions documentaires examinées, non installation ou migration réelle, authenticité des sources ni bilan. Control Tower signale et actualise l'anomalie de résumé de son fichier concernant la réception de IMPL-C3 R1 ; elle n'invalide pas la réception.
- Après réception, contrôle des espaces des trois fichiers non suivis et du SHA-256 du marqueur par le script ci-dessous : code 0, aucune erreur et hash `226d7493d7b11b428874b2cf1d1d4cd2237fa440ddc9e2673ebd5e55a0839f75`. Il ne modifie aucun fichier examiné par Control Tower.
- Validation manuelle fonctionnelle : sans objet pour la documentation ; aucune migration réelle ni observation de l'interface n'est revendiquée. Validation utilisateur de l'implémentation : « oui je valide cette implémentation », le 13 décembre 2026 à 23:17 +01:00, en réponse à la présentation globale des guides, du passage `0.1.0 → 1.0.0`, des empreintes, contrôles et limites ; accord sur résumé, sans attribution de lecture intégrale. Elle ne vaut pas validation du bilan. Aucune migration réelle, publication ni archive de livraison.

#### Cycle 3 — liens et liste positive

```sh
python3 -B - <<'PY'
import re, pathlib, urllib.parse
root=pathlib.Path.cwd(); guide=(root/'specs-captain/initialize-project.md').read_text(); pairs=[]; errors=[]
for line in guide.splitlines():
 m=re.fullmatch(r'\| (?:règles de )?`([^`]+)` \| `([^`]+)` \|',line)
 if m: pairs.append(m.groups())
for src,dst in pairs:
 if not (root/src).is_file(): errors.append('SOURCE ABSENTE '+src)
if len(pairs)!=14 or len({s for s,d in pairs})!=len(pairs) or len({d for s,d in pairs})!=len(pairs): errors.append('LISTE INVALIDE')
virtual={pathlib.PurePosixPath(d):root/s for s,d in pairs}
def norm(p):
 parts=[]
 for x in p.parts:
  if x=='..':
   if not parts: return None
   parts.pop()
  elif x not in ('.',''): parts.append(x)
 return pathlib.PurePosixPath(*parts)
def slug(s): return re.sub(r'[^\w\- ]','',s.lower().strip(),flags=re.UNICODE).replace(' ','-')
def check(source,dest,mode):
 count=0
 for link in re.findall(r'(?<!!)\[[^\]]+\]\(([^)]+)\)',source.read_text()):
  target=link.split()[0].strip('<>')
  if target.startswith(('https:','http:','mailto:')): continue
  p,_,anchor=urllib.parse.unquote(target).partition('#')
  actual=virtual.get(norm(dest.parent/p) if p else dest) if mode=='virtual' else ((source.parent/p).resolve() if p else source)
  if actual is None or not actual.exists(): errors.append(f'LIEN ABSENT {dest} -> {target}'); continue
  if anchor and actual.is_file() and anchor not in [slug(m.group(1)) for m in re.finditer(r'^#{1,6}\s+(.+?)\s*$',actual.read_text(),re.M)]: errors.append(f'ANCRE ABSENTE {dest} -> {target}')
  count+=1
 return count
local=['README.md','specs-captain/initialize-project.md','.captain/guides/migration.md','.captain/guides/versions.md','.captain/version.md']
a=sum(check(root/p,pathlib.PurePosixPath(p),'local') for p in local); b=sum(check(src,dst,'virtual') for dst,src in virtual.items() if src.suffix=='.md')
print('Liste:',len(pairs),'paires ; liens locaux:',a,'; liens en cible virtuelle:',b)
for e in errors: print(e)
print('Résultat:', 'ÉCHEC' if errors else 'OK'); raise SystemExit(bool(errors))
PY
```

#### Cycle 3 — bilan de clôture proposé

- Résultat : [contrat](../../.captain/specs/captain-control-tower.md), [README](../../README.md), [guide d'initialisation et de mise à jour](../initialize-project.md), [marqueur](../../.captain/version.md), [guide des versions](../../.captain/guides/versions.md) et [note de migration](../../.captain/guides/migration.md). Cette fiche rassemble décisions, avis, contrôles et limites pour reprise.
- Portée et limites : seule la rubrique `0.1.0 → 1.0.0` est documentée ; les étapes futures ne sont pas inventées. Le trajet complet est établi avant tout passage, sans saut si une rubrique manque. La migration des communications actives est suspendue faute de transition conforme établie ; aucune impossibilité générale n'est affirmée. Aucune migration, installation, publication, authentification de source ni validation d'interface n'est revendiquée.
- Travaux différés : préparation, artefacts, empaquetage et publication des futures versions. Validation manuelle fonctionnelle sans objet pour cette étape documentaire ; l'accord utilisateur du 13 décembre 2026 porte sur l'implémentation présentée, non sur la clôture.
- Preuves : contrôles et scripts des cycles 2 et 3 dans cette fiche ; 14 paires du lot, 45 liens locaux et 16 liens en cible virtuelle au cycle 3, 13 empreintes source et guide concordants après correction, marqueur SHA-256 `226d7493d7b11b428874b2cf1d1d4cd2237fa440ddc9e2673ebd5e55a0839f75`. Les liens externes, la navigation effective et une cible réelle n'ont pas été vérifiés. Les examens d'agents et d'exclusions inchangés ont été réutilisés sous leur portée documentée.
- Vérification après validation de l'implémentation : `git status --short --untracked-files=normal; printf 'status-exit=%s\n' "$?"; git --no-pager diff --cached --name-status; printf 'index-exit=%s\n' "$?"; git diff --check -- .captain/specs/captain-control-tower.md README.md specs-captain/initialize-project.md; printf 'diff-check-exit=%s\n' "$?"; sha256sum -- .captain/version.md .captain/guides/migration.md .captain/guides/versions.md specs-captain/initialize-project.md; printf 'sha-exit=%s\n' "$?"` : quatre codes 0 ; index sans différence, trois fichiers suivis modifiés, nouveaux guides, marqueur et fiche non suivis, ainsi que des non-suivis préexistants listés au cycle 1. Les quatre empreintes correspondent aux dernières preuves consignées ; l'état des fichiers ignorés ou non suivis étrangers n'est pas établi par ce contrôle.
- Trace proposée : les documents ci-dessus et cette fiche dans le dépôt. Les nouveaux fichiers et la fiche ne sont pas suivis à ce stade ; aucun commit n'a été autorisé ou réalisé. Leur présence dans le répertoire de travail ne vaut pas versionnement durable. Les communications sont temporaires et ne remplacent pas cette trace.
- Destination d'archivage des deux communications : vérification en lecture seule par `realpath -m -- .captain/.collab/archive/MIGRATION-001-strategie-to-control-tower.md .captain/.collab/archive/MIGRATION-001-strategie-to-captain.md; for p in .captain/.collab/archive/MIGRATION-001-strategie-to-control-tower.md .captain/.collab/archive/MIGRATION-001-strategie-to-captain.md; do if test -e "$p" || test -L "$p"; then printf 'COLLISION %s\n' "$p"; else printf 'ABSENT %s\n' "$p"; fi; done` : code 0, destinations résolues dans la racine et absentes à cet instant. Vérifier de nouveau avant archivage après clôture ; aucune fiche ni preuve durable ne sera archivée.
- Incident connu : dans les sorties accessibles de cette étape, Captain a observé **une seule** sortie d'outil déposée hors racine sous `/tmp` sans autorisation : `/tmp/1797196606874-copilot-tool-output-10771-f4ed33b5-3861-4eb1-861d-77f4f8fa049f.txt`, signalée à l'utilisateur au cycle 1. Son contenu complet n'a pas été lu, son état actuel n'a pas été vérifié et elle n'a été ni déplacée ni nettoyée par Captain. Le pluriel « sorties d'outil » employé dans la demande de clôture était générique, pas l'affirmation d'autres sorties constatées dans cette étape. Cette constatation ne prouve pas l'absence d'effets non exposés ; ne pas assimiler les incidents relatés dans la fiche d'une étape précédente à des incidents observés dans celle-ci. Le signalement ne vaut pas autorisation rétroactive.
- PR-MIGRATION-001-CLOTURE R1/2 : NEED_CLARIFICATION valablement reçu après lecture de la confirmation native via `read_agent` et comparaison avec le champ unique de la réponse, sans ancien champ « Avis consolidé ». L'avis demande de préciser la singularité ou la pluralité des sorties constatées ; clarification ci-dessus. Control Tower signale et actualise l'anomalie de résumé de son fichier concernant la réception de IMPL-C3 R2 ; elle n'invalide pas la réception. Le statut reste « À valider ».
- PR-MIGRATION-001-CLOTURE R2/2 : ACCEPT valablement reçu après lecture de la confirmation native via `read_agent` et comparaison avec le champ unique de la réponse, sans ancien champ « Avis consolidé ». Portée limitée à la clarification du R1 et aux régressions documentaires examinées ; consolidation présentable sous ses réserves, sans validation du bilan, de migration réelle ou de changements ultérieurs. Le résumé périmé de la réponse sur la réception de CLOTURE R1 a été signalé et actualisé par Control Tower ; cette anomalie n'invalide pas la réception.
- Validation utilisateur de l'état et de la trace durable proposée : « oui et propose un commit sans mention de co athor », le 13 décembre 2026 à 23:22 +01:00, en réponse au résumé du bilan. Accord sur l'état et la trace présentés, y compris les limites de versionnement ; aucune lecture intégrale n'est attribuée. Le commit reste non autorisé, comme le push.
- Après accord, vérification des chemins par `realpath -m`, `test` et `ls -ld` : les deux sources et le répertoire d'archive sont dans la racine, les destinations absentes. Une boucle `for` a ensuite exécuté `mv -n -- "$src" "$dst"` pour chacune des deux communications, après contrôle des sources et collisions, puis vérifié l'absence des sources et la présence des destinations : code 0, deux archivages signalés. Aucune fiche ni preuve durable déplacée.
- Après accord, `git diff --check -- .captain/specs/captain-control-tower.md README.md specs-captain/initialize-project.md` : code 0 ; `sha256sum -- .captain/version.md .captain/guides/migration.md .captain/guides/versions.md specs-captain/initialize-project.md` : code 0, quatre empreintes conformes à celles précédemment consignées ; `git --no-pager diff --cached --name-status` : code 0, index sans différence. Ces contrôles ne remplacent pas les vérifications précommit.
- Contrôle des liens locaux de cette fiche, code 0, aucune cible manquante ; les liens externes et ancres ne sont pas vérifiés par ce script :

```sh
python3 -B - <<'PY'
import pathlib,re
r=pathlib.Path.cwd(); f=r/'specs-captain/steps/MIGRATION-001.md'; text=f.read_text(); errors=[]
for target in re.findall(r'(?<!!)\[[^\]]+\]\(([^)]+)\)',text):
 if target.startswith(('https:','http:','#')): continue
 if not (f.parent/target.split('#',1)[0]).exists(): errors.append(target)
print('Liens locaux manquants de la fiche :',len(errors))
for e in errors: print(e)
raise SystemExit(bool(errors))
PY
```

#### Cycle 3 — empreintes

```sh
python3 -B - <<'PY'
import pathlib,re,hashlib
r=pathlib.Path.cwd(); g=(r/'specs-captain/initialize-project.md').read_bytes(); m=(r/'.captain/version.md').read_bytes(); text=m.decode(); entries=re.findall(r'^\| `([^`]+)` \| `([0-9a-f]{64})` \|$',text,re.M); sources=[]
for line in g.decode().splitlines():
 x=re.fullmatch(r'\| (?:règles de )?`([^`]+)` \| `([^`]+)` \|',line)
 if x: sources.append(x.group(1))
expected=set(sources)-{'.captain/version.md'}; got={p for p,h in entries}; errors=[]
if len(sources)!=14 or len(entries)!=13 or expected!=got: errors.append('couverture différente')
for p,h in entries:
 if hashlib.sha256((r/p).read_bytes()).hexdigest()!=h: errors.append('empreinte différente : '+p)
guidehash=hashlib.sha256(g).hexdigest()
if guidehash not in text: errors.append('empreinte du guide absente ou différente')
print('Liste:',len(sources),'sources ; empreintes des autres sources:',len(entries)); print('SHA-256 guide:',guidehash); print('SHA-256 marqueur:',hashlib.sha256(m).hexdigest()); print('Contrôle:', 'ÉCHEC' if errors else 'OK')
for e in errors: print(e)
raise SystemExit(bool(errors))
PY
```

#### Cycle 3 — espaces des nouveaux fichiers

```sh
python3 -B - <<'PY'
import pathlib,hashlib
files=['.captain/guides/migration.md','.captain/guides/versions.md','.captain/version.md']; errors=[]
for name in files:
 data=pathlib.Path(name).read_bytes()
 if not data.endswith(b'\n'): errors.append(name+': fin de ligne manquante')
 for n,line in enumerate(data.splitlines(),1):
  if line.rstrip(b' \t')!=line: errors.append(f'{name}:{n}: espace final')
print('Fichiers contrôlés:',len(files)); print('SHA-256 marqueur:',hashlib.sha256(pathlib.Path(files[-1]).read_bytes()).hexdigest())
for error in errors: print(error)
print('Résultat:', 'ÉCHEC' if errors else 'OK'); raise SystemExit(bool(errors))
PY
```
