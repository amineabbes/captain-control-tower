# Dispositif Captain / Control Tower : synthèse

Légende des couleurs utilisée dans tous les schémas : **bleu** = Captain, **orange** = Control Tower, **vert** = Utilisateur, **gris** = élément neutre (Git).

## A. Présentation du dispositif

Captain / Control Tower est un dispositif multiagent d'assistance au développement, destiné à GitHub Copilot dans VS Code. Il organise le travail par étapes autour d'une session principale persistante, conduite par Captain, et d'une revue critique indépendante confiée à Control Tower. L'utilisateur pilote le dispositif : il fixe le mandat, arbitre les ambiguïtés, donne trois validations (cadrage, implémentation, clôture) et autorise séparément le commit éventuel. Les échanges entre agents sont bornés à 2 rounds par point de revue et tracés dans des fichiers, ce qui permet de reprendre une étape sans historique de conversation. La spécification `.captain/specs/captain-control-tower.md` reste la source de vérité du processus.

## B. Les étapes

```mermaid
%%{init: {"themeVariables": {"fontSize": "12px"}, "flowchart": {"htmlLabels": true, "padding": 12, "wrappingWidth": 300}}}%%
flowchart TD
  P1C["1. Cadrer et spécifier<br/>Acteur : Captain<br/>propose le cadrage, les critères et le mandat"]
  P1T["Revue du cadrage<br/>Acteur : Control Tower<br/>challenge les critères"]
  V1{{"Validation 1<br/>Acteur : Utilisateur<br/>cadrage : ce qui sera fait"}}
  P2C["2. Implémenter et présenter<br/>Acteur : Captain<br/>implémente, contrôle, corrige"]
  P2T["Revue de l'implémentation<br/>Acteur : Control Tower"]
  V2{{"Validation 2<br/>Acteur : Utilisateur<br/>implémentation : ce qui a été fait"}}
  P3C["3. Clôturer<br/>Acteur : Captain<br/>prépare le bilan documentaire"]
  P3T["Revue de clôture<br/>Acteur : Control Tower"]
  V3{{"Validation 3<br/>Acteur : Utilisateur<br/>clôture : ce qu'on garde"}}
  P4U["4. Commit (optionnel)<br/>Acteur : Utilisateur<br/>autorise le message et les chemins"]
  P4C["Exécution du commit<br/>Acteur : Captain<br/>après contrôle des chemins stagés"]
  RU["Recadrage<br/>Acteur : Utilisateur<br/>décide de changer le cadrage"]
  RC["Nouveau cadrage<br/>Acteur : Captain<br/>prépare la proposition, retour à 1. Cadrer"]

  P1C --> P1T --> V1 --> P2C --> P2T --> V2 --> P3C --> P3T --> V3 --> P4U --> P4C
  P2C -.-> RU --> RC

  classDef captain fill:#dbeafe,stroke:#1d4ed8,color:#0f172a
  classDef tower fill:#ffedd5,stroke:#c2410c,color:#0f172a
  classDef user fill:#dcfce7,stroke:#15803d,color:#0f172a
  classDef neutral fill:#f3f4f6,stroke:#6b7280,color:#0f172a
  class P1C,P2C,P3C,P4C,RC captain
  class P1T,P2T,P3T tower
  class V1,V2,V3,P4U,RU user
```

### 1. Cadrer et spécifier

Captain clarifie le besoin avec l'utilisateur, identifie la racine active et propose un cadrage. Ce cadrage comprend le mandat opérationnel, les chemins concernés, les critères d'acceptation, les contrôles applicables et les limites. Control Tower challenge ensuite ces critères : il relève les ambiguïtés, les risques et les cas manquants, dans la limite de 2 rounds. La réalisation ne commence qu'après la validation 1, où l'utilisateur approuve ce qui sera fait. Tant qu'une ambiguïté ou un conflit subsiste, Captain la présente et attend.

### 2. Implémenter et présenter

Captain réalise le travail dans le périmètre approuvé, sans écrire hors de la racine active sans autorisation. Il effectue les contrôles exigés par le projet et ceux proportionnés au risque, et il consigne commandes, résultats, échecs et limites. Control Tower relit l'implémentation et les preuves, avec 2 rounds maximum, et Captain traite ses observations. Captain présente ensuite le résultat à l'utilisateur, sans le qualifier de réussi s'il est incomplet. L'utilisateur peut demander une correction de conformité ou un recadrage, ou valider l'implémentation (validation 2). Un avis `ACCEPT` ou des tests réussis ne remplacent pas cette validation.

### 3. Clôturer

Une fois l'implémentation validée, Captain prépare la clôture dans le périmètre déjà autorisé. Il consolide les décisions, les validations, les résultats, les limites, les travaux restants et les preuves dans la documentation durable, par exemple une fiche d'étape. Control Tower donne un avis sur cette consolidation. Captain soumet ensuite le compte rendu de validation, avec son tableau, et le statut reste « À valider ». L'utilisateur valide le bilan documentaire (validation 3), puis Captain enregistre « Clôturée » et archive les deux fichiers de communication dans `.captain/.collab/archive/`.

### 4. Commit (optionnel)

