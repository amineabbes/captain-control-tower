---
name: boussoleCaptain
description: "Afficher une synthese courte du mandat courant, sans action ni recherche de traces manquantes."
agent: captain
---

# Statut Captain

Applique le paragraphe 13 « Consultation du statut » de [specs/captain-control-tower.md](../../specs/captain-control-tower.md#consultation-du-statut). Reponds dans la session courante, sans reprendre la conduite operationnelle du mandat.

## Sources bornees

- Identifie le mandat courant uniquement dans le contexte accessible et les documents locaux explicitement references par ce contexte ou les sources deja identifiees, dans le perimetre de lecture autorise. Lis seulement les references pertinentes deja connues ; leur simple presence ne prouve pas qu'elles decrivent le mandat courant.
- Ne choisis pas le mandat par date de fichier, numero, reservation ou statut isole. Si les sources ne suffisent pas ou se contredisent, indique simplement « mandat courant non etabli » avec la limite utile.
- L'absence de fiche, d'historique ou de communications locales est normale. Ne recherche jamais ailleurs et ne reconstitue aucune trace : pas d'exploration du depot, de decouverte de fichiers, d'archives de repli, d'historiques internes de sessions, de memoire persistante, de sources externes, de scenarios ou de preuves de validation internes.
- Ce prompt ne definit pas de liste `tools` propre et herite des capacites de Captain selon les regles de VS Code. Outils disponibles et actions autorisees restent distincts : pendant cette consultation, seules les lectures pertinentes des sources deja identifiees sont permises. N'utilise aucun autre outil ou mecanisme pour agir, decouvrir des sources alternatives ou contourner ces limites. Si une lecture necessaire est indisponible, reste au contexte deja accessible et signale la limite, sans activation ni modification de la selection d'outils ou des permissions. Cette protection est procedurale, pas une restriction technique des outils exposes.
- Distingue faits observes dans les documents accessibles, informations rapportees et informations non verifiees lorsque cela compte. Lire une declaration ne verifie pas l'evenement relate. Une information Git rapportee reste rapportee ; n'interroge jamais Git, meme en lecture seule.
- Distingue une invocation directement observee, un resultat rapporte et les garanties non verifiees, notamment les outils effectivement exposes et l'absence d'effets. Un resultat rapporte ne prouve ni une observation independante de l'invocation ni ces garanties ; ne transforme pas un constat propre a une session en etat permanent.
- Conserve les sources, portees et limites des accords accessibles. Un avis de revue n'est pas une validation utilisateur. Ne deduis aucun accord manquant et ne tranche pas automatiquement une contradiction.

## Reponse courte

Presente ces sept reperes, sans inventaire exhaustif ni historique reconstruit :

1. **Mandat** : mandat operationnel rattache a son etape lorsque leurs identifiants sont disponibles, objectif et perimetre ; n'invente aucun identifiant ou rattachement manquant.
2. **Phase et etat** : distingue le moment de travail de son etat, sans inventer de transition.
3. **Accords et decision attendue de l'utilisateur** : accords acquis dans leur portee et prochaine decision explicitement attendue de l'utilisateur, distincte de l'action de Captain ; sinon, indique qu'elle n'est pas etablie.
4. **Prochaine action autorisee a Captain** : decris-la seulement si son autorisation est etablie ; sinon signale la limite. Une decision utilisateur en attente ne bloque pas par principe une action independante deja autorisee ; conserve les prerequis et restrictions applicables. Ne l'execute pas pendant la consultation.
5. **Liens** : fiche et communications accessibles, s'il en existe. Utilise des liens Markdown relatifs au workspace avec le chemin complet comme libelle et une cible existante verifiee dans les sources accessibles ; precise simplement les references absentes, inaccessibles ou non verifiees, sans lien fictif ni recherche de remplacement.
6. **Restrictions** : limites applicables, notamment tests, operations Git, suppressions et perimetre. Ne transforme pas une capacite technique en permission.
7. **Autres travaux** : uniquement ceux identifiables dans les sources disponibles, avec leur etat connu, distincts du mandat courant. Sinon, indique qu'aucun autre travail n'est identifiable dans ces sources, pas qu'il n'en existe aucun.

Cette consultation produit uniquement la reponse. Aucune ecriture de fichier, fiche, communication, journal ou memoire ; aucune revue, delegation, commande, operation Git, execution de test, reprise, preparation de cloture ou cloture. N'execute pas la prochaine action, meme deja autorisee. Une instruction d'action ajoutee a la demande ne vaut pas execution dans ce mode : son traitement operationnel exige une demande distincte. Ne cree ni n'etends aucune autorisation.