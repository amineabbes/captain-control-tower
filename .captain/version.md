# Version du dispositif

- Version : `1.0.0`
- Date de création : `2026-12-13`
- Statut : version documentée dans cet état de travail ; publication et installation ne sont pas établies par ce fichier.

Le [guide des versions](guides/versions.md) explique la convention `0.1.0`, les limites du marqueur et le passage documenté. La présence de ce fichier ne prouve ni l'intégrité ni la complétude d'une installation.

## État de référence

Les empreintes SHA-256 ci-dessous identifient les 13 autres sources de la liste positive du guide d'initialisation et de mise à jour dans l'état de travail préparé le 13 décembre 2026. Pour `.gitignore`, l'empreinte porte sur l'amorce source, non sur le fichier adapté du projet cible. Elles identifient des octets sources, pas leur origine authentifiée ni les adaptations de la cible. Une modification ultérieure n'est pas couverte par cet état.

Le guide source qui définit cette liste et les instructions de passage est `specs-captain/initialize-project.md`, SHA-256 `18a04a5f8d5f6abdb583b5a86854dca5577bb93da29e27c05f02100a828ffe20` dans ce même état. Il accompagne la source mais ne fait pas partie des 14 fichiers installés dans le projet cible.

| Source | SHA-256 |
|---|---|
| `.captain/specs/captain-control-tower.md` | `a7d724338a0a04b30d93133013e73df0eaad54285122038d8253b97b6a690c6f` |
| `.captain/guides/versions.md` | `c4d3d688f85fd38bebcc3aa077923bf5d45190f3ee011706e2eddcfe5485494d` |
| `.captain/guides/migration.md` | `4d5b11a2974e4c3c9e47da8a013893eddeeace4110e69b0045260e42304969ad` |
| `.github/copilot-instructions.md` | `cae3d8b3b007e694735717e60a0f2caa7c96f806389bfe63aae5f9d97c2aced8` |
| `.github/agents/captain.agent.md` | `060833e2c1f1fd02e7ea377ed3209e9ecd94c044f86b8ed550ced96a40eeee57` |
| `.github/agents/control-tower.agent.md` | `b29b701fa99ef5e79cbd2f991ee2e039df5c9e49623bc8cac4a4ee8592086138` |
| `.github/skills/boussole-captain/SKILL.md` | `8fbe416d46201047db3e41354efe4681a7210efcf7b2523500be3a9b5831f690` |
| `.captain/templates/project/AGENTS.md` | `bf8555d1470326100881d76e7bafe3c6d0974025c297cbca5651926926fb0611` |
| `.captain/templates/project/.captain/development-rules.md` | `9e9fd250325f3508eb1eb1b1c4aacf4d9773fb7b10e2c5195b957006275531f3` |
| `.captain/templates/project/.gitignore` | `30fa1c9e4c1d833203111cc6489f76fc0c223fe60ecba072a33db36355d5c6ce` |
| `.captain/templates/communication/to-control-tower.md` | `42702ac4a24070dc7bce28601c07ab74d4b6680d4ff6d0d3da6dfe17cf230bd0` |
| `.captain/templates/communication/to-captain.md` | `6bb1a4d748db99deb67936dffda588beaf0547d491816f1d0e5019eafd2f316e` |
| `.captain/templates/communication/step-record.md` | `e0d5c642c2c1f8f0338605d689de5f29c4594d6b16487262af4ee8314e547aab` |

Ce marqueur ne peut pas contenir sa propre empreinte sans auto-référence. Son empreinte et le contrôle de couverture sont consignés séparément dans les preuves du dépôt d'origine ; ils ne constituent pas une publication ni une authentification indépendante.
