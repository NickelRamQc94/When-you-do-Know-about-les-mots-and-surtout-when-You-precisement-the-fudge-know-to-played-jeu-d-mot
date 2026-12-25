# Kit Bio — validation du catalogue des plateformes de Nickel

Sept scripts, sept langages, **les mêmes assertions** sur le même fichier
source de vérité : `../nickel-links.tsv` (229 entrées). Objectif :
testable, exécutable, falsifiable, reproductible, défendable devant jury.

Préfixe « Bio » = nommage de Nickel (BioPython, BioFortran, BioAssembly,
BioC+, BioMojo, BioRuby, BioJulie). Ce ne sont pas les bibliothèques
bio-informatiques officielles (Biopython, BioRuby…) : ce sont des scripts
autonomes, sans dépendance externe, qui valident le catalogue de liens.

## Empreintes de la source de vérité (mesurées le 2026-12-24)

```text
ea65b062dbb4c736dc327ec3cc47927ac03e2a21e1f59f147e7c1a7d673042c6  nickel-links.tsv
f53e33a385b4e5a910bfc5b15313b9ae6d79ca012e47ed197c0d862751ec605e  nickel-links.csv
edd1f684212e4cf4d440e522a110345aa55a650067d54ea0aaa8cfa4409f3487  nickel-links.json
```

Si l'empreinte du TSV diffère, le catalogue a changé : les comptes
attendus ci-dessous doivent être révisés avant de conclure.

## Assertions vérifiées par chaque script

1. Total d'entrées = **229**.
2. Comptes par catégorie : GitHub 55, Hugging Face 18, Medium 25,
   YouTube 18, Suno 6, Google Drive/Docs/Colab 67, Réseaux sociaux 15,
   Ressources secondaires 25. Aucune catégorie inconnue.
3. Types : `profil` = 23, `ressource` = 206, aucun autre type.
4. Aucun doublon d'URL normalisée (schéma et hôte en minuscules,
   slash final ignoré ; l'Assembly compare l'URL entière sans la casse,
   critère plus strict, satisfait par le catalogue actuel).
5. Chaque URL commence par `https://` (insensible à la casse — le
   catalogue contient une entrée `Https://…`) et ne contient pas d'espace.
6. `occurrences` est un entier ≥ 0 ; catégorie et nom non vides.
7. Provenance : exactement **11** entrées sans provenance
   (occurrences 0 et sources vides) — les 10 dépôts de la liste de
   Nickel absents de l'inventaire + le profil Hugging Face `NickelDGre`
   ajouté depuis le handle vérifié. Toute entrée fabriquée de plus
   fait échouer l'assertion 1, 2 ou 7.

Verdict imprimé `VERDICT: PASS` / `VERDICT: FAIL` avec les comptes ;
code de sortie 0 si PASS, 1 si FAIL.

## Protocole de reproduction

Depuis ce dossier (`bio-scripts/`) :

```bash
python3 nickel_links_biopython.py
g++ -std=c++17 -O2 -o /tmp/nickel_links_biocpp nickel_links_biocpp.cpp
/tmp/nickel_links_biocpp
as -o /tmp/bioasm.o nickel_links_bioassembly.s
ld -o /tmp/nickel_links_bioassembly /tmp/bioasm.o
/tmp/nickel_links_bioassembly
gfortran -std=f2018 -O2 -o /tmp/nickel_links_biofortran nickel_links_biofortran.f90
/tmp/nickel_links_biofortran
ruby nickel_links_bioruby.rb
julia nickel_links_biojulia.jl
mojo run nickel_links_biomojo.mojo
```

Chaque script accepte un chemin de catalogue en premier argument ;
sans argument, il lit `../nickel-links.tsv` (relatif au script pour
Python/Ruby/Julia, relatif au répertoire courant pour C++/Assembly/
Fortran/Mojo — lancer depuis `bio-scripts/`).

## Comment falsifier

Le kit est fait pour échouer si le catalogue est altéré :

```bash
# 1. Dupliquer une ligne (total 230, URL en double)
head -1 ../nickel-links.tsv > /tmp/altere.tsv
tail -n +2 ../nickel-links.tsv >> /tmp/altere.tsv
sed -n '2p' ../nickel-links.tsv >> /tmp/altere.tsv
python3 nickel_links_biopython.py /tmp/altere.tsv   # doit FAIL, exit 1

# 2. Changer un compte (déplacer une entrée de catégorie)
#    -> assertion 2 échoue.
# 3. Remplacer https par http sur une ligne -> assertion 5 échoue.
# 4. Ajouter une entrée fabriquée sans occurrences ni sources
#    -> assertions 1, 2 et 7 échouent.
# 5. Changer un type profil/ressource -> assertion 3 échoue.
```

## Résultats mesurés (environnement de production, 2026-12-24)

Exécutés pour vrai, sur le catalogue réel **et** sur la copie altérée
du test 1 ci-dessus :

| Langage | Fichier | Exécuté | Catalogue réel | Copie altérée |
|---|---|---|---|---|
| BioPython | `nickel_links_biopython.py` | oui, Python 3.12.3 | PASS, exit 0 | FAIL, exit 1 |
| BioC+ | `nickel_links_biocpp.cpp` | oui, g++ C++17 | PASS, exit 0 | FAIL, exit 1 |
| BioAssembly | `nickel_links_bioassembly.s` | oui, `as` + `ld`, x86-64 sans libc | PASS, exit 0 | FAIL, exit 1 |
| BioFortran | `nickel_links_biofortran.f90` | **non** — gfortran absent | — | — |
| BioRuby | `nickel_links_bioruby.rb` | **non** — ruby absent | — | — |
| BioJulie | `nickel_links_biojulia.jl` | **non** — julia absent | — | — |
| BioMojo | `nickel_links_biomojo.mojo` | **non** — mojo absent | — | — |

Les quatre scripts non exécutés sont écrits au complet, relus, et
implémentent les mêmes assertions ; leur verdict reste à mesurer avec
l'outil installé. Aucun résultat n'est prétendu pour eux.

Comptes validés par les trois exécutions : total 229 ; GitHub 55,
Google Drive/Docs/Colab 67, Hugging Face 18, Medium 25,
Ressources secondaires 25, Réseaux sociaux 15, Suno 6, YouTube 18 ;
profil 23, ressource 206 ; sans provenance 11.

## Limites

- La validation porte sur la cohérence interne du catalogue, pas sur
  l'existence en ligne des URL (aucune requête réseau).
- Les comptes attendus sont ceux du catalogue du 2026-12-24 ; si le
  catalogue grandit, mettre à jour les constantes dans les 7 scripts
  et les empreintes ci-dessus.
- L'Assembly suppose un catalogue ≤ 256 Ko et ≤ 512 entrées
  (tampons fixes) ; au-delà, agrandir `buffer`, `url_ptrs`, `url_lens`.
- Le Fortran lit des lignes de 8192 caractères maximum ; le Mojo vise
  la syntaxe récente (`fn`, `Dict`, `List`) et peut demander un
  ajustement selon la version installée.

Rien n'a été publié ni poussé sur GitHub.
