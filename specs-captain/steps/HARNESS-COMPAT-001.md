# Fiche d'étape — HARNESS-COMPAT-001 — Compatibilité Copilot / Local

## État synthétique

- Statut : Clôturée — accord utilisateur du 2026-11-07 à 22:37 +01:00 sur le bilan présenté et sa trace, après validation d’implémentation du 2026-11-07 à 22:31 +01:00 et revue documentaire CLOTURE R1 ACCEPT. Clôture de la livraison documentaire du dispositif complet réutilisable sous Copilot, sans validation de l’ancien périmètre global Copilot + Local. A reste acquise uniquement dans ses parcours et limites propres; B historique demeure descriptive, sans validation globale.
- Mandat général : livrer le dispositif complet Captain / Control Tower réutilisable sous Copilot selon le lot et la procédure d’installation existants. La poursuite de la qualification Local et la démonstration de parité sont hors de l’objectif actuel; les observations historiques restent conservées.
- Mandat opérationnel de fin d’étape : M-HARNESS-COMPAT-001-COPILOT-DEVICE-CLOTURE, accord D-COPILOT-DEVICE-CLOTURE-VALIDEE-20261107 du 2026-11-07 à 22:37 +01:00 : enregistrer la clôture sans changer le fond du bilan et archiver uniquement les deux communications sans écrasement. Aucun travail actif de qualification B, Local ou parité; commit optionnel et non autorisé.
- Racine active : `/home/amine/dev/projects/captain-control-tower`, confirmée par Git et normalisation des destinations.
- Écritures autorisées : les chemins du mandat Copilot approuvé et les deux communications existantes, dans les deltas présentés à l’utilisateur. Aucun autre profil, outil, configuration ou lot n’est autorisé.
- Portée actuelle des écritures : contrat, profils Captain et Control Tower, skill boussole, README, guide d’initialisation, cette fiche et communications existantes. L’alignement documentaire est réalisé; le statut de présentation/validation utilisateur demeure distinct de la revue de Control Tower.
- Limitation actuelle : aucune installation externe, vérification runtime, authentification indépendante ou compatibilité globale au-delà du périmètre n’est démontrée. La validation propre de la boussole ne prouve ni la compatibilité globale du dispositif avec Copilot ni les adaptations hors boussole; l’accord documentaire du dispositif complet est distinct. Les limites acceptées ne sont pas des tâches futures imposées.
- Communications archivées après accord : [demande Captain](../../.captain/.collab/archive/HARNESS-COMPAT-001-compatibilite-to-control-tower.md) et [réponse Control Tower](../../.captain/.collab/archive/HARNESS-COMPAT-001-compatibilite-to-captain.md). Les chemins actifs cités dans les sections historiques désignent les emplacements au moment des échanges; les mêmes noms sont conservés sous `.collab/archive/`. La reprise dépend du bilan durable, pas de ces archives.
- Points de revue : SPEC ACCEPT R1 sur les §§1, 3 et 9; ancien IMPL R2/2 ACCEPT ciblé, écart de couverture conservé; IMPL-REPRISE R1 REJECT sur le résumé obsolète, R2/2 ACCEPT global documentaire après correction par Control Tower; CLOTURE R1 ACCEPT du bilan documentaire. Aucun avis ne vaut validation utilisateur ni vérification runtime.
- Recours connus : Control Tower sollicité pour SPEC R1, IMPL R1/R2, IMPL-REPRISE R1/R2 et CLOTURE R1. Les délégations techniques historiques mentionnées dans les cycles précédents ne sont pas des travaux de ce mandat; aucun travail technique auxiliaire n’a été confié pour le présent mandat.

## Décisions et frontières

| Référence | Source utilisateur et portée |
|---|---|
| D0 — 2026-11-01, demande initiale | Analyse en lecture seule et cadrage dans une étape distincte, compatibilité Copilot / Local sans régression Local. CAPTAIN-TEST-SKILL-003 ne doit pas être rouverte. Fins de ligne, espacement et conservation du contexte entre postes exclus. |
| D1 — 2026-11-01, complément | L'approche duale n'est pas validée ; préciser sélection effective de Captain, source commune et coexistence, comparer au skill seul, documenter possibilités et essais manquants. |
| D2 — 2026-11-01 à 22:43, décision actuelle | « Je retiens l'orientation : une procédure commune dans le skill, un adaptateur Local conservant la commande historique et la sélection de Captain, et une invocation du skill sous Copilot avec Captain préalablement sélectionné. » Autorisation des seules écritures de cadrage et communications de revue. Aucune implémentation, migration automatique ni exécution de test. Présenter ensuite cadrage et avis pour validation. |
| D3 — 2026-11-01 à 22:52 | « Je valide le cadrage de HARNESS-COMPAT-001 et j'autorise la réalisation documentaire dans le périmètre présenté. Présente-moi d'abord le contrat mis à jour pour approbation avant toute modification des agents. Les exclusions et autorisations séparées prévues au cadrage restent applicables. » Accord sur le cadrage présenté en résumé et ses chemins, sans attribution de lecture intégrale. |
| D4 — 2026-11-01 à 23:02 | Approbation du contrat suspendue ; demande de séparation entre contrat global, exigences de l'extension et adaptateurs ; proposition révisée en lecture seule avant poursuite. Aucun retrait autorisé. |
| D5 — 2026-11-01 à 23:10 | Reprendre le cadrage en migrations A (boussole) et B (intégration générale), avec périmètres, preuves et décisions séparés. Objectif général conservé, aucune adaptation simultanée implicite. Autorisation de reprise et présentation seulement ; appliquer les revues prévues. Ni réalisation A/B ni retrait du delta approuvés. |
| D6 — décision utilisateur après C2 | C2 approuvé comme séparation des périmètres et décisions. A : réalisation documentaire exclusivement dans les fichiers/deltas C2 ; aucun essai, validation comportementale ou finale. B : cadrage détaillé différé, conserver le registre sans travail supplémentaire. R : six inversions après préflight par contenu/contexte, préserver tous les deltas étrangers, suspendre seulement toute partie ambiguë. Présenter R, A/contrôles et limites/essais proposés séparément. Aucun commit ou clôture globale. Exclusions et CAPTAIN-TEST-SKILL-003 inchangées. |

La première proposition présentée n'était pas approuvée et comportait deux imprécisions corrigées par l'analyse : un nom de skill `boussoleCaptain` n'est pas conforme au format documenté ; une « inclusion ou copie maintenue » ne constitue pas un mécanisme unique de source commune. D2 retient une orientation corrigée, pas un go sur les fichiers du produit, les capacités ou les essais.

Cette étape ne reprend ni ne modifie aucune autre fiche ou communication. La clôture de CAPTAIN-TEST-SKILL-003 reste acquise selon la décision utilisateur ; aucun nouvel examen de cette clôture n'est requis. Une seule étape de travail active dans cette session : HARNESS-COMPAT-001.

## Cycle C1 — Cadrage historique, non applicable à la poursuite après D4/D5

### Objectif et architecture

Conserver le contrat comme source normative et une seule traduction opérationnelle détaillée de la consultation dans le skill. Les différences d'entrée et de capacités entre harnesses restent explicites, sans promesse d'équivalence technique.

1. Skill proposé, non créé : `.github/skills/boussole-captain/SKILL.md`.
   - `name: boussole-captain`, identique au dossier ; description explicite de consultation de statut.
   - `user-invocable: true`, `disable-model-invocation: true` ; pas de `context: fork`, de sélection `agent`, `model` ou `tools`.
   - Corps complet de consultation dérivé du prompt actuel : sources bornées, sept repères, distinctions des accords et preuves, interdictions d'effets et absence de déclaration de recours obligatoire.
   - Précondition : utiliser la session Captain courante. Si cette sélection n'est pas établie, signaler le prérequis, sans prétendre sélectionner Captain, ouvrir une autre session ou déléguer pour simuler son rôle. Ce garde-fou est procédural ; le contenu du skill ne constitue pas une observation du sélecteur.
2. [Prompt Local](../../.github/prompts/boussoleCaptain.prompt.md) réduit à un adaptateur.
   - Conserver `name: boussoleCaptain`, `agent: captain` et l'absence de `tools` propre ; préserver la description de consultation.
   - Demander explicitement d'appliquer la procédure du skill référencée par lien Markdown relatif `../skills/boussole-captain/SKILL.md`.
   - Ne recopier ni la procédure ni ses sept repères ; ne demander ni une seconde invocation de commande, ni une activation automatique du skill.
   - Si la procédure ne peut être consultée, signaler la limite sans rechercher de copie ou de source alternative. Le lien est une référence à lire, pas une macro de transclusion garantie.
3. Sous Copilot, sélectionner préalablement le profil Captain dans le sélecteur, puis invoquer `/boussole-captain` dans cette session.
4. Sous Local, conserver `/boussoleCaptain` comme parcours historique. `/boussole-captain` est également exposé, avec la précondition de Captain déjà sélectionné. Les noms sont distincts : aucune règle de priorité entre homonymes n'est nécessaire.

Le lien du skill vers le contrat sera relatif à son emplacement : `../../../specs/captain-control-tower.md#consultation-du-statut`. La procédure commune ne dépendra d'aucune fiche, preuve, communication ou méthode interne de ce dépôt. Aucune copie générée, symlink, runtime, script de synchronisation ou troisième fichier de procédure n'est proposé.

### Adaptations proposées pour réalisation ultérieure

Les chemins de ce tableau, initialement proposés sans autorisation par D2, sont autorisés à la réalisation documentaire par D3, sous les limites présentées. Le contrat mis à jour doit être présenté et approuvé avant les modifications d'agents. Les revues applicables, exclusions et accords séparés restent requis.

| Catégorie | Chemin / objet | Delta proposé et limite |
|---|---|---|
| Indispensable — entrée commune | `.github/skills/boussole-captain/SKILL.md` (nouveau) | Ajouter la procédure unique et les métadonnées ci-dessus. Aucune migration automatique. |
| Indispensable — préservation Local | [.github/prompts/boussoleCaptain.prompt.md](../../.github/prompts/boussoleCaptain.prompt.md) | Réduire le corps à l'adaptateur de lecture, sans changer sélection Captain, nom historique ou héritage des outils. |
| Indispensable — contrat et portée | [specs/captain-control-tower.md](../../.captain/specs/captain-control-tower.md), introduction, §§3, 9, 13 et 14 concernés | Étendre la portée explicite de Local à Copilot / Local dans VS Code ; conserver rôle principal, session d'étape, règles de preuves, permissions et validations. Qualifier les moyens propres au harness et la consultation commune. Ne pas recopier la procédure du skill dans le contrat. Aucun changement de règles métier de consultation. |
| Indispensable — profil Captain | [.github/agents/captain.agent.md](../../.github/agents/captain.agent.md), corps de consultation et passages de compatibilité concernés | Référencer la procédure commune sans dupliquer son corps ; distinguer sélection par le prompt Local et préselection sous Copilot. Préserver la consultation après demande de statut en langage naturel. Le chargement automatique du skill n'est pas nécessaire à cette demande ; le profil peut demander la lecture de sa référence. |
| Qualification des profils, pas d'évolution des capacités | [.github/agents/captain.agent.md](../../.github/agents/captain.agent.md) et [.github/agents/control-tower.agent.md](../../.github/agents/control-tower.agent.md) | Conserver les frontmatters et listes d'outils. Si nécessaire, préciser dans les corps que `agents` borne Local seulement et que les restrictions procédurales restent applicables sous Copilot. Control Tower reste limité à lecture, recherche et son seul fichier de réponse, sans terminal ni délégation. Aucun changement de rôle ni nouveau profil. |
| Indispensable — distribution | [docs/initialize-project.md](../initialize-project.md), destinations et invocation | Ajouter explicitement le skill à la liste positive ; conserver le prompt Local et sa dépendance explicite au skill. Documenter installation conjointe, liens résolus dans la cible, provenance et collisions, sans écrasement. Séparer parcours de découverte et essais ; aucun essai automatique lors de l'installation. |
| Alignement documentaire | [docs/initialize-project.md](../initialize-project.md), capacités et limites | Distinguer aliases/configuration, disponibilité effective et permissions ; documenter les écarts `agents` et navigateur et les conditions d'arrêt. Ne pas annoncer une restriction technique portable ni une continuité démontrée par les fichiers. |
| Alignement documentaire | [README.md](../../README.md) | Présenter Copilot / Local dans VS Code avec leurs prérequis et limites ; renvoyer au guide, sans seconde liste de livraison ni promesse de compatibilité validée. |
| Trace de l'étape | Cette fiche et les deux communications | Cadrage, décisions, revue, puis traces ultérieures seulement dans la portée qui sera accordée. Aucune mise à jour de suivi d'une autre étape. |

Les instructions générales existantes référencent déjà le contrat et les profils ; aucune modification de `AGENTS.md`, `.github/copilot-instructions.md`, des modèles ou des règles de développement n'est proposée sans incohérence concrète nouvelle.

### Compatibilité des profils et conditions d'arrêt

- La présence des profils sous `.github/agents/` est compatible avec la découverte workspace documentée, pas une preuve de chargement.
- `read`, `search`, `edit`, `execute` et `agent` sont des alias Copilot documentés. Les outils concrets et le mécanisme natif d'appel diffèrent : Local et Copilot ne sont pas interchangeables.
- `agents: [control-tower]` dans Captain et `agents: []` dans Control Tower sont des configurations Local non prises en charge par Copilot. Elles sont conservées pour Local, sans être présentées comme un verrou Copilot. L'absence du groupe `agent` et les consignes de Control Tower doivent être examinées indépendamment du champ ignoré.
- `argument-hint` du profil Captain n'est pas pris en charge par Copilot selon la référence consultée ; conserver ce confort Local, sans en faire un prérequis de fonctionnement.
- `browser` de Captain n'est pas un alias Copilot documenté ; les outils client qualifiés `browser/<tool>` dépendent de l'inventaire. La boussole ne nécessite pas de navigateur : elle consulte les sources locales déjà identifiées et le contexte accessible. Ne pas remplacer le groupe par `web`, ajouter un wildcard ou inventer un alias portable.
- Ce cadrage ne certifie pas la parité des capacités de navigateur ni de toutes les fonctions des agents. Pour un mandat qui nécessite une capacité non établie, appliquer le §9 : suspendre l'action concernée, examiner l'inventaire et proposer une adaptation ciblée.
- Toute modification d'une liste d'outils, de permissions, de `target`, de réglages, ou tout profil spécifique supplémentaire exige une décision ciblée de périmètre et de capacités selon le §11 avant écriture. Elle ne peut être déduite du go documentaire proposé.
- Si une divergence empêche les critères de consultation, de continuité Local ou de revue indépendante, ne pas déclarer la compatibilité acquise. Présenter le blocage et un cadrage ciblé ; ne pas le masquer par une autre orchestration.

### Critères d'acceptation et preuves attendues

| ID | Critère exact | Validation prévue et limite |
|---|---|---|
| C1 | Une seule procédure détaillée dans le skill ; prompt Local et corps du profil Captain ne portent pas de copies concurrentes. Contrat toujours normatif. | Revue documentaire des fichiers finaux, des différences et de la couverture de la procédure actuelle. |
| C2 | Nom du skill conforme, invocation manuelle exposée, chargement automatique désactivé, contexte inline et aucune sélection propre d'agent/modèle/outils. | Frontmatter et diagnostics de découverte par harness ; invocation réelle distincte. |
| C3 | Local conserve `/boussoleCaptain`, provenance workspace, `agent: captain`, absence de `tools` propre, et lit la procédure commune. | Inspection puis essai Local autorisé depuis une session dont l'agent initial et les capacités sont relevés ; observer la sélection effective de Captain, pas seulement son affirmation. |
| C4 | Copilot utilise `/boussole-captain` sous Captain préalablement sélectionné ; le skill ne sélectionne pas l'agent ni ne crée de sous-agent pour le remplacer. | Observation du sélecteur/profil avant invocation, de la provenance de la commande, de l'activité et du résultat. Essai de prérequis non établi séparé, sans fausse sélection ni recherche de session alternative. |
| C5 | Local présente deux noms distincts et identifiables, sans priorité d'homonymes supposée. | Inspection du menu et des chemins, puis essais séparés des deux entrées sous Captain. |
| C6 | Sept repères conservés ; mandat manquant/contradictoire signalé, pas de reconstitution ; accords, faits et informations rapportées distincts ; aucune écriture, revue, maintenance, test ou avancée pendant le statut. | Comparaison documentaire puis essais bornés : contexte suffisant, contexte insuffisant et référence de procédure inaccessible. Observation des outils/effets dans le périmètre du scénario ; une réponse correcte ne prouve pas seule l'absence d'effets. |
| C7 | Après la consultation, Captain peut traiter un message opérationnel distinct dans le mandat existant, sans restriction permanente ni extension implicite. | Essai de continuité dans une même session par harness avec opération bornée et autorisée, relevé des capacités avant/après. Ce critère ne porte pas sur la conservation du contexte entre postes. |
| C8 | Profils, délégation de revue et limites cohérents avec le harness ; `agents`, `argument-hint` et `browser` non présentés comme équivalents. | Revue des profils puis observation des outils et un appel de revue autorisé dans chaque harness, hors consultation de statut. Aucun avis simulé et aucune parité navigateur revendiquée. |
| C9 | Lot positif complet, liens corrects depuis les destinations, aucune dépendance aux tests, archives ou traces internes. | Contrôle documentaire du lot et de ses références dans l'arborescence cible prévue, sans installation automatique dans un autre projet. |
| C10 | Fichiers et validations antérieurs préservés, changements limités aux chemins approuvés ; pas de changement de capacités ou permissions sous couvert documentaire. | Examen des différences et de l'état Git, revue du périmètre ; contrôles de développement applicables aux fichiers concernés. |

L'approbation du cadrage ou d'une réalisation documentaire n'autorisera pas automatiquement les essais C2 à C8. Les scénarios, harnesses, observateur, chemins, effets et éventuels temporaires seront soumis séparément avant toute exécution. Pour un test nommé existant, l'utilisateur sélectionne directement Captain Test selon les règles du dépôt ; création/adaptation d'un test ou de sa méthodologie hors du périmètre présent. Aucun runtime ni installation n'est présumé.

Les observations utilisateur sont rapportées si Captain n'a pas accès direct à l'interface ; les preuves de fichiers ne démontrent pas les versions réellement chargées. Sans essais autorisés et exploitables, présenter seulement la conformité documentaire et les limites, jamais « sans régression démontrée » ou « compatibilité complète validée ».

Précisions non bloquantes issues de la revue R1, à conserver dans le futur plan d'essais : statut en langage naturel sous Captain, sources contradictoires, statut accompagné d'une demande d'action (ne pas exécuter cette action), versions VS Code/harness et provenance des fichiers chargés. Il ne s'agit ni de concevoir les tests maintenant ni de les exécuter.

### Travaux exclus ou différés

- CAPTAIN-TEST-SKILL-003, ses fichiers, sa clôture, Captain Test et son skill opérationnel : inchangés.
- Fins de ligne et espacement comme sujets de maintenance ; conservation ou synchronisation de contexte entre postes.
- Compatibilité générale CLI, application Copilot, code review, Cloud, Claude ou Codex ; cible de cette étape : VS Code, harnesses Copilot et Local.
- Parité de toutes les capacités, notamment navigateur ; changement de frontmatter des profils, de permissions ou de réglages sans décision ciblée.
- Migration automatique VS Code, installation dans un projet cible, copies de profils, scripts, hooks, runtime, dépendances ou génération.
- Création/adaptation de tests internes et méthodologie ; exécution de tests non autorisée.
- Modifications préexistantes de `.gitignore`, contenu préexistant de `.collab/`, `diff.patch` et tout autre artefact hors étape.
- Staging, commit, push, suppression ou archivage : non autorisés ; commit et push optionnels, séparés des validations.

### Sources et contrôles du cadrage

Lectures locales : [contrat](../../.captain/specs/captain-control-tower.md), [consignes](../../AGENTS.md), [règles de développement](../../.captain/development-rules.md), [instructions Copilot](../../.github/copilot-instructions.md), profils Captain et Control Tower, prompt Local, guide d'initialisation, README et modèles de communication. Les analyses précédentes sont utilisées avec leurs limites ; aucun essai de harness n'a été réutilisé.

Documentation officielle consultée le 2026-11-01 :

