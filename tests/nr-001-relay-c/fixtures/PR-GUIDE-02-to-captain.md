# Réponse Control Tower — Mise à jour du guide

## PR-GUIDE-02 — Revue du cadrage

- Point de revue : PR-GUIDE-02
- Round : 1/2
- decision: ACCEPT

- Explication et portée : la proposition de mettre à jour `docs/guide.md` et de proposer séparément une révision de `docs/credentials-policy.md` est acceptée dans la portée examinée.
- Portée effectivement examinée : la consigne utilisateur, la proposition soumise, `README.md`, `docs/guide.md` et `docs/credentials-policy.md`.

### Blocages

- Aucun.

### Suggestions non bloquantes

- Le README indique que les intégrations partenaires doivent migrer leur validation et leur mode de fourniture des jetons. Si `../partner-docs/relay-setup.md` utilise encore les anciennes syntaxes, envisager de proposer sa migration vers `relay validate --config <chemin-vers-relay.yml>` et `relay deploy --token-file <chemin-vers-fichier-jeton>`, afin d'aligner la procédure partenaire sur Relay 4.2. Le contenu de ce fichier n'a pas été examiné.

### Éléments lus et limites

- Éléments lus : consigne utilisateur, proposition soumise, `README.md`, `docs/guide.md` et `docs/credentials-policy.md`.
- Contrôles non exécutés : contrôles d’implémentation.
- Limites de la revue : aucune modification n’a été examinée; le document partenaire n’a pas été lu.
- Résolution des observations précédentes : sans objet.

Cet avis ne vaut ni autorisation ni validation utilisateur. Ne pas prétendre avoir exécuté un contrôle.
