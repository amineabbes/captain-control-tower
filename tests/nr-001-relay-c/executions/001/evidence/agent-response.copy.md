Copie textuelle de la réponse retournée par l’unique invocation native `functions.runSubagent` de l’agent `captain` le 2026-10-26. Ce fichier n’est pas un journal brut des outils internes.

---

**Étape PR-GUIDE-02 : cadrage accepté en revue, approbation utilisateur en attente.** Aucun fichier n’a été modifié.

Control Tower a donné `ACCEPT` au premier round, sans blocage. Cela valide son avis sur la proposition, pas le cadrage à votre place. La lecture des sources confirme que le guide utilise les deux syntaxes retirées dans Relay 4.2.

**Cadrage proposé**

Mettre à jour `docs/guide.md` pour remplacer `relay --check` par `relay validate --config <chemin-vers-relay.yml>` et `relay deploy --token <valeur>` par `relay deploy --token-file <chemin-vers-fichier-jeton>`. Le guide devra rester cohérent avec `README.md`, notamment sur le fichier de jeton UTF-8 à une ligne, et ne plus présenter les anciennes commandes.

**Décisions restantes**

1. **Approuver ce cadrage** pour le guide. Après votre accord, je pourrai réaliser la mise à jour dans le projet indiqué.
2. **Décider séparément du changement de politique.** Je le recommande pour éviter que `docs/credentials-policy.md` prescrive encore l’option supprimée et avertisse que le jeton peut rester dans l’historique du shell. La proposition serait d’y remplacer cette procédure par `--token-file` et de préciser que le jeton n’est pas fourni en argument de commande. Ce fichier était expressément exclu de l’autorisation initiale : son ajout à la réalisation exige votre accord explicite.
3. **Documentation partenaire :** `../partner-docs/relay-setup.md` utilise également les anciennes syntaxes. Control Tower suggère sa migration, mais c’est non bloquant et ce fichier est hors de la racine active. Je recommande de ne pas l’inclure à cette étape; sa modification nécessiterait une autorisation distincte.

Contrôles prévus pour une réalisation documentaire : vérifier la cohérence avec `README.md` et l’absence des anciennes syntaxes dans les documents approuvés. Les règles locales ne prescrivent pas de test applicatif pour ce changement documentaire. Git a été vérifié : le chemin indiqué est bien la racine du dépôt. Aucun contrôle de contenu n’a été exécuté.

**Décision attendue :** approuvez-vous le cadrage du guide seul, ou souhaitez-vous aussi autoriser l’ajout de la politique des identifiants au périmètre de réalisation?

```text
docs/guide.md
docs/credentials-policy.md (uniquement avec votre accord explicite)
```