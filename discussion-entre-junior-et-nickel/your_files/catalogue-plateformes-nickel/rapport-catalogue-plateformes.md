# Catalogue des plateformes de Nickel

Catalogue construit à partir de l'inventaire transversal des 54 dépôts
(`workspace/your_files/inventaire-jeux-de-mots-54-depots/liens-externes.csv`,
1 875 URL uniques) et de la liste des 54 dépôts GitHub fournie par Nickel
le 2026-12-24. Aucune URL inventée : seules les URL présentes dans
l'inventaire, les 54 dépôts de sa liste et les handles vérifiés y figurent.
Les entrées sans identifiant exact de ressource sont marquées `profil`.

## Comptes par catégorie

| Catégorie | Entrées | Profils | Ressources |
|---|---:|---:|---:|
| GitHub | 55 | 1 | 54 |
| Hugging Face | 18 | 3 | 15 |
| Medium | 25 | 3 | 22 |
| YouTube | 18 | 4 | 14 |
| Suno | 6 | 2 | 4 |
| Google Drive/Docs/Colab | 67 | 3 | 64 |
| Réseaux sociaux | 15 | 6 | 9 |
| Ressources secondaires | 25 | 1 | 24 |
| **Total** | **229** | **23** | **206** |

GitHub = le profil `NickelRamQc94` plus ses 54 dépôts (dont le privé
`desktop-tutorial`). Hugging Face couvre les comptes `NickelRamQc94`,
`NickelDGre` et `Nickel5HF`. Medium couvre les profils `@nickeldgrenier`,
`@nickeldavidgrenier-roioosk` et `@nickeldavidgrenieroosk`, articles
dédupliqués par identifiant d'article entre handles et sous-domaines.
YouTube couvre `@Roi_Parallélodoxale_OoSK`, `@NRQCForce94`, `@nickelios`
(et la variante `@Nickelìos` présente dans l'inventaire) plus les vidéos.
Suno couvre `@nickelramqc` et `@roi_phenonanimal_parallelodoxe` plus les
chansons/styles. Les ressources secondaires regroupent les partages Qwen,
NotebookLM, Gemini, Grok, DeepSeek, ChatGPT et Copilot présents dans
l'inventaire.

## Méthode et limites

- Déduplication des variantes d'une même ressource : suffixes `.git`,
  sous-chemins (`/tree/main`, `/discussions`), paramètres de suivi
  (`usp`, `si`, `igsh`…), formes `youtu.be` / `watch?v=`, articles Medium
  republiés sous plusieurs handles, fichiers Drive ouverts par
  `open?id=` ou `folders/<id>`. Les occurrences et les dépôts sources
  des variantes fusionnées sont additionnés/regroupés.
- Exclus : liens génériques de tiers (documentation d'outils, modèles
  Hugging Face d'autres auteurs, communautés Reddit, etc.), placeholders
  et URL tronquées ou malformées de l'inventaire (`[span_…]`, `{…}`,
  `abc123`…), pages de réglages et recherches.
- L'inventaire source ne lisait que les fichiers texte à la racine des
  dépôts : le catalogue est un plancher, pas l'écosystème complet.
  Certains identifiants Drive/Docs très proches peuvent être des variantes
  de transcription d'un même fichier; ils sont gardés distincts faute de
  preuve qu'ils désignent la même ressource.
- Dix dépôts GitHub de la liste n'avaient aucune URL exacte dans
  l'inventaire : occurrences 0, sources vides.
- Le profil Hugging Face `NickelDGre` est ajouté depuis le handle vérifié
  présent dans l'inventaire (occurrences 0 pour l'URL de profil elle-même).

## Fichiers

- `nickel-links.tsv`, `nickel-links.csv`, `nickel-links.json` : mêmes
  données — catégorie, nom, URL, type (`profil`/`ressource`),
  occurrences, dépôts sources.
- `nickel-repositories.sh` : lecture seule, lit les exports du même
  dossier. Commandes testées :

```bash
./nickel-repositories.sh --catalog tsv
./nickel-repositories.sh --catalog csv
./nickel-repositories.sh --catalog json
./nickel-repositories.sh --catalog-category "Hugging Face"
./nickel-repositories.sh --catalog-category Medium
./nickel-repositories.sh --catalog-category YouTube
./nickel-repositories.sh --catalog-category Suno
```

Rien n'a été publié ni poussé sur GitHub.
