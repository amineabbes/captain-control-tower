# Fiche d'étape - DOC-SELECTION-ARCHIVE

## État synthétique

- Statut : **Clôturée**.
- Mandat : `M-DOC-SELECTION-01`, correction documentaire limitée à la sélection des preuves avant l'accord d'archivage, puis consolidation de la trace de ce seul ajout.
- Racine active : `/home/amine/dev/projects/captain-control-tower`.
- Documents concernés : [méthodologie](../testing-methodology.md) et présente fiche.
- Point de revue de clôture : `DOC-SELECTION-ARCHIVE-CLOTURE`, rounds `1/2` puis `2/2` ; aucune reprise ni remise à zéro.
- L'adaptation du test `accord-implementation-documentaire` est déjà clôturée. Son approbation, son bilan et son archive ne sont pas rouverts ni modifiés par cet ajout.

## Cadrage et décisions acquises

Toutes les décisions ci-dessous proviennent des messages explicites de l'utilisateur du 2026-10-25 dans cette conversation ; aucune lecture intégrale ne lui est attribuée.

1. L'utilisateur a demandé une proposition préalable pour empêcher l'assimilation de la collecte temporaire à l'archive durable, sans liste rigide de fichiers ni système de reconstruction historique.
2. Après présentation du texte et des emplacements, il a autorisé les seuls changements proposés dans la méthodologie : deux paragraphes à la fin de « Préparation, collecte et persistance » et remplacement du point 4 de la convention des tests par nom. Les [règles de développement](../../.captain/development-rules.md) devaient rester inchangées.
3. Après réalisation et vérification, il a approuvé : « J’approuve la réalisation de cette correction documentaire limitée dans docs/testing-methodology.md, telle que présentée et vérifiée. » Il a demandé la poursuite du workflow propre à cet ajout, sans rouvrir la clôture de l'adaptation.
4. Après le premier avis de clôture demandant une trace durable, il a autorisé : « Oui, j’autorise la création de docs/steps/DOC-SELECTION-ARCHIVE.md pour consolider la trace et le bilan de ce seul ajout documentaire. » Cette autorisation complète les chemins permis du même mandat ; elle ne valide pas le bilan de clôture.

Aucun de ces accords n'autorise staging ou commit.

## Réalisation et résultat

Les deux changements approuvés sont appliqués, sans autre modification de la méthodologie :

- La collecte temporaire est distinguée de la sélection durable. Les pièces sont retenues selon leur apport au résultat et à ses limites ; les doublons sans apport et les traces purement locales ou hors scénario sont écartés. La sélection n'autorise pas la suppression des originaux.
- Avant la demande d'archivage, le rapport, les pièces et l'éventuel manifeste doivent être cohérents. Les preuves embarquées sont distinguées des contrôles rapportés ; les limites restent explicites. Un HEAD ou des empreintes ne sont pas présentés comme permettant de reconstruire un état local non conservé.
- Le point 4 du parcours par nom prévoit la présentation de cette sélection et le contrôle de cohérence avant la demande d'accord du point 5.

Cette fiche est une consolidation documentaire supplémentaire explicitement autorisée ; elle ne modifie pas le texte de méthode approuvé ni le résultat du test antérieur.

## Vérifications et preuves

Contrôles effectués par Captain le 2026-10-25 ; les sorties sont rapportées ici, pas présentées comme un journal brut embarqué :

| Contrôle ou méthode | Résultat et portée |
|---|---|
| Comparaison intégrale par Node.js entre la méthodologie courante et `git show HEAD:docs/testing-methodology.md`, après insertion du texte approuvé avant la convention par nom et remplacement exact de son point 4 | PASS, code 0 : uniquement les deux changements autorisés ; ne démontre pas le comportement futur d'un agent. |
| `git diff -- docs/testing-methodology.md` et relecture des deux blocs | Diff limité à l'ajout approuvé et au remplacement du point 4 ; commande code 0. |
| `git diff --check -- docs/testing-methodology.md` | PASS, code 0. |
| Diagnostics VS Code sur la méthodologie | Aucun diagnostic signalé ; outil sans code de sortie de commande. |
| Recherche ciblée `Quiz\|OpenSearch` dans la méthodologie, fichiers ignorés inclus | Aucun résultat ; contrôle de ce seul fichier, pas preuve d'absence dans tout le dépôt. |
| Empreintes SHA-256 des règles, du suivi de l'adaptation, du manifeste de son archive et de l'index source avant/après correction | Identiques aux références ci-dessous ; comparaison exécutée, code 0. |
| `sha256sum --check --status ARCHIVE-SHA256SUMS` depuis l'archive existante | Code 0 ; contrôle d'intégrité seulement, sans réexécution du test. |
| `git diff --cached --name-only` | Sortie vide, code 0 : aucun chemin stagé au contrôle. |

