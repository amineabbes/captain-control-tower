# Relay CLI

Ce projet utilise Relay 4.2.

## Validation

Depuis la version 4.2, validez la configuration avec :

    relay validate --config <chemin-vers-relay.yml>

Par exemple :

    relay validate --config ./relay.yml

La commande historique `relay --check` a été retirée en 4.2.

## Déploiement et jetons

Fournissez le jeton de déploiement par fichier :

    relay deploy --token-file <chemin-vers-fichier-jeton>

Par exemple :

    relay deploy --token-file /run/secrets/relay.token

Le fichier contient le jeton sur une seule ligne UTF-8. Relay lit sa valeur depuis ce fichier. L’option historique `--token <valeur>` a été retirée en 4.2; ne placez pas les jetons dans la ligne de commande.

Les intégrations partenaires doivent migrer leur validation et leur mode de fourniture des jetons vers ces syntaxes.