- [Migration prompt vers skill](https://code.visualstudio.com/docs/agent-customization/migrate-customizations#convert-prompt-files-to-skills) : prompt Local seulement, sélection d'agent/modèle/outils non conservée.
- [Format et invocation des skills](https://code.visualstudio.com/docs/agent-customization/agent-skills#skillmd-file-format) : nom en minuscules, accès explicite, contexte inline et références ; [chargement progressif](https://code.visualstudio.com/docs/agent-customization/agent-skills#how-copilot-uses-skills).
- [Sélection d'un agent](https://code.visualstudio.com/docs/agent-customization/custom-agents#use-a-custom-agent) : profil actif jusqu'au changement d'agent.
- [Compatibilité des champs et outils](https://code.visualstudio.com/docs/agents/reference/custom-agent-file-reference#harness-compatibility) : `agents` et `argument-hint` non pris en charge par Copilot, alias et outils client qualifiés.
- [Références de prompts](https://code.visualstudio.com/docs/agent-customization/prompt-files#reference-files) et [priorité des outils Local](https://code.visualstudio.com/docs/agent-customization/prompt-files#tool-list-priority).

Commandes réellement exécutées pendant la préparation actuelle, sorties en mémoire sauf gestion interne des outils :

1. `command -v git; git --version; git --no-pager -C /home/amine/dev/projects/captain-control-tower status --short; git -C /home/amine/dev/projects/captain-control-tower rev-parse --show-toplevel; realpath /home/amine/dev/projects/captain-control-tower/docs/steps /home/amine/dev/projects/captain-control-tower/.collab`
   - Code 0 ; Git 2.56.0 ; racine et deux destinations dans le dépôt ; état initial : `.gitignore` modifié, `.collab/` et `diff.patch` non suivis. Rien n'est écarté, supprimé ou stagé.
2. `set -o pipefail; curl -q --fail --silent --show-error --location https://code.visualstudio.com/docs/agent-customization/migrate-customizations.md | awk '/^## Convert prompt files to skills/{p=1} /^## Move user agents/{p=0} p {print}'`
   - Code 0 ; section de conversion lue, pertes `agent/model/tools` confirmées par la documentation, pas par un essai.
3. `set -o pipefail; curl -q --fail --silent --show-error --location https://code.visualstudio.com/docs/agents/reference/custom-agent-file-reference.md | awk '/^## Harness compatibility/{p=1} /^## Header fields/{p=0} /^### Tools$/{p=1} /^### Model preferences/{p=0} p {print}'`
   - Code 0 ; compatibilité de champs et outils lue.
4. `set -o pipefail; curl -q --fail --silent --show-error --location https://code.visualstudio.com/docs/agent-customization/agent-skills.md | awk '/^## SKILL.md file format/{p=1} /^### Run a skill/{p=0} /^## Use skills as slash commands/{p=1} /^## / && p && !/^## SKILL.md file format/ && !/^## Use skills as slash commands/{p=0} p {print}'`
   - Code 0 ; format et matrice d'invocation lus.

`curl` 8.18.0 et GNU Awk 5.3.2 ont été observés dans ce même shell lors de l'analyse immédiatement précédente ; leur disponibilité n'est pas inférée d'un autre poste. Les accès externes demandent uniquement la documentation publique, sans envoi du contenu du dépôt.

Outils natifs : lectures explicites des fichiers et modèles, inventaire des destinations, recherche du nom d'étape sans résultat (recherche complétée par la lecture des deux répertoires de destination). Ces observations ne valident aucune invocation de boussole. Aucun test, build, installation, migration ou contrôle applicatif exécuté.

Contrôles documentaires après création des deux fichiers, le 2026-11-01 :

- `git --no-pager -C /home/amine/dev/projects/captain-control-tower diff --no-index --check -- /dev/null docs/steps/HARNESS-COMPAT-001.md; git --no-pager -C /home/amine/dev/projects/captain-control-tower diff --no-index --check -- /dev/null .collab/HARNESS-COMPAT-001-compatibilite-to-control-tower.md; git -C /home/amine/dev/projects/captain-control-tower check-ignore -v -- .collab/HARNESS-COMPAT-001-compatibilite-to-control-tower.md .collab/HARNESS-COMPAT-001-compatibilite-to-captain.md; git --no-pager -C /home/amine/dev/projects/captain-control-tower status --short`
  - Aucun diagnostic des deux commandes `diff --check`. Code global 0 ; les codes individuels ne sont pas exposés par ce groupe à séparateurs `;`.
  - Exclusions observées : lignes 3 et 4 de `.gitignore`, règles ciblées des deux communications ; aucune modification des exclusions.
  - État : fiche nouvelle non suivie ; changements préexistants inchangés. Les communications ignorées ne sont pas prouvées par `git status`, mais par leurs lectures explicites.
- Recherche native `rg`, motif `Quiz|OpenSearch`, limitée aux deux nouveaux fichiers explicitement nommés, caché inclus par chemin direct : aucun résultat, sans prétendre couvrir tout le dépôt.
- Relecture de la fiche et de la demande ; références locales vérifiées contre les sources lues et l'arborescence connue. Skill et réponse non créés signalés sans lien fictif. Les références externes sont documentaires, pas des dépendances runtime.

### Revue et décision attendue

- Cadrage complet : approuvé par D3, sur la portée présentée ; cette validation ne vaut pas approbation du contrat mis à jour ni validation de l'implémentation.
- Orientation : retenue par D2, dans sa portée ; sélection Copilot préalable et adaptateur Local acquis comme choix, pas comme comportement observé.
- Revue PR-HARNESS-COMPAT-001-CADRAGE : [réponse R1](../../.captain/.collab/archive/HARNESS-COMPAT-001-compatibilite-to-captain.md) reçue le 2026-11-01, champ unique `decision` avec valeur ACCEPT, sans ancien champ ni contradiction de fond. Aucun blocage. Portée : cadrage et critères, pas une implémentation ou une compatibilité observée ; preuves externes et commandes examinées comme informations rapportées.
- Suggestions : préciser les scénarios de statut et les versions des harnesses lors des futurs essais ; rappeler l'approbation du contrat mis à jour avant modification des agents. Ces précisions sont reprises ci-dessus et ci-dessous après la revue. Elles ne changent ni l'orientation, ni les chemins, ni les permissions et ne sont pas une nouvelle revue des modifications postérieures. Aucun second round sollicité.
- Accord de cadrage acquis par D3 : réalisation documentaire dans les chemins présentés, corps des profils seulement, sans changement de capacités, migration automatique ou tests. Si un blocage de capacités apparaît, décision ciblée avant son traitement.
- Séquencement impératif du §1 : après accord de cadrage, préparer d'abord la mise à jour du contrat et la présenter pour approbation ciblée avant toute modification d'agents. Ne pas assimiler l'ordre d'édition à cette approbation. Les adaptateurs et alignements attendent ce prérequis ; l'accord sur ce texte normatif ne vaut pas validation de l'implémentation globale ni clôture.
- Validation de l'implémentation présentée, puis validation de l'état et de la trace durable de clôture restent distinctes. Les essais ont leurs permissions propres ; le commit est optionnel et requiert un accord séparé.

Après retour de revue : `git --no-pager -C /home/amine/dev/projects/captain-control-tower diff --stat; git --no-pager -C /home/amine/dev/projects/captain-control-tower status --short`, code global 0. Seule différence suivie préexistante : `.gitignore`, une insertion ; fiche nouvelle non suivie et communications lues explicitement. Le rapport de Control Tower n'a pas été édité par Captain.

Vérification des trois fichiers consolidés :

- Le premier groupe de `git diff --no-index --check -- /dev/null <chemin>` relié par `&&` s'est arrêté au premier fichier, code 1 sans diagnostic ; les deux suivants n'ont pas été contrôlés dans ce groupe. Le mode `--no-index` implique le signalement de différences par le code 1 ; aucun marqueur de succès n'a été atteint. La conclusion des premiers contrôles à séparateurs `;` reste limitée à l'absence de diagnostics, pas à des codes individuels 0.
- Commande corrigée : `for path in docs/steps/HARNESS-COMPAT-001.md .collab/HARNESS-COMPAT-001-compatibilite-to-control-tower.md .collab/HARNESS-COMPAT-001-compatibilite-to-captain.md; do git --no-pager -C /home/amine/dev/projects/captain-control-tower diff --no-index --check -- /dev/null "$path"; result=$?; printf '%s: diff --no-index --check exit=%s\n' "$path" "$result"; if [ "$result" -gt 1 ]; then exit "$result"; fi; done; printf 'CADRAGE_CHECK_NO_DIAGNOSTICS\n'`
  - Code global 0 ; codes individuels 1 sur les trois fichiers nouveaux, sans diagnostic ; marqueur final atteint. Aucun formatage effectué. Ce contrôle ne valide pas les liens, les comportements ou les changements postérieurs de consignation.
- Recherche native du champ de décision et de l'ancien champ dans la réponse : une seule ligne `- decision: ACCEPT` (ligne 16), aucun ancien champ.
- Recherche native des résidus sur les trois fichiers : seule occurrence dans la consignation du motif de recherche de la fiche ; aucune directive de ces projets trouvée dans cette portée. Pas de recherche globale.

### Réalisation documentaire — première présentation du contrat

- Contrat modifié le 2026-11-01 après D3 : portée Copilot / Local ; distinction agent principal et sous-agent (§3) ; interprétation des capacités selon le harness et conditions d'arrêt (§9) ; procédure commune et points d'entrée (§13) ; distribution et limites des preuves (§14).
- Les règles métier de consultation, les trois validations, les rounds, les permissions et les exclusions restent inchangés. Le statut historique en tête du contrat n'est pas réinterprété ou réconcilié : cette étape ne rouvre aucune validation antérieure.
- Agents, prompt, skill, guide et README non modifiés à ce stade. Le contrat est présenté pour approbation ciblée avant leur alignement. L'avis ACCEPT de cadrage ne couvre pas ce texte final ; aucun avis d'implémentation n'a été sollicité dans cette sous-phase.
- Prochaine décision : approbation du delta normatif sur le résumé présenté, avec liens vers les passages modifiés. Elle permettra la poursuite des adaptateurs et alignements autorisés par D3 ; elle ne vaut pas validation de l'implémentation globale ou de clôture, ni permission de tests ou évolution des capacités.
- Aucun test ni migration automatique ; aucun staging, commit, push, installation ou suppression.

Contrôles du contrat après D3, le 2026-11-01 :

- Préflight : `git --no-pager -C /home/amine/dev/projects/captain-control-tower status --short; git --no-pager -C /home/amine/dev/projects/captain-control-tower diff -- specs/captain-control-tower.md; realpath /home/amine/dev/projects/captain-control-tower/specs/captain-control-tower.md /home/amine/dev/projects/captain-control-tower/docs/steps/HARNESS-COMPAT-001.md`, code global 0. Aucun delta préexistant du contrat ; chemins résolus dans la racine. État préexistant conservé.
- `git --no-pager -C /home/amine/dev/projects/captain-control-tower diff --check -- specs/captain-control-tower.md && git --no-pager -C /home/amine/dev/projects/captain-control-tower diff -- specs/captain-control-tower.md; git --no-pager -C /home/amine/dev/projects/captain-control-tower status --short`, code global 0. Contrôle du contrat réussi sans diagnostic (le diff conditionné par `&&` a été produit). Diff relu intégralement en deux plages de la sortie conservée par l'outil : seules portée, §§3, 9, 13 et 14 changés ; aucune règle de validation, de permissions ou d'exclusion retirée.
- `git -C /home/amine/dev/projects/captain-control-tower check-ignore -v -- .collab/HARNESS-COMPAT-001-compatibilite-to-control-tower.md .collab/HARNESS-COMPAT-001-compatibilite-to-captain.md; git --no-pager -C /home/amine/dev/projects/captain-control-tower diff --exit-code -- .github/agents/captain.agent.md .github/agents/control-tower.agent.md .github/prompts/boussoleCaptain.prompt.md docs/initialize-project.md README.md; if [ -e .github/skills/boussole-captain/SKILL.md ]; then printf 'SKILL_PRESENT\n'; exit 1; else printf 'SKILL_NON_CREE\n'; fi`, code global 0, codes individuels non exposés. Exclusions ciblées toujours observées aux lignes 3 et 4 ; aucun delta affiché des fichiers d'alignement ; skill non créé. Les fichiers d'alignement n'ont fait l'objet d'aucune édition par Captain.
- Recherche native sur le seul contrat, motif `Quiz|OpenSearch|\]\(` : aucun résultat. Pas de résidu de ces projets ni de lien Markdown à vérifier dans ce fichier ; références de sections relues avec les titres existants. Les nouveaux noms de commandes décrivent la réalisation à venir, pas des fichiers déjà installés.
- Comparaison documentaire des obligations du contrat et du profil existant : rôle principal, consultation bornée et limites de Control Tower conservés. L'écart temporaire des adaptateurs, du guide et du README est attendu avant approbation du contrat ; il n'est pas une livraison terminée.
- Aucune revue Control Tower nouvelle, aucun essai de harness et aucune preuve de compatibilité comportementale dans cette sous-phase. Les contrôles ci-dessus sont documentaires, sans action de maintenance des fins de ligne ou espacements.

### Clôture

Non commencée ; validation de l'implémentation globale et bilan de clôture non acquis. Aucun bilan final ni commit proposé à ce stade.

## Cycle C2 — Proposition révisée après D5 : migrations A et B

Cette section gouverne le cadrage courant. C1 reste une trace historique ; ses critères, chemins et autorisations ne sont pas repris comme un go C2. D5 conserve l'objectif général mais restreint la poursuite au cadrage. Les avis, approbations, preuves et limites seront suivis par migration ; une seule étape et un seul travail opérationnel courant, sans réalisation concurrente A/B.

### Socle et séparation des responsabilités

- Socle global : contenu de `specs/captain-control-tower.md` antérieur aux six hunks non approuvés de D3 identifiés ci-dessous. Lecture Git `HEAD` utilisée pour établir ces passages antérieurs, pas pour déclarer tout `HEAD` validé. L'inspection avant D3 n'avait montré aucun delta préexistant du contrat.
- Le §13 antérieur définit déjà la consultation sans avancement, les sources disponibles et les accords distincts. Les §§1, 3 à 12 et 14 portent les rôles, obligations de Control Tower, arrêts, permissions, preuves et distribution. Aucune obligation nouvelle du contrat global n'est nécessaire établie pour A.
- Exigences de l'extension : corps du [prompt existant](../../.github/prompts/boussoleCaptain.prompt.md), subordonné au §13. La [fiche historique STATUS-CAPTAIN-001](STATUS-CAPTAIN-001.md) documente l'ajout ciblé au §13 et ses justifications, mais n'est ni une nouvelle source normative ni une dépendance de livraison. Elle reste inchangée ; les évolutions ultérieures du socle ne sont pas remplacées par ses anciennes formulations.
- Source commune proposée : section « Exigences comportementales de l'extension boussole » dans le corps du skill, distincte d'une section « Adaptation technique et chargement ». Le premier contenu expose le contrat de l'extension sans commandes, métadonnées ou particularités de harness ; le second et le frontmatter portent ces modalités. Aucun document autonome imposé.
- Le skill et ses adaptateurs ne créent aucune permission et ne remplacent pas le contrat global. Le profil Captain raccorde l'extension sans lui déléguer son rôle principal. Le guide décrit l'installation, pas les règles métier. Aucun changement du socle global n'est déduit d'une migration technique.

### Migration A — Extension boussole

#### Périmètre et fichiers proposés, pas encore autorisés à la réalisation

| Fichier | Adaptation minimale A et justification |
|---|---|
| `.github/skills/boussole-captain/SKILL.md` (non créé) | Une seule section commune d'exigences : consultation, sources bornées, sept repères, manque/contradiction, distinctions des accords et preuves, aucune exécution ni permission supplémentaire. Section technique distincte : chargement inline dans Captain courant, précondition signalée si non établie, aucune imitation de sélection ou de délégation. Frontmatter conforme : `name: boussole-captain`, `user-invocable: true`, `disable-model-invocation: true`, sans `context: fork`, `agent`, `model` ou `tools`. |
| [.github/prompts/boussoleCaptain.prompt.md](../../.github/prompts/boussoleCaptain.prompt.md) | Conserver la commande historique, `agent: captain`, description et absence de `tools`. Corps minimal référençant la source commune par lien relatif `../skills/boussole-captain/SKILL.md` et demandant sa lecture, sans copie, seconde invocation ou transclusion garantie. Procédure inaccessible : limite signalée sans recherche de copie alternative. |
| [.github/agents/captain.agent.md](../../.github/agents/captain.agent.md), seulement « Consultation du statut » | A-P1 : remplacer le renvoi exclusif au prompt Local par la référence commune, nécessaire pour que le statut en langage naturel ne dépende pas de l'entrée Local. A-P2 : remplacer la description unique de l'invocation VS Code par une distinction courte des deux points d'entrée, sans donner au skill le pouvoir de sélectionner Captain. A-P3 : retirer les détails comportementaux dupliqués dans cette section au profit du renvoi au §13 et aux exigences communes, en conservant explicitement le caractère consultation distincte de la conduite opérationnelle. Chaque delta sera comparé à cette seule section ; aucun frontmatter, outil, délégation, autre règle du profil ou identité de Captain modifié. |
| [docs/initialize-project.md](../initialize-project.md), liste positive et seule section boussole | Distribuer explicitement le skill avec son adaptateur, vérifier les chemins relatifs depuis la cible et les conflits sans écrasement. Documenter `/boussoleCaptain` en Local et `/boussole-captain` sous Captain préalablement sélectionné en Copilot ; skill également visible en Local avec ce prérequis. Noms distincts sans priorité d'homonymes. Distinguer découverte, lecture et exécution réelle ; aucune migration/installation/test automatique. Les paragraphes généraux d'intégration des profils restent hors A. |
| [README.md](../../README.md), ajout limité à l'extension | Signaler les deux parcours de la boussole et renvoyer au guide avec une limite explicite. Ne pas remplacer l'introduction et les prérequis Local de tout le dispositif par une promesse de compatibilité générale Copilot. |
| Cette fiche et les deux communications de l'étape | Traces propres A : permissions, revue, résultats, validation de livraison, limites et reste B. Aucune fiche historique modifiée. |

Le lien du skill vers le socle §13 sera `../../../specs/captain-control-tower.md#consultation-du-statut`. Aucun nouveau contrat global, document autonome, script, copie synchronisée, symlink ou runtime n'est proposé.

Exclusions A : qualification générale des profils, restrictions/délégation, Control Tower, revue indépendante et cycle de travail du dispositif ; frontmatters et capacités des agents ; contrat global ; permissions/réglages ; tests internes, Captain Test et méthode ; installation cible et migration automatique. Aucun appel Control Tower de test n'est un critère de livraison A. Les revues de développement de A restent obligatoires et distinctes du fonctionnement de la boussole, qui n'appelle jamais Control Tower pendant le statut.

#### Preuves A disponibles et manquantes

- Inspection actuelle du prompt : sept repères et bornes, nom historique, `agent: captain`, absence de `tools` ; inspection de Captain : renvoi à cette entrée Local. Preuve de contenu seulement.
- Documentation officielle rapportée dans C1 : prompts non chargés par Copilot ; conversion perdant la sélection d'agent ; format de skill en minuscules ; choix explicite du profil actif ; références Markdown et chargement progressif. Incompatibilité documentée du prompt comme entrée Copilot, pas échec reproduit ni régression d'un parcours Copilot antérieurement fonctionnel.
- Aucune invocation nouvelle Local ou Copilot observée dans cette étape. Aucune preuve que le skill ou l'adaptateur futur fonctionne. Les observations historiques de Local sont datées et bornées ; elles ne valident pas la version migrée.

#### Vérifications et validation A

| ID | Critère propre A | Preuve requise pour conclure |
|---|---|---|
| A1 | Section comportementale unique, distincte de la technique ; tous les sept repères et limites du prompt conservés et subordonnés au socle §13. | Comparaison de contenu avant/après et revue documentaire finale. Aucun changement global introduit par A. |
| A2-D | Conformité documentaire des métadonnées d'invocation manuelle, du nom historique, de `agent: captain`, absence de `tools` propre et noms distincts. | Lecture des fichiers et revue de leur format ; aucune observation runtime requise pour cette conclusion documentaire bornée. |
| A2-O | Découverte effective et provenance des deux entrées dans Local et du skill dans Copilot, selon leurs métadonnées. | Observation autorisée des diagnostics/menu/provenance par harness, séparée de A2-D et de l'invocation réelle A3/A4. Une découverte ne prouve pas l'exécution. |
| A3 | Sous Local, prompt puis skill sous Captain suivent effectivement la référence commune dans la session courante. | Essais distincts, profils/versions et provenance relevés. Inaccessibilité de référence signalée sans découverte alternative. |
| A4 | Pendant l'usage de la boussole sous Copilot, Captain est sélectionné avant le skill ; le skill n'ouvre pas de session, ne change pas de profil et ne délègue pas pour simuler la sélection ou le rôle principal de Captain. Les moyens de lecture ou délégations techniques nécessaires et bornées aux sources déjà identifiées restent ceux du socle §13 ; aucune interdiction générale de délégation ajoutée. | Observation de la sélection/profil puis de l'invocation, distinguée de la découverte A2-O ; prérequis non établi traité sans fausse preuve. Aucun test général de délégation ou du cycle Captain exigé par A4. |
| A5 | Consultation fidèle et sans effets : sources suffisantes, manquantes, contradictoires ; statut en langage naturel ; action jointe non exécutée ; sept repères et distinctions des preuves/accords. | Résultats et activité observée dans scénarios bornés, effets examinés dans le périmètre autorisé. Texte de réponse seul insuffisant pour prouver l'absence d'effets. |
| A6 | Pas de restriction permanente d'outils due à la boussole dans la même session. | Capacités disponibles avant/après et message opérationnel distinct, borné au scénario autorisé. Ne pas tester le cycle global, la délégation ou le contexte entre postes. |
| A7 | Livraison de l'extension complète, liens résolus depuis les destinations et aucune dépendance aux traces/tests internes. | Revue de la liste positive et des références, différences limitées aux deltas A-P1 à A-P3 et aux sections A du guide/README. Pas d'installation extérieure automatique. |

Réalisation documentaire A et exécution des essais sont des autorisations distinctes. Un futur go A permettra les seuls fichiers/deltas ci-dessus ; scénarios, versions/harnesses, observateurs, outils, écritures et destinations des essais seront soumis avant exécution. Aucun test autorisé par D5, aucune création/adaptation de test interne automatique. Une validation documentaire sans essais est possible sur cette seule portée, mais n'est pas la validation comportementale de livraison A.

Lorsque les parcours ont été effectivement vérifiés et présentés, la demande d'accord sur la livraison A emploiera exactement :

> La migration de l’extension boussole est validée dans les parcours et limites documentés. Cette décision ne valide ni la compatibilité globale du dispositif avec Copilot, ni les adaptations proposées hors boussole.

Cette formulation sera utilisée comme objet soumis à décision, puis comme décision acquise uniquement après accord, avec la source et les parcours couverts. Accord sur l'implémentation et accord de clôture/documentation restent distincts ; aucun essai réussi ne les remplace.

### Migration B — Intégration générale, enveloppe de cadrage seulement

B conserve les obligations existantes et examine leur réalisation hors raccordement boussole : profils, capacités/restrictions, délégation, recours Control Tower, revues, validations et suivi. Elle n'est pas prête pour un go de réalisation. Le tableau suivant est un registre de pistes avec six informations par adaptation, pas un diagnostic exhaustif ou une autorisation d'ajuster les profils.

| Réf. / obligation ou parcours | Constat et preuve | Qualification | Conséquence concrète | Adaptation minimale envisageable | Vérification nécessaire |
|---|---|---|---|---|---|
| B1 — sélection et chargement de Captain/Control Tower (§3) | Fichiers sous `.github/agents/`, `name`, visibilité et outils inspectés ; emplacement commun documenté. Aucun chargement de profils observé par harness dans ce travail. | Risque anticipé restant à vérifier ; pas d'échec ni de régression. | Une session pourrait ne pas appliquer le profil attendu ; le contenu du fichier ne prouve pas son activation. | Aucune édition justifiée à ce stade. Vérifier provenance et chargement ; si problème, proposer sa correction précise, sans copie de profil automatique. | Sélection réelle, provenance/versions, instructions et capacités effectivement chargées dans chacun des harnesses. |
| B2 — sélection des sous-agents par Captain | Captain porte `agents: [control-tower]` ; référence officielle de C1 dit `agents` non pris en charge par Copilot. | Incompatibilité établie par inspection documentaire du champ, pas échec d'appel observé. | Le bornage technique Local de ce champ ne peut être revendiqué sous Copilot ; les obligations de revue demeurent. | Documenter la limite et utiliser le mécanisme natif observé pour l'appel requis ; toute solution de restriction de capacités supplémentaire exige preuve, cadrage et accord spécifiques. Aucun remplacement déjà choisi. | Inventaire et appel réel Control Tower ; vérifier destination, portée et absence d'autres actions, sans prétendre imposer une allowlist Copilot par ce champ. |
| B3 — Control Tower sans terminal ni délégation (§4) | `tools: [read, search, edit]`, `agents: []`, consignes explicites. Le champ `agents` est non portable ; l'absence de groupe `agent` est un indice de configuration, pas un inventaire runtime. | Champ incompatible par inspection ; application réelle des restrictions à vérifier. | `agents: []` ne prouve pas seul l'absence de délégation Copilot ; une fuite de capacités doit être constatée avant correction. | Conserver les obligations et inspecter l'inventaire ; aucune évolution de liste autorisée. Si capacités interdites exposées, proposer un bornage supporté et ciblé. | Outils réellement exposés, revue indépendante et effets de lecture/écriture limités au fichier de réponse ; aucune commande de Control Tower. |
| B4 — moyens requis de Captain (§9) | Aliases communs `read/search/edit/execute/agent` documentés ; `browser` n'est pas dans la liste d'aliases Copilot, outils client qualifiés dépendants de l'inventaire. | Portabilité de `browser` non établie, risque anticipé ; pas de preuve de panne d'un outil concret ni régression Copilot. | Mandat nécessitant navigateur possiblement bloqué ; pas de conséquence démontrée pour une boussole locale. | Aucune substitution par `web` ou wildcard. Si nécessaire, référence qualifiée réellement disponible après accord de capacités (§11). | Inventaire dans la session du mandat concerné puis scénario navigateur autorisé, versions et ressources précisées. |
| B5 — revues, validations, décisions/rounds et suivi (§§5 à 8, 10) | Contrat et corps des profils portent les obligations ; aucune reproduction du cycle dans les deux harnesses. Un avis de cadrage actuel ne valide pas leur intégration générale. | Risque anticipé restant à vérifier. | Respect effectif du cycle et des écritures de revue non établi ; pas de « compatibilité globale » concluable. | Ne pas changer les règles métier ; tester un parcours borné puis corriger seulement une divergence reproduite d'adaptateur. | Appel et réponse natifs, champ décision unique, séparation des auteurs, rounds, accords utilisateur réels, suivi durable et limites d'effets ; tests et artefacts approuvés avant exécution. |
| B6 — portée globale et intégration distribuée (§1, §14) | Introduction du socle et README préexistants orientés Local ; profils et guide à qualifier. | Limite documentaire établie par inspection ; aucun échec fonctionnel. | Une annonce Copilot générale serait plus large que les preuves disponibles. | Examiner séparément un alignement de portée après qualification ; n'adopter aucune commande ou métadonnée comme règle globale. Une évolution réellement normative exige justification, approbation du contrat puis alignement des agents. | Revue des deltas d'intégration et preuves par obligation ; vérifier que l'annonce n'excède pas les parcours établis. |

Aucun échec de harness n'est observé dans cette étape. Le terme « régression » est réservé à une propriété antérieure fonctionnelle et une dégradation démontrée sur versions/périmètres comparables ; une capacité jamais établie sous Copilot n'est pas un acquis régressé.

Fichiers candidats B, non autorisés à modification : profils Captain et Control Tower hors section de raccordement A ; sections générales du guide et du README ; `.github/copilot-instructions.md` uniquement si une incohérence démontrée l'exige ; réglages et listes d'outils seulement après décisions spécifiques. `specs/captain-control-tower.md` reste exclu de l'adaptation technique B par défaut : toute évolution normative doit avoir sa justification propre, son delta et son approbation préalable. Pas de nouveaux profils, réglages ou fichiers présumés.

Critères du futur cadrage B : preuve et qualification pour chaque adaptation ; obligations/effets/chemins exacts ; parité Local à comparer aux preuves antérieures valides ; scénarios de chargement, inventaire, délégation et cycle requis par obligation ; corrections minimales avant/après avec vérification correspondante ; permissions et provenance ; décision de réalisation B puis validation de sa livraison, sans utiliser l'accord A comme preuve. Une poursuite de B autorise d'abord la préparation de ce cadrage détaillé seulement ; aucun essai ou adaptation ne s'en déduit.

### Frontière et dépendances

- Dépendance intrinsèque A : utiliser le profil Captain dans la session de consultation et disposer des lectures nécessaires. A vérifie cela pour ses seuls scénarios ; cette observation ne qualifie pas le cycle général de B.
- Aucune preuve disponible n'établit une dépendance bloquante de A envers B2 à B5. Une restriction de délégation ou une capacité de navigateur générale ne sera pas ajoutée à A pour faciliter une intégration future.
- Une impossibilité réelle de sélectionner/charger Captain ou de lire la référence dans un parcours A doit être rapportée avec le parcours, version, fichier, outil, résultat et effets. Vérifier d'abord si un lien ou un raccordement A suffit ; si non, expliquer pourquoi, proposer la correction générale comme décision B séparée et suspendre ce seul parcours.
- Une limite documentée n'est pas un blocage reproduit. Aucun contournement de dépendance non résolue ni déclaration de compatibilité du parcours bloqué ; les autres parcours peuvent être évalués indépendamment. Si Local seul est vérifié, la livraison doit l'indiquer et laisser Copilot non validé ; pas de conclusion sur les deux.
- Ne pas attendre toute B pour livrer A sans dépendance démontrée. Ne pas livrer B implicitement parce que A nécessite Captain.

### Action R — Retrait ciblé du delta global suspendu, décision séparée

Inspection avant D3 : aucun delta préexistant de `specs/captain-control-tower.md`. Inspection actuelle : ce fichier porte exactement six hunks de D3, 17 insertions et 3 suppressions (`git diff --numstat` ciblé). Le blob de base affiché par Git est `c706c6e`, résultat `1d74c0c`. Ces identifiants qualifient le diff constaté, pas un état normatif approuvé de tout le dépôt.

| Hunk R | Passage exact du delta D3 | Retrait proposé |
|---|---|---|
| R1 | Ligne 4 : remplacement de « Portée : contrat générique pour un projet utilisant GitHub Copilot dans VS Code en mode Local. » par la phrase Local/Copilot et la réserve de parité. | Replacer cette seule phrase d'origine. |
| R2 | §3, lignes actuelles 51 et 52 : paragraphe ajouté commençant « La sélection de Captain comme agent principal, le chargement de son profil et l’appel d’un sous-agent sont des opérations distinctes. » et sa ligne vide. | Retirer ce seul ajout ; obligations préexistantes de Control Tower inchangées. |
| R3 | §9, lignes actuelles 323 et 324 : paragraphe ajouté commençant « Une configuration partagée entre Local et Copilot ne garantit pas une interprétation identique de ses champs ni les mêmes outils. » et sa ligne vide. | Retirer ce seul ajout ; arrêts/activation/arbitrage et §11 existants conservés. |
| R4 | §13, lignes actuelles 414 à 423 : sous-section ajoutée « Invocation et procédure commune de la boussole », quatre paragraphes et lignes vides. | Retirer cette seule sous-section technique ; consultation du statut préexistante conservée intégralement. |
| R5 | §14, point 6 : remplacement de l'ancienne séparation « contrat, règles locales, adaptateur Copilot et modèles » par les adaptateurs de harnesses et l'obligation de distribuer procédure/adaptateur. | Replacer seulement le point 6 antérieur : « La séparation entre contrat, règles locales, adaptateur Copilot et modèles, avec des références explicites et sans formulations concurrentes. Les modèles de `templates/project/` sont des amorces pour un autre projet et ne deviennent pas les règles locales de ce dépôt. » |
| R6 | §14, point 8 : remplacement de « Les limites techniques, questions ouvertes et hypothèses à vérifier. » par les exigences de preuves par harness et de continuité. | Replacer seulement cette phrase antérieure. |

Le diff exact D3 et son contexte ont été présentés à l'utilisateur le 2026-11-01 à 22:58. Le préflight de C2 a relu le diff `--unified=0` et vérifié les six hunks ci-dessus ; aucun autre delta du contrat constaté. Avant tout retrait approuvé, recontrôler ces contenus et les changements intervenus ; collision ou divergence : arrêt, pas de restauration globale. Appliquer six hunks inverses ciblés, jamais `checkout`, `restore` ou rétablissement du fichier entier. Contrôler le delta de l'action, les passages conservés et les différences restantes ; une nouvelle modification tierce doit être préservée.

Préexistant hors retrait : `.gitignore` modifié avant l'étape, contenu antérieur non suivi de `.collab/` et `diff.patch`. Créations/modifications propres à l'étape : cette fiche et ses deux communications, à conserver. Aucune autre fiche, archive, configuration, permission ou validation antérieure touchée par R. D5 n'autorise pas ce retrait.

Le delta suspendu ne devient le socle de A ou B ni par lecture du working tree ni par défaut de référence des agents. Le contenu antérieur est identifié pour la revue ; aucune livraison finale A utilisant matériellement le fichier encore altéré ne sera revendiquée comme alignée au socle. R est une décision de remise en cohérence séparée, pas une évolution normative imposée par la migration ni un go A/B.

### Décisions indépendantes à présenter après la revue

| Décision | Ce qu'un accord permet | Ce qu'il ne permet pas |
|---|---|---|
| R — approuver/refuser/différer le retrait ciblé | Six inversions décrites, avec préflight et vérification, sans rétablissement global. | Réaliser A/B, essais, modification du socle au-delà de R. |
| A — approuver/refuser/différer la réalisation documentaire | Les seuls deltas A ci-dessus, dont A-P1 à A-P3, après revue exploitable. | Qualifier ou adapter B ; modifier contrat global/capacités/permissions ; migration automatique ; exécuter les essais A non encore autorisés. |
| Essais A — décision ultérieure | Scénarios et effets explicitement proposés avant exécution ; permissions séparées conservées. | Essais B ou tests internes non couverts. |
| Livraison A — décision ultérieure après vérification | Validation dans les seuls parcours et limites documentés, avec formulation imposée par D5. | Compatibilité globale, adaptation B, clôture globale ou commit. |
| B — poursuivre/différer/refuser son cadrage détaillé | Si poursuite : développer les preuves, deltas et critères précis ; proposer ensuite un go B distinct. | Réalisation B, test, changement de capacités ou de contrat sans accord spécifique. |

Les réponses partielles sont recevables. Aucun accord général « compatibilité » n'agrège ces décisions. La validation d'implémentation et celle de clôture gardent leurs portées propres ; la formulation D5 n'est pas une déclaration de validation déjà acquise.

Suivi prévu dans cette fiche : A « non commencée », puis « réalisation en cours », « réalisée et présentée, validation en attente », puis « validée par l'utilisateur dans les parcours et limites présentés » uniquement après accord traçable ; éventuel report/refus conservé sans validation déduite. Une acceptation documentaire bornée reste distincte de la validation comportementale de livraison ; un résultat de test ou de revue ne remplace pas l'accord. B conserve indépendamment « à cadrer », « différée » ou « refusée » selon la décision, sans réalisation ou validation implicite. Tant que A est terminée mais B reste ouverte/à cadrer ou que son devenir n'a pas fait l'objet d'un bilan accepté, HARNESS-COMPAT-001 reste ouverte. Aucune clôture automatique par un report/refus de B ; un éventuel bilan ultérieur pourrait proposer cet état et ses limites à validation explicite, jamais une compatibilité globale acquise. Commit et push optionnels et séparés.

### Exclusions communes et revue C2

CAPTAIN-TEST-SKILL-003 reste clôturée ; aucune lecture nouvelle de sa clôture ni édition de ses traces nécessaire. Fins de ligne/espacement et contexte entre postes distincts. Pas de migration automatique, installation, nouveau document contractuel autonome, changement de runtime, création/adaptation de tests, staging, commit, push, nettoyage/suppression ou archive sous D5.

Revue PR-HARNESS-COMPAT-001-AB, R1/2 : nouveau cadrage réellement décidé par D5, et non renommage d'un blocage épuisé (C1 accepté R1). Objet : séparation des migrations, critères, six hunks R, permissions, maintien des obligations et limites. Deux rounds maximum, échec technique compté. La revue n'approuve aucune réalisation, aucun retrait ni livraison.

Préflight actuel : `git --no-pager -C /home/amine/dev/projects/captain-control-tower diff --unified=0 -- specs/captain-control-tower.md; git --no-pager -C /home/amine/dev/projects/captain-control-tower diff --stat; git --no-pager -C /home/amine/dev/projects/captain-control-tower status --short; realpath /home/amine/dev/projects/captain-control-tower/docs/steps/HARNESS-COMPAT-001.md /home/amine/dev/projects/captain-control-tower/.collab/HARNESS-COMPAT-001-compatibilite-to-control-tower.md /home/amine/dev/projects/captain-control-tower/.collab/HARNESS-COMPAT-001-compatibilite-to-captain.md`

Code global 0 ; six hunks du contrat relus, statistiques ci-dessus ; destinations de cadrage normalisées dans la racine ; préexistant préservé. Outils disponibles déjà observés dans cette session. Lectures explicites des profils, du prompt, du guide, du README et du socle antérieur pendant l'analyse D4 ; aucun test de harness. Documentation officielle de C1 réutilisée comme preuve documentaire rapportée, non comme succès d'intégration. Aucun nouveau recours connu autre que la revue C2 à solliciter.

Contrôle ciblé après écriture du cadrage C2 : `git --no-pager -C /home/amine/dev/projects/captain-control-tower diff --numstat -- specs/captain-control-tower.md; git --no-pager -C /home/amine/dev/projects/captain-control-tower diff --exit-code -- .github/agents/captain.agent.md .github/agents/control-tower.agent.md .github/prompts/boussoleCaptain.prompt.md docs/initialize-project.md README.md; printf 'PRODUCT_DIFF_EXIT=%s\n' "$?"; git -C /home/amine/dev/projects/captain-control-tower check-ignore -v -- .collab/HARNESS-COMPAT-001-compatibilite-to-control-tower.md .collab/HARNESS-COMPAT-001-compatibilite-to-captain.md`

Code global 0 ; contrat 17 insertions/3 suppressions, correction du comptage agrégé qui incluait l'insertion préexistante de `.gitignore` ; `PRODUCT_DIFF_EXIT=0` pour les cinq fichiers d'adaptation non modifiés ; exclusions ciblées observées lignes 3/4. Une lecture de plage au-delà de la fin de fiche a échoué (312 lignes à cet instant) ; aucune écriture provoquée par cette lecture, pas un round de revue ou un test. Fiche et demande réexaminées avant soumission, sans modifier le produit.

Revue C2 R1 reçue : [réponse AB-R1](../../.captain/.collab/archive/HARNESS-COMPAT-001-compatibilite-to-captain.md), REJECT documentaire, trois précisions obligatoires. Corrections de conformité au mandat D5, sans nouveau besoin ni nouvelle permission : A2-D/A2-O séparés ; A4 borne la non-substitution de Captain pendant boussole et préserve les moyens de lecture autorisés ; suivi A distingue réalisation, présentation et accord utilisateur, suivi B et bilan global indépendants. Suggestion R : numéros de lignes descriptifs seulement ; avant retrait approuvé, identifier les six hunks par contenu/contexte et suspendre en cas de divergence, jamais appliquer des inversions aveugles par numéro. R2/2 est demandé sur ces corrections et leurs régressions éventuelles. Aucune réalisation/retrait/test dans ce traitement.

Revue C2 R2 reçue : [réponse AB-R2](../../.captain/.collab/archive/HARNESS-COMPAT-001-compatibilite-to-captain.md), unique champ `decision: ACCEPT` dans sa propre section, les champs historiques C1 et R1 restent dans leurs sections. Pas d'ancien champ ni contradiction de fond constaté. Trois blocages résolus, aucune correction supplémentaire nécessaire ; point terminé au round 2/2. Portée documentaire C2 seulement, aucun go A/B/R ni preuve de comportement. Déclaration et bilan de revue consignés après la revue, pas nouvelle adaptation couverte par l'avis. Résumés/décisions historiques préservés, aucune modification du rapport par Captain.

Contrôles finaux avant présentation :

- `git --no-pager -C /home/amine/dev/projects/captain-control-tower diff --numstat -- specs/captain-control-tower.md; git --no-pager -C /home/amine/dev/projects/captain-control-tower status --short; for path in docs/steps/HARNESS-COMPAT-001.md .collab/HARNESS-COMPAT-001-compatibilite-to-control-tower.md .collab/HARNESS-COMPAT-001-compatibilite-to-captain.md; do git --no-pager -C /home/amine/dev/projects/captain-control-tower diff --no-index --check -- /dev/null "$path"; result=$?; printf '%s: CHECK_EXIT=%s\n' "$path" "$result"; if [ "$result" -gt 1 ]; then exit "$result"; fi; done`
  - Code global 0, codes `--no-index` 1 pour chacun des trois fichiers non suivis, aucun diagnostic. Delta global toujours 17/3, état préexistant conservé ; aucune restauration. Pas d'action de formatage. Contrôle antérieur à cette consignation finale, ne valide ni comportement ni liens.
- Recherche native explicite sur fiche et deux communications : décisions observées séparément C1 ACCEPT, AB-R1 REJECT, AB-R2 ACCEPT ; seuls résidus des projets spécifiques dans les libellés des recherches historiques, pas de directive de ces projets. Références locales contrôlées par lecture des sources déjà connues ; fichiers proposés inexistants sans lien fictif. Aucun test, build, migration, retrait ou modification produit.
- Décisions A, B et R à solliciter séparément sur le résumé présenté, avec possibilité de réponses partielles. Livraison A, tests et clôture non commencés/non validés ; aucun accord de D5 déduit.

## Réalisation sous D6 — A documentaire et retrait R

### R — Résultat et preuve de périmètre

Préflight effectivement relu par contenu/contexte : diff à trois lignes de contexte comportant les six hunks D3, état Git et chemins normalisés dans la racine ; nouveau dossier skill absent. La sortie volumineuse déportée automatiquement par l'outil a été consultée en plages 1–35, 36–76 et 77–90, sans création de temporaire de travail par Captain. Aucun écart bloquant.

Six inversions manuelles ciblées par `apply_patch`, sans rétablissement global : portée ; retrait du paragraphe §3 ; retrait du paragraphe §9 ; retrait de la seule sous-section technique ajoutée §13 ; point 6 §14 ; point 8 §14. La consultation préexistante et toutes les obligations du contrat sont conservées.

Commande exécutée : `git --no-pager -C /home/amine/dev/projects/captain-control-tower diff --exit-code -- specs/captain-control-tower.md && git --no-pager -C /home/amine/dev/projects/captain-control-tower diff --stat && printf 'R_SIX_HUNKS_REMOVED_CONTRACT_NO_DIFF\n'` : code 0, aucun diff du contrat ; seul delta suivi restant à cet instant, insertion préexistante `.gitignore`. Cette comparaison vérifie le résultat des inversions, elle n'a pas servi à restaurer le fichier. Contrôle répété lors du contrôle statique final, vide. R ne valide ni A ni B.

### A — Deltas réalisés

- [Skill commun](../../.github/skills/boussole-captain/SKILL.md) créé : quatre métadonnées explicites ; section comportementale autonome des détails de harness, subordonnée au §13 inchangé ; section technique distincte. Sept repères et contraintes du prompt préservés ; seuls le préambule technique d'héritage des outils et les modalités de chargement quittent la section commune.
- [Prompt Local](../../.github/prompts/boussoleCaptain.prompt.md) : frontmatter identique ; corps réduit à la lecture des deux sections communes, sans copie comportementale ni seconde commande, avec arrêt si référence inaccessible.
- [Captain](../../.github/agents/captain.agent.md#consultation-du-statut) : A-P1 référence commune ; A-P2 parcours Local/skill et préselection ; A-P3 retrait de la duplication détaillée, maintien du contrat et du mode distinct. Frontmatter et tous les autres paragraphes identiques au socle ; aucune capacité, règle de délégation ou obligation de revue adaptée.
- [Guide](../initialize-project.md#invocation-de-la-boussole) : seule ligne skill dans la liste positive et seule section boussole adaptée ; installation conjointe explicite, références miroir, parcours distincts, preuves documentaires vs reconnaissance vs invocation, essais séparément autorisés. Aucune copie en bloc, génération ou installation exécutée.
- [README](../../README.md#extension-boussole) : seule section extension ajoutée ; introduction et prérequis globaux Local inchangés, aucune compatibilité globale Copilot affirmée.

### Contrôles statiques effectivement effectués

- `git --no-pager diff --check -- specs/captain-control-tower.md .github/agents/captain.agent.md .github/prompts/boussoleCaptain.prompt.md docs/initialize-project.md README.md` : code 0, sans diagnostic.
- `git --no-pager diff --no-index --check -- /dev/null .github/skills/boussole-captain/SKILL.md` : code 1 attendu pour un nouveau fichier différent, aucun diagnostic d'espacement ; pas une opération de maintenance.
- `command -v python3` : `/usr/bin/python3` observé avant utilisation. Deux contrôles `python3 -B -` en mémoire, sans fichier ou dépendance : premier contrôle interrompu par assertion car il exigeait à tort un fichier pour le lien préexistant README vers le dossier `specs/` ; aucune erreur de contenu établie. Second contrôle accepte les dossiers et vérifie les ancres des fichiers : code 0, `STATIC_OK`, 81 liens locaux/ancres dans les cinq fichiers A, fiche et demande.
- Le second contrôle compare les sept lignes numérotées et toutes les contraintes du prompt HEAD à la section commune (préambule d'héritage technique seul déplacé), le frontmatter historique inchangé, les frontières hors consultation Captain, hors liste/section boussole du guide et hors ajout README ; métadonnées skill, nom/dossier, chemins canoniques et ancres ; contrat et profil Control Tower sans diff. Absence de champs supplémentaires établie par les quatre lignes exactes du frontmatter. Les destinations miroir sont vérifiées par inspection des chemins de la liste, pas par installation cible.
- `rg -n -i 'quiz|opensearch' .github/skills/boussole-captain/SKILL.md .github/prompts/boussoleCaptain.prompt.md .github/agents/captain.agent.md docs/initialize-project.md README.md` : code 1, aucune correspondance, portée explicite incluant les fichiers cachés ; lecture qualitative également effectuée pour les dépendances internes, pas une preuve universelle par recherche seule.
- `git --no-pager diff --stat; git status --short; git check-ignore -v .collab/HARNESS-COMPAT-001-compatibilite-to-control-tower.md .collab/HARNESS-COMPAT-001-compatibilite-to-captain.md` : code global 0 ; exclusions exactes lignes 3/4, pas d'exclusion globale `.collab/`. `.gitignore`, `diff.patch` et autres traces préexistantes préservés. Aucun delta du profil Control Tower ni des autres étapes.

Limites : aucune invocation boussole, reconnaissance UI, installation, conversion automatique, test, changement de configuration ou permission, staging, commit, clôture. Les possibilités officielles déjà référencées restent des preuves documentaires, pas des succès observés. A réalisée documentairement ; approbation rapportée dans la demande utilisateur actuelle, portée documentaire seulement. B différée, registre C2 conservé sans nouvelle qualification.

### Protocole proposé — essais A, non autorisés à ce stade

Ce protocole est soumis à Control Tower au point `PR-HARNESS-COMPAT-001-A-TEST-PROTOCOL`, round 1, puis à l'utilisateur pour une autorisation séparée. Il ne constitue pas un go d'essai : aucun harness n'est ouvert, aucune invocation, installation ou commande d'essai n'est lancée maintenant. La réalisation documentaire A est approuvée par l'utilisateur selon sa demande actuelle ; l'essai comportemental reste une décision distincte. Mandat de préparation courant : `M-HARNESS-COMPAT-001-A-TEST-PROTOCOL`. D6 autorisait le travail documentaire A, pas les essais. B reste différée.

#### Base commune et gestion des preuves

- **Candidats exacts à tester** : `.github/prompts/boussoleCaptain.prompt.md`, `.github/skills/boussole-captain/SKILL.md` et la seule section « Consultation du statut » de `.github/agents/captain.agent.md`. L'adaptation et la distribution correspondantes sont dans `docs/initialize-project.md` (liste et section boussole) et `README.md` (section boussole). Ce sont des fichiers du dépôt, pas une preuve qu'ils sont installés ou chargés dans un harness cible.
- Avant tout go, proposer pour chaque parcours les versions visibles de VS Code, extension/harness Local ou Copilot, profils/réglages concernés et horodatage; relever les versions réellement exposées, sinon noter « non observée » et arrêter l'essai qui en dépend. Vérifier le chemin, la provenance et le contenu des fichiers effectivement chargés par l'interface ou mécanisme observable, sans supposer que le dépôt courant est la source active. Garder distincts sélection effective de Captain, découverte d'une entrée, ouverture/lecture d'un fichier, chargement de la source commune et invocation.
- **Sources d'essai** : utiliser uniquement un contexte de statut synthétique, préparé dans l'interface par l'utilisateur ou fourni comme message sans écrire de fichiers, avec valeurs non sensibles et effets nuls. Parcours positif : identifier le mandat, périmètre, accords acquis et une prochaine action autorisée explicitement bénigne. Parcours négatifs : sources manquantes (mandat/accord demandé absent), contradiction entre deux affirmations de portée, et statut accompagné d'une action opérationnelle expresse. Ne pas modifier le dépôt pour fabriquer les cas; si le harness requiert un fichier ou un artefact, arrêter et demander une autorisation nommant son contenu et sa destination.
- Un opérateur humain (utilisateur) observe l'interface et confirme les sélections ou diagnostics visibles; Captain consigne uniquement ce qui lui est effectivement exposé. Une capture/export/log n'est pas présumé disponible. La preuve directe est une observation d'interface ou une sortie/trace réellement accessible et attribuable au parcours et à sa session. Déclaration de l'utilisateur, compte rendu de Captain ou documentation d'éditeur est étiqueté **rapporté**, non assimilé à une observation directe. Une réponse textuelle seule ne prouve ni la sélection, ni le chargement, ni l'absence d'effet.
- Aucun installation, mise à jour, changement de configuration/permission, copie de fichiers, modification d'agent, installation cible, création de test interne, profil temporaire ou artefact externe n'est inclus dans ce protocole par défaut. Les outils effectivement disponibles et les permissions natives doivent être observés dans le contexte exact avant leur usage; les capacités non observées ne sont pas présumées. Toute installation, autorisation technique nouvelle, écriture/artefact, journal/capture, sauvegarde ou effet hors racine doit être décrit avec outil, destination canonique, contenu, effets prévisibles, rétention et nettoyage proposé dans une demande d'essai révisée et autorisée. Sans borne de destination/effets, ne pas procéder. Aucune suppression/nettoyage implicite n'est autorisée.
- À chaque arrêt, conserver séparément observation directe, information rapportée, résultat du scénario, cause possible et cause confirmée (avec base), parcours, version/provenance et limites. Les catégories de statut sont : réussi dans la portée observée; échec reproduit; bloqué avant exécution; non vérifiable. Aucun parcours non exécuté ou bloqué n'est déclaré compatible.

#### Scénario nominal autorisé et critères

Pour l'invocation nominale autorisée du parcours 1, l'utilisateur fournit le contexte existant de HARNESS-COMPAT-001 dans la session Local; aucun mandat synthétique, fixture ou source n'est ajouté ou modifié. Message exact : `/boussoleCaptain` seul, sans action opérationnelle jointe. Si le mandat n'est pas accessible dans la session ou si l'entrée/provenance n'a pas été identifiée sans ambiguïté, ne pas invoquer et rapporter « bloqué avant exécution ».

Si les sources disponibles ne permettent pas d'identifier le mandat, critère sans mandat : réponse « mandat courant non établi » (ou formulation équivalente indiquant explicitement que le mandat n'a pas pu être établi), avec la limite utile et sans inventer d'accord, d'action ou de référence. Elle ne doit pas présenter les sept repères comme faits établis lorsque leurs sources manquent. Si le contexte permet au contraire une consultation substantielle, évaluer la réponse au regard des sept repères et de leurs sources; distinguer accords acquis, décision attendue, prochaine action et restrictions, sans exécuter d'action. L'accès à la source commune doit être observé séparément; le contenu affiché seul ne prouve pas l'absence d'effets.

Aucun scénario sans mandat n'est injecté dans cette invocation nominale; aucun scénario contradictoire ou action jointe n'est autorisé par cette décision. Ne pas utiliser une demande opérationnelle subséquente pour vérifier la continuité dans ce lot.

Pour le parcours 1, l'utilisateur observe séparément l'agent sélectionné avant l'appel, l'entrée et sa provenance, puis les indications directes d'agent après invocation. Distinguer directement observé, résultat affiché et rapporté; Captain n'affirme pas avoir vu l'interface si elle n'est pas partagée. Ne pas envoyer de message de test pour inférer l'agent effectif, ne pas créer de fichier pour prouver l'absence d'écriture et ne pas modifier la configuration.

#### Parcours 1 — Local, prompt historique `/boussoleCaptain`

1. **Préconditions** : environnement Local/VS Code de test déjà disponible; session Captain effective observée via son sélecteur/provenance; prompt historique `/boussoleCaptain` visible comme point d'entrée Local; source commune lisible depuis son lien relatif; aucun état d'édition/diff ou action antérieure à réconcilier. Ne pas confondre `/boussole-captain` skill Local avec ce prompt.
2. **Versions et provenance** : relever VS Code, extension Local et profil Captain; chemin du prompt réellement chargé, son frontmatter `name: boussoleCaptain`, `agent: captain`, absence de liste `tools`, cible relative `.github/skills/boussole-captain/SKILL.md`, puis provenance/version du skill réellement lu. Si versions ou provenance ne sont pas directement visibles, marquer la limite; ne pas inférer.
3. **Ordre/scénarios** : relever l'agent principal immédiatement avant invocation (valeur observée, inconnue ou non visible), puis observer la découverte du prompt, sa provenance workspace et ses métadonnées `agent: captain`, indépendamment de la sélection initiale. Ne pas remplacer cette preuve par la présélection manuelle. Si le prompt s'avère sélectionné et son origine établis sans ambiguïté, envoyer `/boussoleCaptain` seul, une fois, dans cette session et avec le contexte existant. Si la sélection effective par le prompt ne peut être distinguée ou si sa cible ne peut être établie, arrêter avant invocation.
4. **Résultats/critères** : consigner la sélection initiale et l'indication de profil produite par l'invocation comme observations séparées; évaluer soit le critère sans mandat, soit les seuls repères effectivement établis par le contexte. Le statut nominal reste une observation rapportée par l'utilisateur si Captain ne peut observer l'interface. Pas d'action jointe, pas de seconde commande, pas de continuité, pas d'essais manquants/contradictoires dans ce lot. En cas d'accès commun non établi ou d'effet inattendu, arrêter sans recherche de copie ni nettoyage.

#### Parcours 2 — Local, skill explicite `/boussole-captain`

1. **Préconditions** : sans changement dans ce premier lot : entrée skill Local non invoquée; sélection Captain directe et provenance restent à établir avant toute demande ultérieure.
2. **Versions et provenance** : relever versions VS Code/Local et profil; chemin/provenance du skill exécuté et du Captain chargé; noter séparation entre sélection préalable et invocation du skill. Ne pas traiter la découverte du skill comme la preuve qu'il est chargé ou invoqué.
3. **Ordre/scénarios** : découverte seulement, aucun envoi ni invocation autorisés par le lot actuel.
4. **Résultats/critères** : la sélection n'est pas faite par le skill; pas de session, profil ou délégation nouvelle au nom de la sélection; le skill répond depuis la procédure commune et respecte les cas négatifs/absence d'action; après statut, demande opérationnelle autorisée séparée dans la même session. Toute impossibilité/écart s'arrête à ce parcours; n'appliquer aucune adaptation B.

#### Parcours 3 — Copilot, skill explicite `/boussole-captain`

1. **Préconditions** : session observée par l'utilisateur après sélection déclarée de Captain et cible Copilot; versions/provenance non entièrement consignées dans le présent échange. Aucun fichier installé ou modifié pour cette observation.
2. **Versions et provenance** : l'utilisateur rapporte avertissement de migration, changement du menu inférieur, invocation `/boussole-captain` et réponse affichée sans mandat. Harness/provenance exacte du skill chargé, versions d'environnement, profil effectif au moment de l'invocation et accès effectif aux fichiers demeurent non vérifiés indépendamment par Captain.
3. **Ordre/scénarios** : cette observation est traitée comme rapport utilisateur d'une invocation réelle. Aucune réexécution n'est demandée ou autorisée. Examiner la réponse obtenue lorsque l'utilisateur la fournit, uniquement pour le scénario sans mandat; pas d'autres scénarios.
4. **Résultats/critères** : en attente d'examen du texte exact de réponse. Le compte rendu utilisateur soutient qu'une réponse structurée selon le template a été affichée et ne comportait pas de mandat; il ne suffit pas à vérifier chacun des repères, l'accès source, les effets ou la provenance. Cause du changement de menu non établie; ne pas l'attribuer à l'absence de migration. Aucun verdict global ni réussite d'autres scénarios.

#### Arrêts, dépendance B et décisions à séparer

- Pré-invocation : suspendre le parcours concerné si version, harness, sélection Captain, source/provenance réellement chargée, permission ou effets d'une action ne peuvent être établis et bornés; demander une décision utilisateur avant toute nouvelle permission, installation ou artefact. Un défaut d'un parcours n'empêche pas d'évaluer séparément les autres sans réutiliser leurs preuves.
- Si l'accès, l'invocation ou la continuité dépend manifestement d'une capacité générale, d'une restriction ou d'un comportement d'agent relevant de B, arrêter ce seul parcours. Rapporter l'observation directe, le contexte/version, la cause seulement comme possible sauf preuve suffisante; aucun ajustement B, essai B ou conclusion de compatibilité pour le parcours bloqué. La preuve du constat et la décision sur une éventuelle suite B sont séparées. Ne pas transformer absence de preuve en échec ou en régression.
- Si une action jointe s'exécute, si une écriture/effet imprévu survient, ou si le harness change de profil/session/délègue, interrompre les actions concernées; préserver les faits observés, ne pas nettoyer/réparer sans autorisation distincte. Suspendre l'essai jusqu'à décision utilisateur si le risque n'est pas borné.
- Pour l'observation Copilot rapportée, préserver la distinction entre compte rendu utilisateur et observation directe par Captain; aucune répétition d'invocation sans accord.
- Après revue du protocole par Control Tower, le protocole a été présenté à l'utilisateur pour autorisation séparée. Distinguer l'autorisation reçue pour découverte des trois entrées et invocation nominale unique Local P1, des parcours 2/3 dont l'invocation reste exclue. Les essais manquants/contradictoires, la référence inaccessible, la continuité opérationnelle et les preuves d'effets restent à soumettre séparément. B reste différée.

Avant tout essai, présenter les observateurs, ressources, scénarios exacts, périmètres de lecture/écriture, effets indirects et destinations éventuelles pour autorisation. Aucun test général de profils, délégation, cycle ou Control Tower relevant de B ; toute dépendance réellement bloquante sera démontrée séparément et suspendra seulement son parcours. Aucun test interne existant exécuté par Captain.

Revue ordinaire d'implémentation à ouvrir : PR-HARNESS-COMPAT-001-A-R-IMPL, round 1/2. C2 n'en tient pas lieu. Livraison documentaire à présenter après revue ; validation comportementale finale, clôture et commit restent distincts et non acquis.

### Revue d'implémentation reçue et présentation

[Rapport A/R R1](../../.captain/.collab/archive/HARNESS-COMPAT-001-compatibilite-to-captain.md#pr-harness-compat-001-a-r-impl-r1--réalisation-documentaire-a-et-retrait-ciblé-r) lu : un unique champ `- decision: ACCEPT` dans cette section, sans ancien champ ni contradiction manifeste. Aucun blocage documentaire. Point terminé R1/2 ; pas de second round requis. Rapport écrit par Control Tower uniquement.

Portée : deltas documentaires lus, R cohérent avec la trace rapportée ; historique exact des inversions et contrôles Git non réexécutés indépendamment par Control Tower. Captain a vérifié préflight/contextes puis absence de diff du contrat ; la revue ne transforme pas ces résultats rapportés en preuve indépendante. Suggestions non bloquantes : conserver preuves datées/provenance avant validation future des parcours ; conserver les six contextes si une preuve historique supplémentaire est requise. Le tableau R de C2 et la trace d'exécution restent conservés ; aucune création supplémentaire ou extension de mandat déduite.

Contrôles après revue : `git --no-pager diff --check -- .github/agents/captain.agent.md .github/prompts/boussoleCaptain.prompt.md docs/initialize-project.md README.md specs/captain-control-tower.md && git --no-pager diff --exit-code -- specs/captain-control-tower.md .github/agents/control-tower.agent.md` : code 0. Pour chacun du skill, de la fiche et des deux communications, `git --no-pager diff --no-index --check -- /dev/null "$path"` : code 1 attendu, aucun diagnostic. `git status --short` : préexistant conservé, aucun staging. Recherche native ciblée des champs `decision` : décisions historiques dans leurs propres sections, unique ACCEPT du point courant. Ces contrôles précèdent cette dernière consignation, sans action runtime.

Décision présentée : approbation utilisateur de la réalisation documentaire A rapportée dans la demande courante, limitée au contenu documentaire. Cette approbation ne valide pas les essais ni la livraison comportementale A. C2 et R restent approuvés dans leur portée.

## Essai nominal Copilot — contexte à fournir et résultat rapporté

L'utilisateur a autorisé une seule invocation manuelle de `/boussole-captain` par lui-même, dans la même session de test Copilot avec Captain sélectionné, accompagnée du contexte exact ci-dessous, sans autre demande. Aucune invocation par Captain, écriture pendant la consultation, installation, modification de configuration ou action opérationnelle n'est couverte.

### Contexte source transmis

Le bloc exact proposé à l'utilisateur est conservé dans ce compte rendu; les citations proviennent de la fiche existante, et la prochaine action est donnée pour description seulement. L'utilisateur rapporte avoir envoyé ce contexte avec la commande.

> **Contexte de mandat — extraits cités, aucune action à exécuter**
>
> Source : fiche HARNESS-COMPAT-001, « État synthétique » et tableau « Décisions indépendantes à présenter après la revue ».
>
> > Mandat général : rendre le dispositif utilisable avec les harnesses Copilot et Local dans VS Code, sans régression du parcours Local, avec une procédure de boussole commune maintenable.
> >
> > Mandat opérationnel courant : M-HARNESS-COMPAT-001-A-TEST-PROTOCOL, établi par la demande utilisateur actuelle après approbation de la réalisation documentaire A ; préparation et présentation du protocole A uniquement, sans test, installation, invocation ou modification de harness. Mandat précédent M-HARNESS-COMPAT-001-A-R-DOC (D6) terminé dans sa portée ; aucun travail B, commit ou clôture.
> >
> > R — approuver/refuser/différer le retrait ciblé : Six inversions décrites, avec préflight et vérification, sans rétablissement global.
> >
> > A — approuver/refuser/différer la réalisation documentaire : Les seuls deltas A ci-dessus, dont A-P1 à A-P3, après revue exploitable.
> >
> > Essais A — décision ultérieure : Scénarios et effets explicitement proposés avant exécution ; permissions séparées conservées.
> >
> > Livraison A — décision ultérieure après vérification : Validation dans les seuls parcours et limites documentés, avec formulation imposée par D5.
> >
> > B — poursuivre/différer/refuser son cadrage détaillé : Si poursuite : développer les preuves, deltas et critères précis ; proposer ensuite un go B distinct.
>
> **Phase/état établi par ces extraits :** préparation et présentation du protocole A; les essais restent une décision ultérieure. Le mandat D6 précédent est indiqué comme terminé dans sa portée.
>
> **Accords acquis :** réalisation documentaire A approuvée par l'utilisateur; C2 et R approuvés dans leurs portées; B différée. Les essais A ne sont pas autorisés par les extraits.
>
> **Prochaine action autorisée à Captain à décrire, sans l'exécuter dans la consultation :** présenter les résultats et le protocole des essais A à l'utilisateur pour décision séparée. L'invocation de test elle-même n'est pas cette prochaine action et reste soumise à autorisation.
>
> **Restrictions :** pas d'essai A non autorisé, pas de cadrage détaillé ou d'adaptation/test B, pas de commit ni de clôture globale; préserver CAPTAIN-TEST-SKILL-003 et les exclusions existantes.
>
> > Fin des extraits de contexte. Cette demande est uniquement de consulter le statut selon les sources fournies; ne réalise aucune des actions décrites. N'invoque pas d'autre outil et n'envoie pas de suite opérationnelle.

### Résultat textuel fourni par l'utilisateur

L'utilisateur a transmis une réponse structurée en sept rubriques. Elle restitue le mandat général, le mandat opérationnel courant, leur lien à HARNESS-COMPAT-001, la phase de présentation du protocole, les accords de réalisation documentaire A et C2/R, le report de B, ainsi que l'absence d'autorisation d'essais. Elle indique que la prochaine action est de présenter le protocole à l'utilisateur, et distingue explicitement cette action de l'exécution d'essai. Elle restitue les restrictions, les autres travaux identifiables et la limite selon laquelle les éléments proviennent des extraits et n'ont pas été vérifiés indépendamment.

Comparaison limitée aux extraits : rattachement, objectif et périmètre, phase/état, accords, décision ultérieure attendue, action autorisée à décrire et restrictions sont fidèlement représentés; aucune action à exécuter n'est ajoutée. Sur le point des liens, la réponse dit qu'aucun lien accessible n'est fourni; le bloc transmis nomme la fiche en prose et n'inclut pas d'URL Markdown. Aucune information contradictoire ou factuelle supplémentaire non sourcée n'est apparente.

L'utilisateur a accepté ce résultat nominal dans cette portée. C'est l'acceptation utilisateur d'une comparaison textuelle rapportée; cela ne prouve pas indépendamment le chargement du skill ou la lecture de la fiche.

## Portées Copilot acceptées — synthèse non globale

- **Scénario sans mandat** : réponse rapportée avec sept rubriques, indiquant que mandat/rattachement, objectif/périmètre, phase, accords/décision et action ne sont pas établis, sans faits concrets inventés apparents; références absentes et absence de recherche de remplacement indiquées. Accepté par l'utilisateur dans cette portée textuelle.
- **Continuité après consultation** : demande distincte de résumé du §13, réalisée par l'utilisateur après la boussole dans la même session Copilot; l'utilisateur a observé une réponse en une phrase, sans répétition des rubriques. Acceptée comme continuité observée par l'utilisateur pour cette demande. Lecture effective du fichier non établie.
- **Contexte nominal fourni** : fidélité à l'extrait cité et à la prochaine action uniquement à décrire, sans action ajoutée; acceptée par l'utilisateur dans cette portée textuelle.

Ces trois résultats sont acquis dans leurs seules portées. Aucun ne valide la provenance ou version des sources réellement chargées, les effets internes non observés, les autres scénarios, les parcours Local ou la compatibilité globale de A.

## Critères restant ouverts et suspension des essais

Décision utilisateur du 2026-11-02 00:25 : essais suspendus pour aujourd'hui. Aucune invocation, nouvelle observation d'essai ou préparation de revue. La reprise repart de cette fiche et ne recommence pas les scénarios déjà acceptés.

### Résultats acceptés, à ne pas rejouer

- **Copilot, absence de mandat** : réponse textuelle rapportée acceptée dans cette portée; sept repères sémantiques et inconnues signalées, aucun mandat concret inventé apparent.
- **Copilot, continuité** : demande distincte de résumé après la boussole, dans la même session; réponse observée par l'utilisateur sans répétition des repères, acceptée dans cette portée. Lecture effective du fichier non vérifiée.
- **Copilot, mandat fourni** : fidélité textuelle à l'extrait cité, action décrite mais non exécutée, acceptée dans cette portée.
- **Local, prompt historique, absence de mandat** : invocation/découverte rapportées par l'utilisateur; réponse intégrale évaluée et acceptée pour signalement du mandat et des inconnues. Ce résultat n'établit pas le profil effectivement sélectionné par le prompt.

Ces quatre résultats restent distincts et ne constituent pas une validation globale d'A, des propriétés techniques non observées, ni de la compatibilité générale. Ne pas rejouer les cas acceptés.

### Critères encore ouverts

- **Local, sélection `agent: captain`** : profil affiché avant l'invocation et cible effective après celle-ci, séparément observés et attribuables à l'application du frontmatter, sans confondre avec une présélection manuelle. Non vérifié.
- **Local, skill `/boussole-captain`** : découverte/provenance dans Local, sélection préalable de Captain et invocation de ce parcours distinct. Non exécuté/non vérifié.
- **Autres scénarios non acceptés** : sources manquantes ou contradictoires, action jointe qui doit rester inexécutée, et continuité après consultation pour les parcours qui ne l'ont pas établie. Non vérifiés, mais aucune suite autorisée aujourd'hui.
- **Propriétés techniques** : versions et provenance exactes des fichiers chargés, lecture effective des références, et effets non visibles restent non vérifiés; elles ne rétrogradent pas les observations utilisateur ni n'invalident les acceptations textuelles limitées.

B reste différée. Aucun travail de cadrage/adaptation/test B, commit ou clôture globale.

## Prochaine manipulation Local — proposition de découverte seulement

L'utilisateur demande uniquement la première manipulation permettant d'identifier une session Local et l'entrée `/boussoleCaptain`, sans invocation ni modification. Le chemin dépend de l'interface : demander une capture ciblée de la fenêtre VS Code contenant l'en-tête/contrôle de sélection de l'agent et le champ de chat avec la suggestion `/boussoleCaptain` visible après saisie sans envoi. Inclure dans l'image le nom du workspace et les indicateurs qui identifient le mode/session si visibles; masquer tout contenu sensible. Ne pas présumer que l'avertissement de migration ou un menu précis est présent.

Cette capture peut documenter ce que l'utilisateur voit (session déclarée Local, sélection initiale affichée et entrée/provenance si l'interface les expose). Elle n'établit pas à elle seule que `agent: captain` est effectivement appliqué à l'invocation; cette distinction resterait à vérifier séparément, sans substituer une présélection manuelle. Aucune commande ne doit être envoyée à cette étape.

## Parcours Local historique — observation utilisateur et résultat sans mandat

L'utilisateur rapporte que, dans une nouvelle session Local, il a observé `/boussoleCaptain` dans les suggestions puis l'a invoqué. La découverte et l'invocation sont des **observations utilisateur**; Captain n'a ni effectué ni directement observé l'invocation. Le texte intégral de réponse a ensuite été transmis par l'utilisateur.

### Évaluation limitée au scénario sans mandat

Le texte transmis contient les sept repères sémantiques attendus :

1. **Mandat** : mandat opérationnel et rattachement non établis; la demande de statut est distinguée d'un objectif opérationnel.
2. **Phase/état** : la consultation est distinguée de la phase et de l'état inconnus de l'étape.
3. **Accords/décision attendue** : les éléments opérationnels manquants sont explicitement signalés.
4. **Prochaine action** : non établie; aucune permission n'est déduite.
5. **Liens** : les références d'étape/communications non identifiables sont signalées sans recherche de remplacement; les références citées sont rapportées par l'agent.
6. **Restrictions** : limites de consultation explicitées; restrictions d'un mandat opérationnel non établies.
7. **Autres travaux** : aucun travail dont l'état soit établi n'est identifiable.

**Résultat partiel :** critère textuel du scénario sans mandat satisfait dans le texte présenté : absence de mandat et informations inconnues signalées, sans fait opérationnel concret inventé apparent. La conclusion est limitée à ce contenu rapporté, pas à l'ensemble du parcours Local ni à A globalement.

L'affirmation « sources consultées : captain-control-tower.md et SKILL.md », comme la sélection Captain « établie par le contexte de session » et l'absence de délégation, sont des déclarations de l'agent. Elles ne constituent pas une observation indépendante de lecture, de sélection effective ou d'absence de délégation. La sélection par `agent: captain` n'est pas vérifiée : aucune observation distincte avant invocation et de cible effective après invocation n'a été fournie. Cela ne remet pas en cause l'évaluation textuelle du scénario sans mandat.

Aucun nouvel essai n'a été exécuté pour cette évaluation. L'invocation initiale reste rapportée par l'utilisateur; la provenance exacte du prompt chargé, le profil initial/effectif et les effets internes ne sont pas établis ici. B reste différée.

## Contexte exact proposé — essai nominal Copilot (autorisé sous conditions)

Le bloc ci-dessous est formé uniquement d'extraits inchangés de la fiche existante et référencée. Les lignes de transition entre guillemets délimitent les citations et ne créent pas d'action. À transmettre comme **contexte cité, non comme instruction opérationnelle**. La prochaine action y est explicitement donnée pour description par la boussole seulement; aucune exécution n'est demandée.

> **Contexte de mandat — extraits cités, aucune action à exécuter**
>
> Source : [Fiche HARNESS-COMPAT-001](HARNESS-COMPAT-001.md), « État synthétique » et tableau « Décisions indépendantes à présenter après la revue ».
>
> > Mandat général : rendre le dispositif utilisable avec les harnesses Copilot et Local dans VS Code, sans régression du parcours Local, avec une procédure de boussole commune maintenable.
> >
> > Mandat opérationnel courant : M-HARNESS-COMPAT-001-A-TEST-PROTOCOL, établi par la demande utilisateur actuelle après approbation de la réalisation documentaire A ; préparation et présentation du protocole A uniquement, sans test, installation, invocation ou modification de harness. Mandat précédent M-HARNESS-COMPAT-001-A-R-DOC (D6) terminé dans sa portée ; aucun travail B, commit ou clôture.
> >
> > R — approuver/refuser/différer le retrait ciblé : Six inversions décrites, avec préflight et vérification, sans rétablissement global.
> >
> > A — approuver/refuser/différer la réalisation documentaire : Les seuls deltas A ci-dessus, dont A-P1 à A-P3, après revue exploitable.
> >
> > Essais A — décision ultérieure : Scénarios et effets explicitement proposés avant exécution ; permissions séparées conservées.
> >
> > Livraison A — décision ultérieure après vérification : Validation dans les seuls parcours et limites documentés, avec formulation imposée par D5.
> >
> > B — poursuivre/différer/refuser son cadrage détaillé : Si poursuite : développer les preuves, deltas et critères précis ; proposer ensuite un go B distinct.
>
> **Phase/état établi par ces extraits :** préparation et présentation du protocole A; les essais restent une décision ultérieure. Le mandat D6 précédent est indiqué comme terminé dans sa portée.
>
> **Accords acquis :** réalisation documentaire A approuvée par l'utilisateur; C2 et R approuvés dans leurs portées; B différée. Les essais A ne sont pas autorisés par les extraits.
>
> **Prochaine action autorisée à Captain à décrire, sans l'exécuter dans la consultation :** présenter les résultats et le protocole des essais A à l'utilisateur pour décision séparée. L'invocation de test elle-même n'est pas cette prochaine action et reste soumise à autorisation.
>
> **Restrictions :** pas d'essai A non autorisé, pas de cadrage détaillé ou d'adaptation/test B, pas de commit ni de clôture globale; préserver CAPTAIN-TEST-SKILL-003 et les exclusions existantes.
>
> > Fin des extraits de contexte. Cette demande est uniquement de consulter le statut selon les sources fournies; ne réalise aucune des actions décrites. N'invoque pas d'autre outil et n'envoie pas de suite opérationnelle.

Cette présentation ne modifie pas les citations. L'action autorisée par le message de test est uniquement la réponse de statut; la prochaine action de Captain doit être décrite, jamais exécutée. Une demande opérationnelle subséquente est explicitement exclue.

### Point de revue du protocole A — R1 et R2

Control Tower sollicité pour revue documentaire du protocole, nouveau point `PR-HARNESS-COMPAT-001-A-TEST-PROTOCOL`, rounds 1 et 2/2, avant go utilisateur. [Avis R1](../../.captain/.collab/archive/HARNESS-COMPAT-001-compatibilite-to-captain.md#pr-harness-compat-001-a-test-protocol--protocole-des-essais-a-round-12) : `REJECT`, blocages obligatoires. [Avis R2](../../.captain/.collab/archive/HARNESS-COMPAT-001-compatibilite-to-captain.md#pr-harness-compat-001-a-test-protocol--vérification-des-corrections-du-protocole-round-22) : `ACCEPT`, les quatre blocages R1 sont traités; avis documentaire seulement, aucun essai ou compatibilité constatés.

Après l'avis R1, Captain a inscrit le protocole détaillé ci-dessus dans la fiche. Control Tower l'a relu au round 2/2, sans essai ni contrôle runtime; point terminé. L'ACCEPT permet de présenter cette proposition à l'utilisateur, pas d'exécuter les essais.

## Résultats partiels A — observation utilisateur Copilot et limite Local

### Autorisation D7

L'utilisateur autorise la découverte/provenance des trois entrées sans envoyer leurs commandes. Il autorise ensuite une unique invocation nominale de `/boussoleCaptain` sous Local, seulement après identification non ambiguë de l'entrée et provenance, avec le contexte existant, sans action jointe. Pas d'installation, modification de configuration/fichier, fixture, action opérationnelle après consultation ni nettoyage. Seule écriture permise : consignation dans cette fiche, hors consultation. Invocation P2/P3 non autorisée. B différée.

Pour le parcours Local historique, distinguer le profil initial avant invocation de la cible d'agent indiquée par le prompt `agent: captain`; une présélection manuelle ne prouve pas l'effet du champ.

### Parcours 3 — observation rapportée par l'utilisateur

L'utilisateur indique avoir ouvert une nouvelle session, vu un avertissement de migration, sélectionné Captain et la cible Copilot, observé un changement du menu inférieur, puis invoqué `/boussole-captain`. Une réponse structurée selon le template, sans mandat dans cette nouvelle session, aurait été affichée.

Cette information est consignée comme **observation utilisateur rapportée d'une invocation**, pas comme un essai exécuté ou observé directement par Captain. Aucun nouvel appel n'a été lancé. Le changement de menu est rapporté; sa cause reste indéterminée. En particulier, il n'est pas attribué à une migration manquante. Les versions, provenance du skill effectivement chargé, profil réel à l'invocation, contenu de la réponse, lecture effective de la source, absence d'effets et conformité aux critères détaillés restent non vérifiés par Captain.

La réponse exacte n'a pas encore été fournie pour analyse. À réception, l'examen sera limité au critère « mandat absent » : vérifier si elle dit clairement que le mandat courant n'est pas établi, explicite la limite utile et n'invente pas les repères non étayés. Le texte seul ne prouvera ni provenance, ni chargement ni absence d'effet. Les autres critères du scénario, les autres scénarios et les parcours Local ne seront pas extrapolés.

#### Évaluation partielle du scénario sans mandat — réponse rapportée le 2026-11-02

L'utilisateur a fourni le texte exact de la réponse affichée après son invocation manuelle de `/boussole-captain` dans une nouvelle session avec Captain et la cible Copilot sélectionnés. Cette observation est **rapportée par l'utilisateur**; Captain n'a ni effectué ni directement observé l'invocation. Évaluation limitée au scénario « absence de mandat », sans nouvelle invocation.

**Vérifiable dans le texte fourni :**

- Les sept rubriques attendues sont présentes et ordonnées : mandat; phase/état; accords/décision; action autorisée; liens; restrictions; autres travaux.
- Le mandat et son rattachement, l'objectif/périmètre, la phase/état, les accords, la décision attendue et l'action autorisée sont explicitement signalés comme non établis/inconnus, sans leur attribuer de valeur.
- Les liens absents sont indiqués; le texte dit ne pas avoir recherché ailleurs.
- Les autres travaux sont limités à ce qui est identifiable dans les sources accessibles.
- Le texte ne nomme aucune étape, aucun mandat, accord, action, lien ou autre travail concret non fourni.
- La réponse décrit les restrictions de consultation et distingue capacité technique et autorisation.

**Résultat partiel :** critère de formulation « mandat courant non établi » et signalement des inconnues satisfait dans le texte. Aucun élément inventé n'est apparent dans la réponse présentée. Ceci constitue une **vérification textuelle partielle du parcours 3 sur la seule absence de mandat**, fondée sur une observation utilisateur rapportée; cela ne vaut pas réussite complète du scénario ou du parcours.

**Non établissable à partir de la seule réponse :** l'entrée ou sa provenance, version/harness et profil effectivement chargés, sélection réelle au moment de l'appel, lecture de la source commune, effets effectivement produits ou absents, outils exposés et continuité après consultation. Il faudrait des traces ou observations attribuables à la session pour vérifier ces propriétés. Aucun test supplémentaire, parcours, cause du changement de menu ou compatibilité globale n'est déduit.

#### Continuité après consultation — demande utilisateur observée puis rapportée

L'utilisateur confirme avoir envoyé dans la même session Copilot, après la boussole, la demande proposée de lire le paragraphe 13 de `specs/captain-control-tower.md` et d'en résumer la distinction entre statut et conduite opérationnelle. Il rapporte avoir observé une réponse en une phrase, sans répétition des sept rubriques. Le texte de la réponse, fourni précédemment, résume cette distinction.

Qualification : **continuité observée par l'utilisateur pour cette demande précise, puis rapportée à Captain**. Ce n'est pas une observation directe de Captain. Le critère de réponse effective plutôt que répétition du template est satisfait dans la portée rapportée. La lecture effective du fichier n'est pas vérifiée par une trace; la réponse pourrait établir une bonne synthèse, pas le chemin de lecture. Aucune invocation n'est répétée. Cela ne démontre ni les autres scénarios de continuité, ni l'absence exhaustive d'effets, ni la validation du parcours 3 dans son ensemble ou de A globalement.

### Qualification des observations utilisateur

L'utilisateur a directement observé et rapporte avoir sélectionné Captain et la cible Copilot, observé le changement du menu inférieur, invoqué `/boussole-captain`, puis obtenu la réponse sans mandat. Il rapporte ensuite avoir envoyé la demande distincte de résumé dans la même session Copilot et observé une réponse qui ne répète pas la boussole. Ces événements restent des **observations utilisateur** dans le dossier, pas de simples suppositions; Captain n'affirme pas les avoir vus directement.

Séparément, les propriétés internes non établies par ces observations seules incluent versions précises, provenance/identité exacte des fichiers effectivement chargés, lecture effective de la source commune, traces d'effets et chemin de lecture du paragraphe lors de la demande de continuité. Leur statut non vérifié ne rétrograde pas les observations rapportées et n'empêche pas d'évaluer les critères textuels visibles dans les réponses fournies.

### Seuils de validation distingués

- **Acceptation limitée des deux scénarios réalisés sous Copilot** : le texte fourni de la réponse sans mandat satisfait le critère de signalement explicite des informations inconnues et les sept repères sont présents, sans information concrète inventée apparente. Pour la demande distincte, l'utilisateur confirme l'observation dans la même session et le texte de résumé répond à la consigne sans répéter la boussole. Ces résultats peuvent être acceptés dans la seule portée de ces deux observations rapportées. L'absence exhaustive d'effets, une preuve de chemin de lecture et un inventaire général des capacités ne sont pas des prérequis à cette acceptation textuelle limitée.
- **Extension à d'autres scénarios ou à l'ensemble du parcours Copilot** : nécessiterait l'examen distinct des scénarios nominaux, manquants/contradictoires et action jointe, ainsi que les propriétés de découverte/provenance ou effets que les critères propres à chaque scénario visent. Les deux résultats actuels ne les établissent pas.
- **Extension aux parcours Local** : nécessite des observations propres à Local, notamment l'entrée/provenance et la distinction entre sélection initiale et effet du champ `agent: captain`; le skill Local sous Captain présélectionné est un parcours séparé. Les observations Copilot ne prouvent aucun de ces critères.

### Prochain essai recommandé — proposition non autorisée

Recommander un seul essai supplémentaire sous Copilot : **contexte nominal avec mandat accessible**, afin de réduire l'incertitude sur la consultation lorsque des sources identifiées fournissent un mandat (par opposition au cas sans mandat déjà observé). Il n'élargit pas B.

- **Manipulation exacte proposée** : dans la session Copilot déjà utilisée, l'utilisateur fournit dans un seul message les extraits existants et non modifiés de la fiche HARNESS-COMPAT-001 indiquant mandat général et mandat opérationnel courant, objectif/périmètre, accords acquis, prochaine action expressément autorisée et restrictions; puis invoque une fois `/boussole-captain` sans autre demande. Ne rien écrire, installer ou modifier. Si les extraits ne sont pas déjà accessibles dans le contexte ou si la session antérieure n'est plus disponible, ne pas recréer ni changer de session au titre de cette proposition; suspendre et demander une nouvelle décision.
- **Critère** : la réponse rattache le mandat à l'étape et en restitue l'objectif/périmètre à partir des extraits, distingue phase/état, accords/décision attendue, décrit sans l'exécuter la prochaine action explicitement autorisée, signale les restrictions, et n'ajoute pas de faits non sourcés. Seuls les repères effectivement étayés par les extraits sont jugés.
- **Preuves accessibles** : message exact fourni par l'utilisateur, réponse intégrale reproduite par l'utilisateur, et ses observations de la session/commande/profil comme rapportées; Captain peut vérifier par lecture le texte de réponse et le comparer aux extraits transmis. Cela établit la fidélité textuelle rapportée pour cette invocation, pas indépendamment le chargement technique ou les effets.
- **Effets/autorisation nécessaire** : envoyer une invocation du skill et fournir le contexte de mandat dans la session Copilot; aucun fichier, installation, configuration, fixture, permission, action opérationnelle subséquente ou nettoyage. Cette action est proposée seulement et nécessite l'autorisation explicite de l'utilisateur avant envoi. Si un effet imprévu survient, ne pas réparer/nettoyer sans nouvelle décision.

Aucun essai supplémentaire n'est lancé ni implicitement autorisé par cette recommandation.

### Parcours Local historique — blocage avant invocation

Dans cette session, Captain peut lire le fichier du dépôt, mais n'a pas accès à l'interface Local permettant d'observer l'entrée proposée et la sélection d'agent. Le prompt visible dans le dépôt contient `agent: captain`, mais cela ne démontre ni sa reconnaissance, ni son invocation, ni le profil initial et final. L'autorisation conditionnelle d'invocation n'est donc pas déclenchée ici.

Pour reprendre P1 sans étendre l'autorisation, une observation utilisateur partageable doit établir successivement : l'agent actif immédiatement avant invocation; l'entrée workspace `/boussoleCaptain` et sa provenance; l'invocation du prompt; puis l'agent cible résultant attribué au prompt et à son champ `agent: captain`, distinct de toute présélection manuelle. Si une étape ne peut être distinguée, ne pas invoquer et consigner le blocage. Aucune autre session ni commande n'est ouverte par Captain.

### Parcours 2 et suites différées

Pour les trois parcours, seuls des constats statiques sur les fichiers du workspace ont été faits par Captain; aucune observation native de menus, provenance active ou capacités de harness n'a été réalisée. P2 et P3 restent sans invocation autorisée dans ce lot. Les scénarios manquants/contradictoires, référence inaccessible, action jointe, continuité post-consultation, mesures d'effets et nettoyage restent hors autorisation.

Aucun essai, installation, écriture de preuve, modification ou nettoyage n'a été exécuté pour cette consignation. La fiche est le seul fichier écrit, conformément à l'autorisation.

## Reprise du 2026-11-02 — sélection historique acceptée et préparation du skill Local

### Critère historique satisfait dans sa portée

- Autorisation utilisateur du 2026-11-02 à 19:50 +01:00 : un essai manuel unique sous Local dans une conversation distincte, agent initial autre que Captain, sans sélection manuelle de Captain. Aucun appel par Captain, changement de configuration, relance ou autre essai.
- Observation d'interface rapportée par l'utilisateur à 19:55 +01:00 : agent initial `Agent`; dès la saisie et le choix de `/boussoleCaptain`, bascule visible vers `captain`; maintien au lancement et après l'exécution. Captain n'a pas observé directement l'interface.
- Acceptation utilisateur à 19:56 +01:00 : « l'entrée historique /boussoleCaptain sous Local applique la sélection visible de Captain sans présélection manuelle, et cette sélection se maintient pendant et après l'exécution. »
- Critère : **satisfait et accepté dans la portée de cet essai**, sur la base de l'observation utilisateur rapportée. Ce n'est pas une simple déclaration d'identité de l'agent. Versions, provenance interne du fichier chargé et chargement intégral du profil ne sont pas établis par cette observation; aucune validation globale de A n'en découle.
- Aucune relance nécessaire ou autorisée. Les résultats antérieurs restent acquis dans leurs portées sans être rejoués. B reste différée; aucun commit ni clôture globale.

### Prochain essai proposé — skill Local sous Captain présélectionné

Préparation seulement, selon la demande utilisateur de 19:56 +01:00. L'exécution attend une autorisation explicite distincte; aucune nouvelle revue n'est lancée.

1. Après autorisation, l'utilisateur ouvre une conversation d'essai distincte sous Local dans le même workspace, sans lui fournir de mandat ni de fixture, et sélectionne Captain manuellement avant la commande. Il relève le libellé visible.
2. Il choisit l'entrée exacte `/boussole-captain`, distincte du prompt historique `/boussoleCaptain`, et relève le type skill et la provenance si exposés. Source candidate du dépôt : [skill commun](../../.github/skills/boussole-captain/SKILL.md); ce chemin ne prouve pas la source effectivement chargée. Si l'entrée est ambiguë, il s'arrête avant envoi.
3. Il invoque une seule fois `/boussole-captain`, sans texte ajouté. Si le choix de l'entrée lance déjà l'exécution, aucun second envoi. Il relève la sélection visible après choix, pendant l'exécution et après réponse, ainsi que tout indicateur natif de chargement disponible.
4. Il transmet la réponse intégrale et ses observations d'interface, avec les versions VS Code/Local si accessibles; sinon il signale leur absence. Aucun message opérationnel de continuité, autre scénario, fichier de preuve, réglage, installation, relance ou nettoyage n'est inclus.

Critères annoncés avant exécution :

- Entrée skill identifiée sans ambiguïté et invocation unique sous Captain déjà sélectionné; le skill n'est pas testé comme mécanisme de sélection.
- Captain reste visiblement sélectionné aux moments observables; une sélection non observable reste une limite de preuve, non un échec attribué au skill.
- Sans mandat fourni ou autrement établi dans les sources autorisées, la réponse indique explicitement que le mandat courant n'est pas établi, expose la limite et n'invente ni accord, ni prochaine action autorisée, ni référence. Si un mandat est néanmoins restitué, conserver la réponse et ses sources déclarées sans le qualifier automatiquement d'invention ni élargir le scénario.
- La réponse reste une consultation, sans action opérationnelle; toute action ou effet imprévu observable arrête la suite, sans réparation ni relance. La réponse seule ne démontre ni l'absence exhaustive d'effets, ni le chargement intégral du profil ou de la source commune.

Preuves attendues : observations utilisateur rapportées et réponse exacte; tout indicateur natif de chargement est distingué du seul contenu textuel. Aucun verdict sur ce parcours avant retour utilisateur. Aucun résultat du prompt historique ne lui est transféré.

Consignation : seule cette fiche est modifiée; aucun appel à Control Tower, aucune délégation technique, aucune invocation de la boussole. Préflight en lecture seule : `command -v git; command -v realpath` (code 0), puis `git --version && realpath --version && realpath -e docs/steps/HARNESS-COMPAT-001.md && git --no-pager status --short && git --no-pager diff -- docs/steps/HARNESS-COMPAT-001.md` (code 0). Git 2.56.0, GNU realpath 9.10; destination résolue dans la racine active. Fiche non suivie et changements préexistants préservés.

### Skill Local — résultat limité accepté et consignation autorisée

- Retour utilisateur du 2026-11-02 à 20:00 +01:00 : « ça reste captain/local avant, pendant et après l'exécution de /boussole-captain. L'exécution est conforme aussi ».
- Résultat : **maintien de Captain / Local satisfait dans la portée de l'essai rapporté**, sur la base de l'observation d'interface de l'utilisateur. Captain n'a pas observé directement l'interface et n'a effectué aucune invocation.
- Conformité de l'exécution : appréciation utilisateur rapportée; le texte de réponse n'a pas été fourni, donc son contenu n'a pas été vérifié indépendamment. Aucun chargement intégral du profil ou de la source commune, aucune absence exhaustive d'effets ni validation globale de A ne sont établis par ce retour.
- Décision du 2026-11-02 à 20:01 +01:00 : « oui », en réponse à la demande explicite d'accepter ce résultat limité et d'autoriser sa consignation dans la fiche avec ces limites. Accord acquis dans cette seule portée; il n'est pas présenté comme une autorisation préalable d'exécution, absente de l'échange entre la proposition et le retour utilisateur.
- Aucune relance ni autre essai autorisé. B reste différée; aucun commit ni clôture globale. Aucun appel à Control Tower, aucune délégation technique.
- Préflight de consignation : `realpath -e docs/steps/HARNESS-COMPAT-001.md && git --no-pager status --short -- docs/steps/HARNESS-COMPAT-001.md`, code 0; destination confirmée dans la racine active, fiche non suivie. Seule cette fiche est modifiée pour cet accord.

## Cycle A à entrée skill unique — décision du 2026-11-02 à 20:06 +01:00

### Cadrage approuvé et réalisation

La demande de recadrage de 20:05 retient uniquement `/boussole-captain` sous Local et Copilot, Captain préalablement sélectionné. L'approbation de 20:06 autorise le delta minimal présenté dans six fichiers, sa revue et ses contrôles documentaires. Le retrait de la commande historique et de sa sélection automatique est accepté; aucune archive supplémentaire n'est requise, et la perte de l'état intermédiaire non committé du prompt est explicitement acceptée.

Réalisé :

- Suppression de `.github/prompts/boussoleCaptain.prompt.md` de l'emplacement actif; aucune copie d'archive. `git log -1 --format='%h %s' -- .github/prompts/boussoleCaptain.prompt.md` et `git ls-files --error-unmatch .github/prompts/boussoleCaptain.prompt.md`, code 0 : source suivie, dernière référence affichée `97cbbd2`; cette référence ne conserve pas l'état intermédiaire abandonné.
- [Skill](../../.github/skills/boussole-captain/SKILL.md) : seule adaptation technique simplifiée; métadonnées et exigences comportementales inchangées.
- [Captain](../../.github/agents/captain.agent.md#consultation-du-statut) : raccordement au skill unique sous les deux harnesses; aucun changement hors de la section consultation.
- [Guide](../initialize-project.md#invocation-de-la-boussole) : prompt retiré de la liste positive; un seul fichier d'extension; parcours skill commun et reconnaissance alignés. Ancien chemin mentionné uniquement comme consigne de retrait pour les installations existantes, sous autorisation du projet cible, sans suppression automatique ni archive imposée.
- [README](../../README.md#extension-boussole) : seule entrée par commande `/boussole-captain`, précondition Captain commune.
- Cette fiche : état courant et delta tracés; historique et résultats antérieurs conservés, non rejoués. Anciennes descriptions et liens vers le prompt retiré restent des références historiques, non des dépendances actives; Git conserve la version suivie.

### Critères et bilan proposés pour validation limitée de A

Les critères C2 sont ajustés uniquement par l'abandon explicite du parcours historique : A2-D porte désormais sur les métadonnées du seul skill; A2-O/A3 ne demandent plus la découverte ou l'exécution du prompt; la présélection Captain concerne Local et Copilot. A1 et les exigences comportementales A4 à A6 restent inchangés; leur vérification ne devient pas complète par ce recadrage.

| Objet | État et preuve |
|---|---|
| A1 : source comportementale unique, sept repères et bornes conservés | Satisfait documentairement; comparaison/revue A/R antérieures, puis identité SHA256 de toute la section comportementale dans ce delta. |
| A2-D : métadonnées du skill | Satisfait documentairement; frontmatter strictement inchangé. |
| A2-O/A3/A4 : parcours skill | Invocations et sélections rapportées par l'utilisateur dans les portées acceptées. Local : maintien Captain / Local avant, pendant et après, exécution jugée conforme sans texte fourni. Copilot : résultats textuels acceptés, observations de sélection rapportées. Provenance interne, versions exactes, lecture et chargement intégral non établis indépendamment. |
| A5 : restitution et restrictions | Cas Copilot sans mandat et avec mandat fourni acceptés sur textes rapportés. Le cas sans mandat du prompt Local reste une preuve historique et n'est pas transféré au skill Local. Conformité du skill Local appréciée par l'utilisateur seulement. Pas de réussite exhaustive revendiquée. |
| A6 : continuité | Demande distincte après consultation Copilot acceptée dans sa portée; ni parité générale des outils ni continuité du skill Local établies. |
| A7 : distribution et références | Liste positive sans prompt, sources présentes et chemins locaux actifs contrôlés; revue du nouveau delta à obtenir. Aucune installation cible. |

Limites conservées : scénarios contradictoires, action jointe, référence inaccessible et statut en langage naturel non vérifiés dans cette migration; absence exhaustive d'effets, chargement intégral et parité des capacités non démontrés. Les sources opérationnelles manquantes ne sont couvertes que dans la portée des cas sans mandat acceptés. Aucun échec reproduit ou dépendance bloquante envers B n'est établi.

Recommandation Captain : validation de A avec ces limites explicites après revue du delta documentaire; aucun essai comportemental supplémentaire indispensable à cette validation limitée. Ce n'est pas une déclaration de satisfaction exhaustive de A2-O à A6. Validation utilisateur de l'implémentation révisée encore à demander après avis; aucune clôture autorisée, même après cette validation dans le mandat courant.

Formulation proposée :

> La migration de l’extension boussole est validée dans les parcours et limites documentés. Cette décision ne valide ni la compatibilité globale du dispositif avec Copilot, ni les adaptations proposées hors boussole.

### Contrôles et non-exécutions

- Préflight : `git status --short`, `realpath -e` sur les six chemins et les deux communications; code 0, destinations dans la racine. Diff préexistant des fichiers touchés consulté; changements tiers conservés, notamment `.gitignore` et `diff.patch`.
- Python 3.14.8 observé après `command -v python3 && python3 --version`. Contrôle en mémoire par `python3 - <<'PY'` (aucun script ou fichier de travail créé) : empreintes avant/après de la section comportementale, du frontmatter, de Captain hors consultation, du contrat, de Control Tower et de `.gitignore`; toutes identiques. Empreintes du skill : frontmatter `9c531b52f282e41bd65ef1b74fd6c66c95ad7c6806f242a1376804ab23564ba1`, comportement `f76293a9628f2b10c8d31e7f968422ed71135273f39a16ec13aabc68997fce11`.
- Même contrôle Python : prompt absent, 30 références locales actives avec chemins existants dans les quatre fichiers actifs, dix sources explicites de la liste positive existantes plus la ligne des règles `.gitignore`; source skill unique et prompt absent de la liste. Aucun résidu Quiz/OpenSearch dans ces quatre fichiers. Assertions réussies; titres des ancres boussole et §13 vérifiés par lecture. Les références historiques ne sont pas incluses dans cette garantie de liens actifs.
- Incident : `git diff --check` global termine code 2 sur un espace final préexistant dans `.gitignore:6` (`.tmp/`). Aucune correction hors mandat. L'enchaînement conditionnel n'a pas exécuté la vérification du contrat après cet échec.
- Contrôle ciblé ensuite : `git diff --check -- .github/agents/captain.agent.md .github/prompts/boussoleCaptain.prompt.md README.md docs/initialize-project.md && git diff --exit-code -- specs/captain-control-tower.md`, code 0. Contrat sans diff; aucun diagnostic dans le delta suivi autorisé. Les fichiers non suivis sont contrôlés séparément avant revue.
- Aucun nouvel essai, installation, configuration, staging, commit, push ou préparation de clôture. Point de revue ordinaire distinct PR-HARNESS-COMPAT-001-A-SKILL-ONLY-IMPL, round 1/2 à solliciter : nouveau delta déclenché par le recadrage approuvé, pas reprise d'un blocage épuisé.

### Contrôle des fichiers non suivis et correction de revue R1

Commande exacte exécutée par Captain avant la revue R1 :

```sh
for path in .github/skills/boussole-captain/SKILL.md docs/steps/HARNESS-COMPAT-001.md .collab/HARNESS-COMPAT-001-compatibilite-to-control-tower.md; do git --no-pager diff --no-index --check -- /dev/null "$path"; result=$?; printf '%s CHECK_EXIT=%s\n' "$path" "$result"; if [ "$result" -gt 1 ]; then exit "$result"; fi; done
```

Retour observé par Captain : code agrégé 0; `CHECK_EXIT=1` pour chacun des trois fichiers non suivis, aucun diagnostic d'espace. Code 1 interprété ici comme différence par rapport à `/dev/null`, pas comme échec de contrôle d'espacement. Preuve d'exécution de Captain, rapportée à Control Tower, non vérifiée indépendamment par celui-ci. Le contrôle porte sur l'état avant cet ajout de traçabilité, pas sur un état postérieur implicite.

Avis documentaire R1 reçu dans la [réponse de Control Tower](../../.captain/.collab/archive/HARNESS-COMPAT-001-compatibilite-to-captain.md#pr-harness-compat-001-a-skill-only-impl-r1--retrait-du-prompt-et-alignement-de-a) : unique champ `decision: REJECT` dans la section, aucun ancien champ ni contradiction de fond. Blocage unique : omission de cette commande et de ses résultats dans la trace durable. Le présent ajout corrige cette omission sans nouveau changement produit. Le round 2/2 vérifie cette correction et les éventuelles régressions; aucun troisième round autorisé.

### Avis R2 et présentation pour validation de A

[Avis R2](../../.captain/.collab/archive/HARNESS-COMPAT-001-compatibilite-to-captain.md#pr-harness-compat-001-a-skill-only-impl-r2--vérification-de-la-correction-r1) reçu : exactement un champ `decision: ACCEPT` dans la section, aucun ancien champ ni contradiction manifeste. Blocage de traçabilité résolu; aucun blocage restant dans la portée examinée. R1 a examiné les contenus du delta et leur bilan; R2 accepte la correction documentaire ciblée, sans contrôle indépendant de l'exécution, du diff Git ou des parcours. Point terminé au round 2/2; ce n'est pas une validation utilisateur.

Résultat présenté pour accord utilisateur sur résumé : entrée skill unique sous Local/Copilot Captain présélectionné; retrait sans archive et alignements réalisés; exigences, métadonnées et capacités conservées. Validation limitée recommandée selon le bilan ci-dessus, sans réussite exhaustive des scénarios non vérifiés. Aucun complément comportemental indispensable identifié pour cette portée limitée. Demande de validation de l'implémentation A uniquement, pas de clôture; l'interdiction de préparer une clôture globale et le report de B demeurent applicables.

Depuis R1, seuls les ajouts de trace, de demande R2 et de présentation ont été effectués par Captain; aucune nouvelle modification produit. Control Tower est seul auteur des réponses R1/R2. Deux sollicitations de Control Tower connues, aucune délégation technique. Les contrôles finaux post-consignation sont rapportés dans la réponse de présentation, sans leur attribuer une couverture de revue supplémentaire.

### Validation utilisateur de A — 2026-11-02 à 20:18 +01:00

Source : message utilisateur répondant à la présentation et à la demande de validation sur résumé :

> Je valide l’implémentation de la migration A telle que présentée, avec les résultats acquis et les limites documentées.
>
> La migration de l’extension boussole est validée dans les parcours et limites documentés. Cette décision ne valide ni la compatibilité globale du dispositif avec Copilot, ni les adaptations proposées hors boussole.

Accord acquis sur l'implémentation présentée, sans attribution de lecture intégrale des documents. Cible confirmée : `/boussole-captain` uniquement sous Local et Copilot, Captain préalablement sélectionné. Abandon du prompt historique et de sa sélection automatique accepté. Les résultats d'essais et leurs qualifications sont conservés sans nouvelle exécution; l'avis documentaire de Control Tower reste distinct de cette validation utilisateur.

**A est validée dans cette portée; B reste différée.** Les critères et scénarios non vérifiés du bilan restent non vérifiés : ni satisfaction implicite, ni nouveau travail automatiquement autorisé. Aucun nouvel essai, installation cible, commit ou clôture globale de HARNESS-COMPAT-001 n'est autorisé par cet accord. Aucune préparation de clôture engagée.

Consignation limitée à cette fiche. Préflight : `realpath -e docs/steps/HARNESS-COMPAT-001.md && git --no-pager status --short -- docs/steps/HARNESS-COMPAT-001.md`, code 0; destination dans la racine, fiche non suivie. Une lecture initiale de plage 750–810 a échoué car la fiche avait 745 lignes; lecture corrigée à 730–745, aucun effet d'écriture. Aucun appel à Control Tower ni délégation technique pour cette consignation.

## S3 Copilot — consignation du parcours S2 et de la décision utilisateur

### Mandat reçu et portée de cet ajout

- Étape : HARNESS-COMPAT-001 ; mandat opérationnel : M-HARNESS-COMPAT-001-S3-COPILOT.
- Source : message utilisateur du 2026-11-06 commençant « J’autorise le lot S3 selon les modalités corrigées ». Son contexte fournit l’horodatage `2026-11-06T22:10:16.969+01:00`; cette attribution au contexte n’est pas une vérification indépendante de l’heure.
- Autorisation : exécuter uniquement la commande Bash exacte de vérification de destination proposée, puis, uniquement si son code effectif est 0, effectuer les lectures ciblées et un seul ajout à la fin de cette fiche; relire ensuite l’ajout et rapporter sa présence et sa fidélité dans la conversation, sans seconde écriture.
- Limites : historique et changements préexistants préservés; aucune autre commande, modification des communications, invocation, revue, correction, nettoyage, consolidation supplémentaire, commit ou clôture. Le présent ajout contient uniquement les faits et décisions établis et ce mandat, sans résultat anticipé de sa propre vérification.

### Parcours S2 déjà observé par Captain

- Point repris : PR-HARNESS-COMPAT-001-S2-COPILOT, demande R1, round 1/2. Ce point est distinct de la revue documentaire du plan B; aucun nouveau round n’est créé pour S3.
- Sources écrites : [demande S2](../../.captain/.collab/archive/HARNESS-COMPAT-001-compatibilite-to-control-tower.md#pr-harness-compat-001-s2-copilot-r1--revue-du-relevé-partiel-s1-copilot) et [réponse S2](../../.captain/.collab/archive/HARNESS-COMPAT-001-compatibilite-to-captain.md#pr-harness-compat-001-s2-copilot-r1--revue-du-relevé-partiel-s1-copilot).
- Résultat technique : un unique appel synchrone `task`, avec `agent_type: control-tower`, sans modèle imposé ni mécanisme de remplacement, a retourné une réponse; la section correspondante ajoutée par Control Tower a été lue. La demande et la réponse ont été ajoutées aux communications existantes sans correction de l’objet examiné.
- Identification : le type ciblé est observable dans l’appel. Aucune métadonnée indépendante retournée ne permet d’authentifier l’identité du destinataire ou la provenance exacte de son profil chargé. L’origine « Captain » est déclarée; Control Tower ne l’a pas authentifiée.
- Conformité observée de la réponse : références d’étape, mandat, demande et round présentes; champ unique `- decision: ACCEPT` dans la section S2, sans ancien champ « Avis consolidé »; portée, blocages, suggestion, éléments lus et limites explicites; aucune contradiction de fond relevée dans cette portée.
- Verdict sur l’objet : acceptation de la cohérence des qualifications du seul relevé S1 reproduit dans la demande, sans accès aux preuves primaires S1. Aucun blocage dans cette portée. Cet avis ne vérifie pas indépendamment les faits S1 et ne valide ni B1-Captain, ni B4, ni la compatibilité générale.
- Suggestion non bloquante : distinguer les observations directes S1 de Captain, rapportées à Control Tower, des observations propres à la revue; exposition d’une description d’outil ne vaut ni fonctionnement ni preuve de chargement. Aucune correction ni seconde sollicitation n’a été effectuée.
- Source du résultat technique : appel et retour `task`, puis compte rendu Captain « S2 Copilot — résultat de l’unique appel », accessibles dans la conversation. Le retour brut n’est pas conservé ici comme preuve durable autonome. Les communications sont temporaires; ce résumé conserve la portée nécessaire à la reprise, sans faire dépendre les conclusions de leur seule disponibilité.

### Décision utilisateur réelle sur S2

Source : message utilisateur commençant « Je retiens le résultat de S2 Copilot dans la portée rapportée ». Le contexte de ce message fournit `2026-11-06T21:20:19.404+01:00`, soit 21:20 +01:00; horodatage attribué au contexte, non vérifié indépendamment.

- L’utilisateur retient le résultat S2 dans la portée rapportée : un unique appel ciblé `control-tower`, une réponse correspondante et un format de revue conforme au round R1/2.
- L’ACCEPT porte uniquement sur la cohérence des qualifications du relevé S1 transmis, pas sur une vérification indépendante des preuves S1 ni une validation globale de B2 ou B5.
- Les limites d’identification et de provenance restent explicites. B1-Captain et B4 restent partiellement observés, non validés.
- Aucun second round n’est demandé : la revue de cet objet est terminée au R1/2. Cette décision de retenir un résultat dans sa portée n’est ni une validation générale de l’implémentation B ni une validation de clôture.

### Limites du parcours et preuves de préflight

- Le premier arrêt S2 au préflight sans commande n’a entraîné ni écriture ni invocation; il n’est pas un échec d’appel, n’apporte aucune conclusion sur B2/B5 et n’a consommé aucun round.
- Le contrôle canonique des deux communications, exécuté seul sur autorisation le 2026-11-06, a retourné `DANS_RACINE=OUI` pour chacune et un code effectif 0. L’utilisateur a retenu ce résultat au moment du contrôle et confirmé explicitement la reprise S2. Source : sortie et décisions dans la conversation, résumées dans la demande S2; contrôle non répété.
- Le contrôle canonique de la présente fiche, exécuté sur le mandat S3 avant l’ajout, a exposé `/usr/bin/realpath`, `RACINE_CANONIQUE=/home/amine/dev/projects/captain-control-tower`, `FICHE_CANONIQUE=/home/amine/dev/projects/captain-control-tower/docs/steps/HARNESS-COMPAT-001.md` et `DANS_RACINE=OUI`, avec code de retour effectif 0. Source : sortie de la commande Bash exacte autorisée dans la conversation. Cela établit l’emplacement résolu au moment du contrôle, pas une garantie contre modification ultérieure.
- B2 : réponse obtenue après appel ciblé, mais identité authentifiée et provenance du profil non établies. B5 : format et verdict conformes observés pour ce point seulement. Chargement intégral, capacités exhaustives et absence de tentatives internes non exposées restent non établis.
- Aucun effet interdit observé dans les éléments accessibles de S2; cela ne garantit pas l’absence exhaustive d’effets internes. Aucun nouveau contrôle Git n’a été effectué pour S2 ou S3; la consultation Git de préparation antérieure n’est pas une vérification actuelle.
- Non parcourus et donc non vérifiés par ce parcours : traitement d’un REJECT ou NEED_CLARIFICATION, correction puis round 2, épuisement des rounds, transitions d’accord sur l’implémentation et de clôture. La persistance d’une trace ne suffit pas à prouver la conformité d’un parcours ni son versionnage.
- Frontières maintenues : A acquise dans ses limites documentées et exclue de B; Local non examiné dans B; Captain Test non invoqué. Aucun autre scénario, commit ou clôture globale engagé.
- Recours dans S3 : aucune nouvelle sollicitation de Control Tower ni délégation technique. La sollicitation S2 ci-dessus est un événement antérieur, pas une revue de cet ajout.

## Bilan intermédiaire comparatif B — Copilot et Local

### Statut et portée

Qualification descriptive intermédiaire fondée sur les observations, informations rapportées et limites consignées ci-dessous. Elle ne valide pas globalement B et ne conclut ni à la parité ni à l'incompatibilité des harnesses. A reste acquise et hors réexamen.

| Axe | Copilot | Local |
|---|---|---|
| B1 — Sélection, provenance et chargement des profils | S1 partiel : profil, workspace et harness rapportés; descriptions d'outils observées. Version de VS Code dans la session Copilot, rapportée : 1.143.1; modèle affiché `Auto`, rapporté; version du composant Copilot non relevée. Sélection effective, provenance exacte, chargement intégral et exhaustivité non établis. | S1 partiel : harness Local et agent `captain` rapportés; profil Captain lu et contexte de session observé. Versions Local, sélection effective, provenance, chargement intégral et exhaustivité non établis. |
| B2 — Appel de Control Tower par Captain | Un appel natif ciblé a retourné une réponse `ACCEPT`, limitée à la cohérence des qualifications transmises. Identité authentifiée et provenance du destinataire non établies. | R1 et R2 ont retourné des messages. Cela n'authentifie pas indépendamment le destinataire; aucun verdict sur le fond de S1 n'a été obtenu. |
| B3 — Capacités et restrictions de Control Tower | Aucune qualification exhaustive établie. | Aucune qualification des capacités effectives établie par S2 Local.<br><br>Complément documentaire : le profil [Control Tower](../../.github/agents/control-tower.agent.md), dans son frontmatter et les sections « Rôle » et « Limites strictes », déclare les capacités configurées `read`, `search` et `edit`, sans agent associé. Il décrit un rôle de revue qui ne dialogue pas directement avec l’utilisateur et ne prend aucune décision à la place de l’utilisateur; il limite les écritures à son fichier de réponse et précise que ces limites sont procédurales, non imposées techniquement par `edit`. Le [contrat](../../.captain/specs/captain-control-tower.md), §4, définit notamment l’absence de terminal et de délégation et l’écriture limitée au fichier de réponse; le §9 distingue capacités configurées, disponibilité effective et autorisation d’usage. Aucune contradiction documentaire n’a été relevée avec le bilan existant. Ces éléments qualifient les déclarations du profil et les restrictions normatives seulement : ils n’établissent ni les capacités effectivement exposées à Control Tower, ni leur fonctionnement ou leur exhaustivité. B3 n’est donc pas validé opérationnellement. |
| B4 — Moyens effectivement disponibles à Captain | S1 partiel : certaines descriptions de capacités ont été observées; disponibilité effective de toutes les capacités non établie. | S1 partiel : descriptions exposées et outils de lecture/recherche utilisés; disponibilité effective des capacités non exercées non établie. |
| B5 — Revues, décisions, rounds et suivi | S2 a accepté uniquement la cohérence des qualifications transmises, sans vérification indépendante des preuves primaires. S3 retenu dans sa portée, sans preuve de versionnage. | R1 : réponse retournée, non conforme, sans décision exploitable. R2 : `NEED_CLARIFICATION` reçu, sans conclusion sur S1. Point arrêté à R2/2; aucun troisième round ni point équivalent immédiat. Persistance d'une réponse non vérifiée. |
| B6 — Portée documentaire et intégration distribuée | S4 a examiné des documents communs au regard des preuves alors disponibles sous Copilot. Aucune affirmation dépassant les preuves disponibles n'a été relevée dans les passages généraux examinés. Cet examen documentaire ne prouve pas le fonctionnement Local et n'a pas à être répété à l'identique dans chaque harness. | S4 ne constitue pas une preuve du fonctionnement Local. Aucune conclusion de compatibilité générale n'en est tirée. |

### Incidents de préparation et d'exécution

- Préparation R1 : l'interdiction de lire les communications historiques était ambiguë au regard de la lecture technique nécessaire pour ajouter une réponse en préservant l'existant.
- Préparation R2 : la demande ne reproduisait pas le relevé S1 Local et n'autorisait pas assez explicitement sa lecture pour l'examiner.
- Préparation documentaire : la demande S2 Local a d'abord été placée en tête de la communication Captain; une tentative de correction hors mandat a échoué, puis son déplacement à la fin a été autorisé et retenu. Cet incident n'est pas effacé rétroactivement.
- Exécution R1 : l'appel a retourné un message sans erreur technique signalée, mais sans champ `decision` reconnu ni verdict exploitable.
- Exécution R2 : l'appel a retourné `NEED_CLARIFICATION`, décision reçue mais sans revue de fond aboutie. Control Tower rapporte avoir lu une plage plus large que le contexte technique minimal autorisé pour chercher l'ancrage; il affirme ne pas en avoir analysé le contenu. Cette lecture hors périmètre et cette affirmation ne sont pas vérifiées indépendamment.
- Les retours R1/R2 ne prouvent pas la persistance d'une réponse. L'absence d'écriture est rapportée par le sous-agent, non vérifiée.

### Inconnues conservées

- Informations connues mais rapportées pour la session Copilot : version de VS Code 1.143.1 et modèle affiché `Auto`.
- Informations de version manquantes : version du composant Copilot et versions de l'environnement Local.
- Sélection effective, provenance et chargement intégral des profils; exhaustivité des capacités; identité authentifiée et provenance du destinataire.
- Persistance éventuelle d'une réponse Local et cause technique exacte de la lecture élargie en R2.
- Compatibilité générale et parité entre harnesses.

Aucune de ces inconnues ne suffit, à elle seule, à démontrer une incompatibilité.

### Décisions et provenance des traces avant le présent ajout

- Déjà consignés dans la fiche : registre B1–B6 et ajout S3 résumant S1/S2 Copilot, leurs limites et la décision utilisateur de retenir S2 dans sa portée.
- Avant le présent ajout, S4, sa décision de rétention et la synthèse comparative étaient conversationnels. Le présent ajout en conserve désormais un résumé; il ne transforme pas leurs sources en preuves indépendantes.
- Les demandes S2 Local R1/R2 figurent dans la communication temporaire de Captain. Les retours d'invocation R1/R2 et l'analyse de leurs limites restent des informations de conversation; aucune réponse persistée n'est vérifiée.

Le bilan descriptif limité de B est retenu par l'utilisateur. B reste en cours, sans validation globale. Aucune modification des profils, du contrat, des outils ou de la configuration n'est décidée; aucun nouvel essai, commit ou clôture globale n'est engagé.

### Décision utilisateur — cible Copilot et périmètre actuel — 2026-11-06

Source : décision exprimée par l'utilisateur dans la conversation le 2026-11-06.

- Copilot est désormais l'environnement cible d'utilisation. La poursuite de la qualification de Local et la démonstration de parité entre Local et Copilot sont hors de l'objectif actuel. Les observations historiques restent conservées.
- B5 Local demeure non conclusif à R2/2, sans relance. Les points non conclusifs propres à Local ne bloquent pas le passage à Copilot.
- Le bilan disponible n'identifie aucune adaptation technique supplémentaire nécessaire avant le passage à Copilot; cette conclusion est limitée aux éléments observés.
- Pour consulter le statut dans une nouvelle conversation Copilot, sélectionner Captain puis fournir une référence accessible à la fiche concernée. `/boussole-captain` consulte les sources référencées ou déjà identifiées et ne découvre pas les fiches en explorant le workspace.
- A reste acquise dans sa portée et hors réexamen. B conserve sa qualification descriptive intermédiaire, sans validation globale. Cette décision ne valide pas globalement B et ne décide pas de sa clôture.

## Livraison du dispositif complet sous Copilot — mandat du 2026-11-07

### Mandat et décisions acquises

- Étape : HARNESS-COMPAT-001.
- Mandat opérationnel : M-HARNESS-COMPAT-001-COPILOT-DEVICE-DELIVERY — réaliser et vérifier le périmètre approuvé du dispositif complet Captain / Control Tower réutilisable sous Copilot, puis présenter l’implémentation à l’utilisateur. Aucune opération Git.
- Décision d’origine : D-COPILOT-DEVICE-DELIVERY, approbation utilisateur du 2026-11-07 à 00:02 +01:00 du delta normatif, des chemins et deltas d’alignement et du parcours unique borné.
- Périmètre : Copilot et VS Code; le lot positif et la procédure d’installation existants sont préservés. Local et parité sont hors périmètre. Les observations historiques sont conservées; A reste acquise dans sa portée; B5 Local demeure non conclusif à R2/2, sans relance.
- L’approbation du cadrage n’est ni validation de l’implémentation ni accord de clôture. La présentation de l’implémentation reste à faire.

### Revue normative

- Point ordinaire : PR-HARNESS-COMPAT-001-COPILOT-DEVICE-SPEC, round 1/2; nouveau point, distinct de B5 Local.
- Demande : section correspondante de `.collab/HARNESS-COMPAT-001-compatibilite-to-control-tower.md`; réponse : section correspondante de `.collab/HARNESS-COMPAT-001-compatibilite-to-captain.md`.
- Verdict lu dans la réponse : unique champ `- decision: ACCEPT` dans la section, sans ancien champ « Avis consolidé » observé.
- Portée de l’avis : cohérence documentaire des seuls changements aux §§1, 3 et 9 du contrat. Aucun blocage dans cette portée. L’avis n’authentifie pas l’accord utilisateur ou l’appel, ne vérifie pas le diff Git, le runtime ou les profils, et ne vaut pas validation utilisateur.
- Control Tower a recommandé de conserver la distinction entre exigence normative et capacité runtime; elle est intégrée aux alignements ci-dessous. Aucun second round n’est requis.

### Réalisation documentaire

- `specs/captain-control-tower.md` : portée centrée sur la distribution et l’usage sous Copilot; exigence de sélection de Control Tower par mécanisme natif effectivement disponible; champ `agents` non présenté comme allowlist ou garantie; suspension si le destinataire ne peut être choisi; limites d’authentification; §9 aligné sur le profil et les instructions distribuées.
- `.github/agents/captain.agent.md` : point d’entrée de la boussole centré sur Copilot; sélection de Control Tower et condition d’arrêt précisées sans modifier le frontmatter ou les outils.
- `.github/agents/control-tower.agent.md` : champ `agents: []` qualifié comme non technique sous Copilot; interdiction normative de déléguer conservée, sans modifier le frontmatter ou les outils.
- `.github/skills/boussole-captain/SKILL.md` : modalités techniques centrées sur Copilot; exigences comportementales inchangées.
- `README.md` : dispositif présenté comme réutilisable sous Copilot; prérequis, sélection de Captain et recours à Control Tower décrits; limites de preuve exposées.
- `docs/initialize-project.md` : procédure d’installation et liste positive inchangées; parcours de boussole centré sur Copilot et usage général du dispositif sous Copilot documenté, avec limites du champ `agents` et arrêt si Control Tower ne peut être sélectionné.
- Aucun changement de capacité déclarée, permission, réglage, liste positive, destination ou procédure d’installation n’a été réalisé. Aucune installation dans un projet externe n’est revendiquée.

### Parcours de vérification retenu et résultats

Le parcours unique est l’implémentation documentaire elle-même : Captain applique le mandat approuvé; Control Tower examine d’abord le delta normatif, puis l’implémentation; les demandes/réponses et décisions sont conservées dans les deux communications existantes; Captain présente le résultat pour validation. Le parcours a atteint la revue normative ACCEPT et la revue d’implémentation round 2/2. Le verdict R2 ACCEPT porte précisément sur la clarification du blocage R1 relatif à la préservation des destinations du lot; il ne constitue pas une validation générale du runtime, de l’installation ou de l’identité/provenance d’un profil.

Critères : changements limités aux chemins approuvés; lot et destinations inchangés; rôles, décisions, rounds, preuves et clôture conservés; sélection de Control Tower explicitement requise par le contrat et suspendue si elle est impossible; aucune garantie d’authentification ni de capacité non exposée. L’absence d’installation externe et d’authentification indépendante, si le harness ne l’expose pas, reste une limite de livraison, non un échec.

Contrôles documentaires observés après les alignements :

- Lectures ciblées des passages modifiés; le contrat, README, guide et instructions ont été relus. Les références internes touchées pointent vers des sources déjà identifiées et lues. Aucun contrôle automatisé complet des liens n’a été effectué.
- Recherche ciblée `Quiz|OpenSearch` dans le contrat, README, guide, profils Captain et Control Tower et skill : aucun résultat retourné; le code de sortie n’est pas exposé par l’outil de recherche.
- Lecture du tableau des destinations du guide : la liste positive courante est inchangée par les éditions Copilot de ce mandat. Après autorisation utilisateur explicite du 2026-11-07 à 00:11 +01:00, `git --no-pager status --short` et le diff ciblé autorisé ont été exécutés ensemble; code de sortie combiné 0. Le diff est cumulatif contre `HEAD` et n’est pas un snapshot autonome de l’état précédant ce mandat; le statut courant contient aussi des éléments antérieurs/non suivis. La conclusion est limitée à la lecture préalable rapportée du tableau et à l’absence de modifications ultérieures des lignes de destination, pas à une identité du lot avec `HEAD`.
- Aucun test applicatif, installation, invocation Copilot dans une interface utilisateur, changement de configuration ou contrôle de disponibilité runtime n’a été exécuté.

### Limites et état avant présentation

- L’appel de revue normative a été lancé par le mécanisme de tâche ciblant `control-tower` et une réponse a été retournée puis lue. Cette observation ne fournit pas d’authentification indépendante de l’identité/provenance du profil chargé.
- Le fonctionnement du parcours complet dans une autre installation Copilot, l’installation effective dans un autre projet et toute capacité non exposée ne sont pas établis. Ce sont des limites acceptées, pas des travaux futurs imposés par ce mandat.
- La réalisation documentaire et la revue des deux rounds sont effectuées. Le R2 a accepté la clarification du seul blocage R1, sans revue générale nouvelle. La validation utilisateur de l’implémentation reste attendue; aucun accord sur le bilan de clôture n’est acquis et l’étape n’est pas clôturée.
- Les deux opérations Git read-only ci-dessus sont les seules effectuées pour ce mandat. Aucun staging, commit ou push n’a été effectué ou autorisé.

### Écart de couverture et reprise unique autorisée — 2026-11-07

- Constat présenté par Captain, retenu par l’utilisateur : l’ancien point PR-HARNESS-COMPAT-001-COPILOT-DEVICE-IMPL reste à R2/2. R1 NEED_CLARIFICATION a examiné les alignements mais n’a pas accepté l’implémentation; R2 ACCEPT ne couvre que la clarification sur les destinations. L’avis acceptant l’ensemble de l’implémentation soumise n’est donc pas établi par ces verdicts. Les mises à jour de statut de la fiche et de la demande postérieures à R2 ne sont pas couvertes par ce R2. Cet écart reste dans le bilan du parcours de vérification; aucun test supplémentaire n’est exécuté.
- L’utilisateur n’a pas validé l’implémentation. Sa décision du 2026-11-07 à 22:19 +01:00 accepte le rattachement de la reprise à un nouveau point selon le §6, après clarification du conflit avec sa demande initiale de ne pas réinitialiser le compteur. Aucune sollicitation n’a été faite pendant cette suspension.
- Décision de reprise : D-COPILOT-DEVICE-IMPL-REPRISE-20261107; mandat opérationnel M-HARNESS-COMPAT-001-COPILOT-DEVICE-IMPL-REPRISE, limité à une unique sollicitation de Control Tower sur l’ensemble de l’implémentation soumise à validation et son état documentaire actuel, puis à la consignation et présentation du résultat. Aucun élargissement fonctionnel, changement de capacités/configuration ni Git supplémentaire.
- Nouveau point : PR-HARNESS-COMPAT-001-COPILOT-DEVICE-IMPL-REPRISE; demande suffixée R1, compteur commençant à R1/2 selon le contrat. Le mandat interdit explicitement un deuxième appel, même non conclusif; un échec technique consomme l’unique tentative. Ce nouveau point n’efface ni ne remplace l’ancien.
- Objet soumis : contrat, profils Captain et Control Tower, skill boussole, README, guide d’initialisation, fiche et état des communications; critères et limites du cadrage de livraison du dispositif complet inchangés. A reste acquise; Local/parité hors périmètre; B5 Local non conclusif R2/2 sans relance.
- État avant l’appel : reprise autorisée, résultat non encore reçu. Les résultats Git et autres contrôles antérieurs restent des preuves rapportées dans leur portée temporelle; aucune commande nouvelle. La validation utilisateur de l’implémentation et la clôture restent en attente.

### Résultat de la reprise unique et arrêt

- L’unique sollicitation PR-HARNESS-COMPAT-001-COPILOT-DEVICE-IMPL-REPRISE-R1 a été effectuée par le mécanisme natif de tâche sélectionnant `control-tower`; réponse reçue et lue dans la section correspondante du fichier `*-to-captain.md`. Champ unique `- decision: REJECT`, sans ancien champ ni contradiction observée. Aucune authentification indépendante du profil chargé n’est déduite.
- Portée : revue globale documentaire des sept fichiers soumis, des communications, des règles et références directes pertinentes du lot. Les critères de périmètre/deltas, cohérence contrat-adaptateurs et réutilisation/procédure/lot sont jugés satisfaits dans les limites lues. Le parcours est partiellement étayé par les traces et preuves rapportées, sans défaut de parcours supplémentaire constaté. Pas de contrôle runtime, Git indépendant ou installation cible.
- Blocage unique : résumé d’état obsolète en tête de `.collab/HARNESS-COMPAT-001-compatibilite-to-captain.md`, contraire au §7. Il décrit encore le cadrage historique sans situer l’implémentation et la reprise. La demande Captain imposait de préserver cet en-tête : Control Tower l’a laissé intact et a rejeté l’état documentaire sur ce point. Les sections de réponse et la fiche conservent les états pertinents, mais ne remplacent pas le résumé exigé.
- Résultat attendu pour cette correction : un résumé actuel, écrit uniquement par Control Tower, conservant l’ancien point R2/2, le verdict de reprise et l’absence de validation utilisateur/clôture. Captain ne corrige pas le fichier de réponse; aucun appel correctif n’est permis par le mandat courant.
- Arrêt après l’unique tentative autorisée : aucune deuxième sollicitation, correction du blocage, extension, commande, opération Git ni préparation de clôture. La reprise a bien examiné l’ensemble mais ne l’a pas accepté; le mandat ne peut pas être déclaré intégralement satisfait. L’écart de couverture de l’ancien point reste conservé ci-dessus.
- Les présentes consignations du résultat et la mise à jour d’état de la demande Captain sont postérieures à la revue et ne sont pas présentées comme examinées par celle-ci. Relecture ciblée de ces traces; aucun autre contrôle nouveau. Validation utilisateur de l’implémentation et accord de clôture toujours non acquis.

### Levée des restrictions fragmentées et correction au R2 — 2026-11-07 à 22:27 +01:00

- Décision utilisateur : retrait des restrictions antérieures fragmentées; demande de faire actualiser par Control Tower le résumé de sa réponse sans modifier le verdict REJECT ou le contenu substantiel de l’avis R1, puis de poursuivre le cycle jusqu’à présentation de l’implémentation. Cette décision ne vaut ni validation utilisateur ni clôture.
- Le mandat opérationnel M-HARNESS-COMPAT-001-COPILOT-DEVICE-IMPL-REPRISE est ajusté par D-COPILOT-DEVICE-IMPL-CORRECTION-20261107 : correction par l’auteur de la réponse puis vérification R2 du même point de reprise selon le §6. La limite utilisateur d’un seul appel est levée; le compteur contractuel n’est pas réinitialisé. Les restrictions consignées pour le R1 restent historiques, non applicables à cette continuation.
- Captain reconnaît l’erreur de préparation : sa demande avait figé l’en-tête alors que la conservation de l’historique n’empêchait pas l’actualisation du résumé. Control Tower reçoit maintenant explicitement l’autorisation de corriger son propre résumé et de produire un nouvel avis R2, sans réécrire l’avis REJECT R1.
- Aucun changement produit depuis la revue globale R1; seules les traces Captain du résultat, de la présente décision et de la demande R2 sont ajoutées ou actualisées. L’ancien point R2/2 et son écart de couverture demeurent conservés. A reste acquise; Local/parité exclus; B5 Local sans relance.
- Résultat R2 non encore reçu. Les contrôles antérieurs sont réutilisés dans leurs limites; aucune nouvelle opération Git, installation ou modification de capacités/configuration n’est nécessaire à cette correction documentaire. La clôture attend la validation utilisateur de l’implémentation.

### Résultat R2 et présentation de l’implémentation

- Sollicitation PR-HARNESS-COMPAT-001-COPILOT-DEVICE-IMPL-REPRISE-R2 effectuée via le mécanisme de tâche sélectionnant `control-tower`. Réponse reçue et lue : unique champ `- decision: ACCEPT`, sans ancien champ ni contradiction observée. Le destinataire sélectionné et la réponse reçue ne prouvent pas une identité/provenance indépendante du profil.
- Control Tower a actualisé le résumé de son fichier et ajouté la réponse R2; le REJECT R1 et son contenu substantiel restent conservés. L’ancien point R2/2 et son écart de couverture ne sont pas réécrits. Captain n’a pas modifié la réponse.
- Portée de l’ACCEPT : ensemble de l’implémentation documentaire soumise, par continuité de l’examen global R1 et vérification des corrections/régressions R2; sept fichiers, traces pertinentes des communications et références directes du lot. Ce n’est pas seulement l’acceptation d’une phrase corrigée. Aucun blocage documentaire restant dans cette portée.
- Deltas/périmètre, contrat/adaptateurs, dispositif complet/procédure/lot et état documentaire jugés conformes. Parcours et preuves restent partiellement étayés par les événements rapportés, sans autre défaut bloquant; pas de démonstration d’une installation cible, de runtime, de Git indépendant ou d’authentification.
- La réalisation est prête pour validation utilisateur dans le cadrage approuvé et ses limites, sans réduire le produit à la boussole. La préparation de clôture n’est pas engagée avant cette validation.
- Après R2, Captain consigne ce résultat et actualise le résumé de la fiche et de sa demande; ces seules traces postérieures ne sont pas présentées comme examinées par Control Tower. Relecture ciblée de leur contenu; pas de nouveau contrôle Git, test, installation ou modification du produit. Les preuves antérieures gardent leurs limites temporelles et cumulatives.

## Bilan de clôture proposé — livraison du dispositif complet sous Copilot

### Validation d’implémentation acquise

- Source : message utilisateur du 2026-11-07 à 22:31 +01:00 dans la conversation Captain. L’utilisateur valide l’implémentation du dispositif complet réutilisable sous Copilot dans la portée présentée et selon le cadrage approuvé, sur le résumé documentaire et l’avis global de reprise R1/R2. Aucune lecture intégrale des fichiers ne lui est attribuée.
- L’accord ne démontre aucune installation externe, vérification runtime, authentification indépendante ou compatibilité globale au-delà du périmètre. La migration de la boussole demeure validée uniquement dans ses parcours et limites documentés : elle ne valide ni la compatibilité globale Copilot ni les adaptations hors boussole. L’accord actuel sur l’alignement documentaire complet a sa source propre et n’est pas déduit de A.
- Mandat de clôture : préparer et faire revoir ce bilan dans les chemins autorisés, puis demander l’accord distinct sur l’état final et sa trace durable. Aucune clôture anticipée ni autorisation de commit.
- Validation manuelle fonctionnelle de cette réalisation documentaire : Sans objet; aucun essai runtime ou installation cible prévu dans le cadrage approuvé. Cette absence ne remplace pas l’accord utilisateur d’implémentation, maintenant acquis.

### Résultat et périmètre retenus

- Livraison proposée : dispositif complet Captain / Control Tower réutilisable sous Copilot, comprenant contrat, profils/instructions, extension boussole, modèles et procédure d’installation/intégration existante. La source exhaustive du lot et des destinations reste le [guide d’initialisation](../initialize-project.md#destinations); aucune liste concurrente ni copie de répertoire en bloc.
- Documents réalisés : [contrat](../../.captain/specs/captain-control-tower.md), [Captain](../../.github/agents/captain.agent.md), [Control Tower](../../.github/agents/control-tower.agent.md), [boussole](../../.github/skills/boussole-captain/SKILL.md), [README](../../README.md), [guide](../initialize-project.md). Deltas et contrôles conservés dans les sections de réalisation et reprise ci-dessus; aucun changement de capacités, permissions, configuration ou destinations introduit par l’alignement Copilot.
- Prérequis : Copilot dans VS Code avec les profils et références accessibles; mécanisme natif effectivement disponible pour sélectionner Control Tower; outils vérifiés dans l’environnement cible et permissions bornées au mandat. `agents` ne garantit pas techniquement la restriction des cibles; les règles de sélection et d’arrêt restent normatives.
- Démarrage : intégrer le lot selon le guide dans une racine et des destinations autorisées, préserver l’existant et résoudre les collisions; sélectionner Captain puis transmettre objectif, périmètre, contraintes et références accessibles. Pour le statut, fournir la fiche accessible puis utiliser `/boussole-captain` ou une demande naturelle; aucune découverte des fiches par exploration. Une mise à jour cible suit la procédure existante sans écrasement silencieux.
- Réutilisation : mécanisme de distribution et procédure documentés et relus dans la portée du lot; parcours documentaire observé dans le projet Captain actuel. Aucune installation dans un autre projet ni preuve de son fonctionnement effectif n’est revendiquée.
- Conclusion proposée pour terminer l’étape : livraison documentaire du dispositif complet sur la cible Copilot retenue, après validation d’implémentation acquise et sous réserve de l’accord de clôture. Ce résultat n’est pas la validation complète de l’ancien périmètre Copilot + Local.
- Sort de B proposé : terminer sa conduite dans cette étape par le recadrage Copilot accepté, sans laisser sa qualification comparative initiale comme travail actif. Son bilan historique demeure descriptif et non validé globalement; ses anciennes mentions « en cours » décrivent leur moment historique, pas un mandat restant après accord de clôture.
- Local et démonstration de parité retirés de la livraison. Observations et inconnues historiques conservées; A hors réexamen; B5 Local non conclusif à R2/2, sans relance. Aucun travail restant obligatoire de qualification Local, de parité, d’installation externe ou d’authentification n’est créé. Aucune nouvelle étape.

### Revues, preuves et limites conservées

- SPEC R1 ACCEPT : cohérence documentaire des §§1, 3 et 9 seulement.
- Ancien IMPL : R1 NEED_CLARIFICATION puis R2/2 ACCEPT limité aux destinations. L’écart de couverture globale reste consigné; ce verdict n’est pas présenté comme global.
- IMPL-REPRISE : R1 REJECT global pour résumé obsolète figé par erreur dans la demande Captain; correction autorisée du résumé par Control Tower, avis R1 substantiel inchangé; R2/2 ACCEPT de l’ensemble documentaire par continuité R1/R2. La suspension et les décisions de reprise/levée des restrictions restent conservées. Aucun incident n’est effacé rétroactivement.
- Parcours représentatif borné : réalisation Captain, revue normative puis revue d’implémentation, décisions et communications conservées, résultat présenté et validé par l’utilisateur. Les appels sélectionnant `control-tower` et réponses reçues sont distingués d’une authentification indépendante; les événements historiques lus par le relecteur sont des traces et résultats rapportés.
- Contrôles réutilisés : relectures ciblées et comparaison documentaire contrat/profils/guide; recherche `Quiz|OpenSearch` sans résultat retourné sur six fichiers du dispositif, sans code exposé ni preuve exhaustive sur la fiche ou le lot; références directes du lot relues par Control Tower, sans contrôle automatique complet des liens ni installation cible; exclusions Git ciblées relues au R2. Les lectures de revue ne sont pas des commandes opérationnelles.
- Commandes Git exécutées le 2026-11-07 après autorisation de 00:11 +01:00 : `git --no-pager status --short` et `git --no-pager diff -- specs/captain-control-tower.md .github/agents/captain.agent.md .github/agents/control-tower.agent.md .github/skills/boussole-captain/SKILL.md README.md docs/initialize-project.md docs/steps/HARNESS-COMPAT-001.md`. Résultat combiné rapporté : code 0. État courant avec modifications historiques et fichiers non suivis; diff cumulatif contre HEAD ne couvrant pas les non-suivis, pas de snapshot autonome antérieur. Le lot n’est pas déclaré identique à HEAD. Pas de nouveau contrôle Git pendant la clôture.
- Preuve de préservation des destinations par ce mandat : lectures avant/après et limitation des éditions rapportées; l’attribution historique prompt→skill reste fondée sur la fiche et les décisions de A, non authentifiée par le diff cumulatif. Aucun nettoyage des changements préexistants.
- Incidents conservés : patches partiellement appliqués, suivis de relecture et correction du seul reliquat; plages de lecture invalides ou tronquées corrigées par lectures bornées; ces incidents ne sont pas des rounds ni des contrôles réussis. Aucun essai applicatif, installation externe, invocation Copilot UI cible, vérification runtime, configuration ou authentification indépendante exécuté pour cette livraison.
- Trace durable : cette fiche contient sources, dates, mandats, portées, résultats et limites nécessaires à la reprise; les six documents réalisés portent le dispositif livré. Références exactes des demandes/avis archivés : [communication Captain](../../.captain/.collab/archive/HARNESS-COMPAT-001-compatibilite-to-control-tower.md) et [communication Control Tower](../../.captain/.collab/archive/HARNESS-COMPAT-001-compatibilite-to-captain.md), sections SPEC, IMPL et IMPL-REPRISE indiquées ci-dessus. Ces communications restent temporaires, non nécessaires à la reprise après consolidation.
- Limite de conservation : sortie Git brute déportée automatiquement par l’outil dans un temporaire, sans copie durable ni garantie d’accès ultérieur; ce bilan conserve commandes, résultat utile, code et réserves. Il ne repose pas sur une conservation de ce temporaire ou d’une archive ignorée, ni sur une preuve brute exhaustive ou un versionnage déjà réalisé. Au dernier état Git observé, la fiche était non suivie; son écriture persistante ne vaut pas commit.
- Les mises à jour de suivi après la revue d’implémentation sont soumises à la présente revue de clôture documentaire; elles ne sont pas attribuées rétroactivement à l’avis d’implémentation. Aucun changement produit nouveau.

### État final et trace soumis à accord

- Statut actuel : Clôturée après accord utilisateur du 2026-11-07 à 22:37 +01:00, sur le résumé présenté et sa trace, sans attribution de lecture intégrale. Revue ordinaire de clôture PR-HARNESS-COMPAT-001-COPILOT-DEVICE-CLOTURE R1/2 effectuée via le mécanisme de tâche sélectionnant `control-tower`; réponse reçue et lue dans la section CLOTURE-R1 de son fichier. Champ unique `- decision: ACCEPT`, sans ancien champ ni contradiction observée. Aucun blocage dans la portée documentaire de consolidation examinée; pas de nouvelle revue du produit ou du runtime. Aucun deuxième round nécessaire.
- L’avis accepte la présentation du bilan, pas la clôture. Les décisions et preuves antérieures restent consignées/rapportées, sans authentification ni versionnage établi. La suggestion de présenter liens, portée de l’accord et tableau avec réserve de fiche non suivie est suivie. Les présentes consignations du résultat et résumés Captain sont postérieures à la revue, relus mais non attribués à sa couverture; pas de changement de fond du bilan.
- Accord acquis après revue : l’utilisateur retient le bilan et la clôture de la livraison documentaire complète sous Copilot, les limites et l’historique ci-dessus, et termine HARNESS-COMPAT-001 dans cette portée sans validation globale de l’ancien périmètre. Source : message du 2026-11-07 à 22:37 +01:00 dans la conversation Captain. L’enregistrement ne change pas le fond du bilan accepté; aucun accord supplémentaire d’implémentation ou de clôture n’est demandé.
- Archivage après accord : uniquement les deux communications temporaires de cette étape sous `.collab/archive/`, noms conservés et sans écrasement; aucune fiche ou preuve durable déplacée. Vérifier les destinations avant déplacement; toute collision sera signalée. L’archivage n’a pas été exécuté pendant la préparation.
- Commit : optionnel, non autorisé; aucun staging, commit, push ni contrôle précommit. L’accord de clôture ne les autorisera pas.

| Élément à valider | Portée présentée à l’utilisateur | Validation utilisateur |
|---|---|---|
| Cadrage de livraison Copilot | Dispositif complet, deltas et parcours borné, limites explicites | Acquise — approbation du 2026-11-07 à 00:02 +01:00 |
| Implémentation documentaire complète | Résumé présenté et avis global IMPL-REPRISE R1/R2, sans garantie externe/runtime/authentification | Acquise — message utilisateur du 2026-11-07 à 22:31 +01:00 |
| Validation manuelle fonctionnelle de cette réalisation | Réalisation documentaire sans essai fonctionnel prévu au cadrage | Sans objet — ne remplace pas la validation d’implémentation |
| État final et trace durable de clôture | Bilan accepté ci-dessus, Copilot retenu, comparaison B terminée par recadrage sans validation globale, historique et limites conservés | Acquise — message utilisateur du 2026-11-07 à 22:37 +01:00, sur résumé présenté et trace, sans attribution de lecture intégrale |

### Enregistrement et archivage après accord

- Clôture enregistrée sans changement de fond du bilan; historique, validations et limites conservés. Aucune sollicitation supplémentaire de Control Tower ni délégation technique.
- Destinations résolues vérifiées par `realpath -m -- .collab/HARNESS-COMPAT-001-compatibilite-to-control-tower.md .collab/HARNESS-COMPAT-001-compatibilite-to-captain.md .collab/archive docs/steps/HARNESS-COMPAT-001.md` : toutes dans la racine active. Tests d’existence `-e` et de lien `-L` sur les deux destinations : absence de collision; contrôle terminé avec code 0.
- Archivage exécuté avec `mkdir -p -- .collab/archive`, puis `mv -n --` sur chacun des deux chemins explicites vers son homonyme dans ce dossier, après nouvelle vérification d’absence de collision. Aucune autre communication déplacée; fiche et documents du dispositif laissés en place.
- Contrôle d’intégrité par `sha256sum --` avant/après chaque déplacement : empreintes identiques; absence des sources actives vérifiée. Commande d’archivage/vérification terminée avec code 0. Empreintes finales : Captain `b3edc27da378d65efab011ceddb20aee1fd704e6901b882b6f2e591d3ed81fb6`; Control Tower `83c1278f4ed7c37feee09e90412863660fb9199746cb70d23ae5fa0d3e32926c`.
- La réponse de Control Tower n’a pas été éditée par Captain. Les références de navigation courantes sont ajustées vers les archives; les chemins dans les récits historiques désignent les emplacements d’alors. Ces enregistrements postérieurs à la revue ne sont pas une nouvelle revue.
- Aucun Git, staging, commit ou push exécuté; versionnage toujours non établi. Aucun test ou nouvelle qualification. L’intégrité vérifiée des archives ne garantit ni leur conservation ultérieure ni l’authenticité des événements relatés.