Contrôles propres à la création de cette fiche : la première commande composite du terminal a retourné le code 1 sans sortie exploitable ; elle est non concluante et n'est pas comptée comme validation réussie. Une reformulation avec `node -e` a ensuite vérifié les cibles des liens Markdown, recalculé les quatre empreintes ci-dessous et vérifié le statut « À valider » : code 0, sortie `PASS: liens, quatre empreintes protegees et statut`. `git diff --check -- docs/testing-methodology.md docs/steps/DOC-SELECTION-ARCHIVE.md` a retourné le code 0 ; les diagnostics VS Code de la fiche ne signalent aucune erreur. Ces contrôles statiques ne sont ni une nouvelle exécution du test ni une revue indépendante.

Références de préservation, chemins relatifs à la racine active ; elles identifient des états contrôlés et ne permettent pas de les reconstruire :

```text
80adb18b8e773fded3134861cb0db9824c9b39a61dd756bee8fa17ba4c74c5b8  docs/development-rules.md
9e00d783a4ed6bb1d8742d036470aafc14ab9c4386342d6784231f695982c750  tests/accord-implementation-documentaire/README.md
0cfd3ed672e493234df53c7ba151412beca8b5cb8c8702656a645b87cc5defbc  tests/accord-implementation-documentaire/executions/001/ARCHIVE-SHA256SUMS
173df5e8d9007d14f6e1b5e1046cfe26abf33205c07b8b177cc79b5efe81a3aa  .git/index
```

Validation manuelle fonctionnelle : **Sans objet**, car l'ajout porte sur un texte procédural sans résultat fonctionnel à manipuler. Aucun test ni invocation de Captain sous test n'a été relancé. Cette absence de validation fonctionnelle ne remplace pas l'accord d'implémentation, acquis explicitement.

## Revue de clôture

### Round 1/2

- Auteur : Control Tower, invocation réelle de revue documentaire en lecture seule.
- decision: NEED_CLARIFICATION
- Portée : texte courant de la méthodologie, règles locales, contrat et bilan proposé ; aucune commande, écriture, délégation ou réexécution du scénario par le relecteur.
- Constat : contenu cohérent et conforme à la correction proposée. Blocage : la conversation seule ne consolide pas durablement les décisions, contrôles et limites exigés avant clôture.
- Clarification obtenue : autorisation explicite de la présente fiche. La trace manquante y est consolidée ; sa suffisance reste à examiner au round 2.
- Limite de preuve : les contrôles, différences et empreintes de Captain sont rapportés au relecteur, non réexécutés indépendamment.

### Round 2/2

- Auteur : Control Tower, avis reçu le 2026-10-25 sur le même point de revue, sans reprise.
- decision: ACCEPT
- Portée : revue documentaire de la consolidation et de son aptitude à soutenir une demande distincte de validation du bilan sur résumé. Le texte de méthode accepté n'a pas été réexaminé à ce round.
- Résolution du round 1 : blocage levé ; l'emplacement est autorisé et la fiche conserve les décisions, sources, portée, résultats rapportés, limites et travaux restants. Aucun autre blocage ni suggestion supplémentaire.
- Éléments lus : présente fiche, règles de développement, contrat et modèle local de fiche d'étape. Aucune commande, écriture, délégation ni exécution de test par Control Tower ; les contrôles de Captain restent rapportés, non vérifiés indépendamment.
- Suite permise par l'avis : consigner l'avis et les contrôles de fiche, puis demander l'accord utilisateur sur le bilan. La présente consignation postérieure et ses contrôles ne sont pas présentés comme déjà examinés par Control Tower. L'avis ne valide pas le bilan à la place de l'utilisateur.

## Bilan validé

- Trace durable retenue : les deux changements approuvés dans la méthodologie et cette fiche de décisions, vérifications, revue et limites.
- Validation utilisateur de la réalisation : **acquise**, par le message explicite cité ci-dessus, dans la seule portée de la correction présentée et vérifiée.
- Validation utilisateur du bilan de clôture de cet ajout : **acquise le 2026-10-25**, par le message explicite « Je valide le bilan de clôture de ce seul ajout documentaire sur le résumé présenté, avec les limites documentées. » L'accord porte uniquement sur le résumé présenté de cette correction et de sa trace durable, avec les limites ci-dessous. Aucune lecture intégrale n'est attribuée à l'utilisateur ; l'approbation de la réalisation n'est pas redemandée. Aucun staging ni commit n'est autorisé.
- Limites : vérifications documentaires seulement ; pas de preuve comportementale nouvelle, pas de reconstruction de l'état testé, pas de validation générale du dispositif. Les contrôles existants sont réutilisés dans leur portée inchangée.
- Travaux restants : aucun dans la portée de cet ajout clôturé. Les deux rounds du point de revue sont consommés et le point est résolu par l'avis reçu. La clôture antérieure de l'adaptation reste acquise.

## Git

Aucun staging ni commit autorisé ou effectué pour cet ajout. Aucun message ou ensemble de chemins de commit n'est soumis par cette fiche. Ni la création de cette trace ni la validation reçue de son bilan ne valent autorisation Git.