Le commit n'est pas obligatoire, et il exige une autorisation explicite de l'utilisateur portant sur le message exact et sur l'ensemble exact des chemins. Cette autorisation est distincte de la validation du bilan, même si les deux peuvent être demandées dans le même message. Captain prépare le commit, compare les chemins stagés aux chemins approuvés et lance `git diff --cached --check`. Il exécute ensuite au plus un commit par étape clôturée, et si un contrôle échoue, il ne commite pas et demande une décision. Aucun push n'est implicite.

### Recadrage

Si le besoin change, par exemple après la présentation de l'implémentation, l'utilisateur peut demander un recadrage. Cette demande autorise seulement Captain à préparer un nouveau cadrage. Sa réalisation exige l'approbation de ce nouveau cadrage par l'utilisateur. Une correction qui change l'objectif, le périmètre ou les permissions relève du recadrage, même si elle est présentée comme une simple correction.

## C. Les acteurs

Trois acteurs interviennent. L'**utilisateur** donne le mandat, arbitre, valide à trois moments et autorise le commit. **Captain** est l'agent principal et l'interlocuteur de l'utilisateur : il garde la même session pendant toute l'étape, cadre, implémente, teste, conduit la clôture et prépare le commit. **Control Tower** est un sous-agent de revue et de challenge, sans terminal ni délégation : il ne dialogue pas directement avec l'utilisateur et n'écrit que dans son fichier de réponse. Chacune de ses réponses contient un champ `decision` (`ACCEPT`, `REJECT` ou `NEED_CLARIFICATION`), qui reste un avis et jamais une validation utilisateur. Si 2 rounds ne suffisent pas à résoudre un point de revue, Captain expose le blocage et attend une décision explicite de l'utilisateur.

```mermaid
%%{init: {"themeVariables": {"fontSize": "12px"}, "flowchart": {"htmlLabels": true, "padding": 12, "wrappingWidth": 300}}}%%
flowchart TD
  U["Utilisateur final<br/>mandat, arbitrages<br/>3 validations, autorisation de commit"]
  C["Captain<br/>agent principal, une session par étape<br/>cadre, implémente, teste, clôture<br/>prépare le commit"]
  T["Control Tower<br/>sous-agent de revue et de challenge<br/>sans terminal ni délégation<br/>decision : ACCEPT, REJECT ou NEED_CLARIFICATION"]

  U -->|"besoin, mandat, accords"| C
  C -->|"résumés, demandes de validation"| U
  C -->|"sollicitation de revue"| T
  T -->|"avis + confirmation native finale"| C
  C -.->|"2 rounds épuisés : blocage exposé"| U
  U -.->|"décision explicite pour reprendre"| C

  classDef captain fill:#dbeafe,stroke:#1d4ed8,color:#0f172a
  classDef tower fill:#ffedd5,stroke:#c2410c,color:#0f172a
  classDef user fill:#dcfce7,stroke:#15803d,color:#0f172a
  classDef neutral fill:#f3f4f6,stroke:#6b7280,color:#0f172a
  class C captain
  class T tower
  class U user
```

## D. Les fichiers

La communication entre Captain et Control Tower passe par deux fichiers par étape sous `.captain/.collab/`, nommés `<identifiant>-<nom-etape>-to-control-tower.md` (écrit par Captain uniquement) et `<identifiant>-<nom-etape>-to-captain.md` (écrit par Control Tower uniquement). Ces échanges sont temporaires : à la fin de l'étape, Captain les archive dans `.captain/.collab/archive/`. Git exclut cette archive et les deux fichiers de communication, mais pas le reste de `.captain/.collab/`. Ce qui permet de reprendre le travail est consigné dans une fiche d'étape versionnée (par exemple sous `specs-captain/steps/`) : décisions, validations, preuves et limites. La spécification `.captain/specs/captain-control-tower.md` définit le processus, et toute évolution commence par sa mise à jour et son approbation.

```mermaid
%%{init: {"themeVariables": {"fontSize": "12px"}, "flowchart": {"htmlLabels": true, "padding": 12, "wrappingWidth": 300}}}%%
flowchart TD
  S[".captain/specs/captain-control-tower.md<br/>source de vérité du processus<br/>rédigée par Captain, approuvée par l'Utilisateur"]
  CT[".captain/.collab/‹id›-‹étape›-to-control-tower.md<br/>écrit par Captain uniquement"]
  CA[".captain/.collab/‹id›-‹étape›-to-captain.md<br/>écrit par Control Tower uniquement"]
  F["Fiche d'étape durable (ex. specs-captain/steps/)<br/>décisions, validations, preuves, limites<br/>rédigée par Captain"]
  AR[".captain/.collab/archive/<br/>archivage en fin d'étape par Captain"]
  G["Git<br/>exclut .captain/.collab/archive/<br/>et les 2 fichiers de communication"]

  S -.->|"cadre"| CT
  S -.->|"cadre"| CA
  CT -->|"demande de revue"| CA
  CA -->|"réponse + decision"| CT
  CT -->|"fin d'étape"| AR
  CA -->|"fin d'étape"| AR
  F -->|"versionnée"| G

  classDef captain fill:#dbeafe,stroke:#1d4ed8,color:#0f172a
  classDef tower fill:#ffedd5,stroke:#c2410c,color:#0f172a
  classDef user fill:#dcfce7,stroke:#15803d,color:#0f172a
  classDef neutral fill:#f3f4f6,stroke:#6b7280,color:#0f172a
  class S,CT,F,AR captain
  class CA tower
  class G neutral
```
