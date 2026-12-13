# Règles de développement du projet

Décrire les contrôles réellement obligatoires pour les changements du projet, les commandes à utiliser et l’interprétation de leurs résultats.

Ne déclarer un outil, runtime, gestionnaire de paquets ou version comme requis que si le projet en dépend. Indiquer les contrôles qui s’appliquent à chaque catégorie de changement et ceux qui sont facultatifs.

Pour chaque contrôle, documenter :

- la commande ou méthode exacte et ses prérequis ;
- le résultat attendu et les codes de sortie pertinents ;
- les limites connues et la manière de signaler un échec ou une non-exécution.

Ces règles précisent les contrôles locaux sans assouplir les obligations génériques de `.captain/specs/captain-control-tower.md`.
