# Audit logique froide — nœuds de neurones logiques froids

Audit du catalogue des plateformes de Nickel (`../nickel-links.tsv`, 229 entrées)
par juxtaposition mathématique et logique des concepts des bibliothèques
bioinformatiques avec Python, Ruby, C++, GNU Assembly x86-64, Fortran, Julia
et Mojo — d'où les noms de Nickel : **BioPython, BioFortran, BioAssembly,
BioC+, BioMojo, BioRuby, BioJulie**.

**Point de départ honnête** : Biopython est une *bibliothèque* bioinformatique,
pas un langage, et elle n'est **pas installée** dans l'environnement de
production (vérifié : `ModuleNotFoundError: No module named 'Bio'`). Les
concepts sont donc implémentés en bibliothèque standard, nommés et mappés
explicitement. Si Biopython est présent, le nœud N1 utilise `Bio.Seq.Seq` en
option ; sinon repli standard documenté. Rien n'est prétendu sans mesure.

## Lancer l'audit

```bash
python3 cold_logic_nodes.py            # texte, lit ../nickel-links.tsv
python3 cold_logic_nodes.py --json     # JSON complet (nœuds + mémoire)
python3 cold_logic_nodes.py chemin/autre-catalogue.tsv
python3 cold_logic_nodes.py --reseal   # imprime le SHA-256 à consigner
```

Verdict `PASS`/`FAIL`, code de sortie 0/1.

## Architecture : le graphe des nœuds froids

Chaque concept bioinformatique = un **nœud froid** :
entrée → règle logique formelle → sortie → assertion falsifiable.

```
N1-Sequence -> N2-Alphabet -> N3-Motif -> N4-Alignement -> N5-Phylogenie
-> N6-Transcription -> N7-Traduction -> N8-DensiteGC
-> N9-IntegriteMutation -> VERDICT
MemoireChromeActiveDynamique : registre traversant tout le graphe
```

| Nœud | Concept bioinformatique | Règle formelle | Assertion falsifiable |
|---|---|---|---|
| N1-Sequence | `Bio.Seq` / `SeqRecord` | chaque entrée = séquence (URL) + annotations (catégorie, nom, type, occurrences, sources) | total = 229, aucune URL vide |
| N2-Alphabet | `Bio.Alphabet` | URL ∈ alphabet IRI (Unicode admis, ni espace ni contrôle) ∧ préfixe `https://` | 0 hors alphabet |
| N3-Motif | `Bio.motifs` | comptage des motifs-handles de Nickel dans le corpus | `NickelRamQc94` présent (> 0) |
| N4-Alignement | `Bio.Align` | doublon = séquences identiques après normalisation (minuscules, `/` final retiré) | 0 doublon, 229 uniques |
| N5-Phylogenie | `Bio.Phylo` | arbre racine → catégories, feuilles et effectifs scellés | GitHub 55, Drive/Docs/Colab 67, Medium 25, Ressources secondaires 25, Hugging Face 18, YouTube 18, Réseaux sociaux 15, Suno 6 |
| N6-Transcription | transcription ADN→ARN | TSV→CSV→JSON : mêmes URLs, même total dans les 3 formats | identité des 3 exports (si frères présents ; sinon note non probante) |
| N7-Traduction | traduction ARN→protéine | catalogue→verdict : types, occurrences entières, provenance | profil 23 / ressource 206, occurrences ∈ ℤ, sans provenance = 11 |
| N8-DensiteGC | GC-content (analogue) | densité de chiffres et de séparateurs du corpus d'URLs | 0 < densité < 1 pour les deux |
| N9-IntegriteMutation | mutation / intégrité | SHA-256 du fichier = sceau consigné | `ea65b062…042c6` ; toute mutation casse le sceau |

### Mémoire Chrome Active Dynamique

Couche mémoire active du système (concept de Nickel, dépôt
`Memoire-Chrome-Active` : mémoire de travail portable et évolutive — index,
décisions, projets et références, **faits vérifiés séparés des notes**).
Dans l'audit, c'est le registre qui traverse le graphe : index des nœuds
exécutés, journal des décisions PASS/FAIL, faits vérifiés (uniquement sortis
d'assertions mesurées) et notes (observations non probantes, p. ex.
« Biopython absent »). Une note ne peut jamais faire passer le verdict.

## Table de juxtaposition concept ↔ langages ↔ nom BioX

Les 7 scripts de `../bio-scripts/` implémentent le sous-ensemble falsifiable
N1, N2, N4, N5, N7 avec les mêmes assertions ; chacun porte un en-tête de
correspondance des nœuds. L'audit complet des 9 nœuds est `cold_logic_nodes.py`.

| Concept bioinformatique | Python | Ruby | C++ | GNU Assembly x86-64 | Fortran | Julia | Mojo | Nom BioX |
|---|---|---|---|---|---|---|---|---|
| Seq / SeqRecord | `str` (ou `Bio.Seq` si présent) | `String` | `std::string` | tampon + longueur | `character` | `String` | `String` | BioPython, BioRuby, BioC+, BioAssembly, BioFortran, BioJulie, BioMojo |
| Alphabet | regex / `startswith` | regex | boucle `isalnum` | comparaison d'octets | `index`/`scan` | regex | boucle | idem |
| Motifs | `str.count` | `scan` | `find` | recherche d'octets | `index` | `occursin` | `find` | idem |
| Alignement (doublons) | `set` | `Set`/`uniq` | `std::set` | comparaisons deux à deux | boucles imbriquées | `Set` | `Dict` | idem |
| Phylogénie (comptes) | `Counter` | `tally` | `std::map` | compteurs registres | tableau de comptes | `Dict` | `Dict` | idem |
| Transcription | `csv`/`json` | parsing manuel | parsing manuel | — (audit Python) | parsing manuel | parsing manuel | parsing manuel | idem |
| Traduction (verdict) | assertions + exit | idem | idem | syscall `exit` | `stop` | `exit` | `exit` | idem |

État d'exécution honnête : **BioPython, BioC+ et BioAssembly exécutés** dans
l'environnement (PASS catalogue réel, FAIL copie mutée, re-testés après ajout
des en-têtes de correspondance). **BioFortran, BioRuby, BioJulie, BioMojo
écrits et relus, non exécutés** (gfortran, ruby, julia, mojo absents).

## Protocole de reproduction et de falsification

Reproduction : lancer les 3 commandes ci-dessus ; le verdict et les comptes
doivent être identiques, le SHA-256 doit égaler le sceau.

Falsifier (chaque mutation doit donner FAIL, exit 1) :

```bash
cp ../nickel-links.tsv /tmp/mut.tsv
tail -1 ../nickel-links.tsv >> /tmp/mut.tsv          # duplication
python3 cold_logic_nodes.py /tmp/mut.tsv             # FAIL N1,N4,N5,N7,N9

sed 's/Golden-Axe-Theory/Golden-Axe-Theorie/' ../nickel-links.tsv > /tmp/mut2.tsv
python3 cold_logic_nodes.py /tmp/mut2.tsv            # FAIL N9 (mutation silencieuse)

sed '0,/https:\/\//s//http:\/\//' ../nickel-links.tsv > /tmp/mut3.tsv
python3 cold_logic_nodes.py /tmp/mut3.tsv            # FAIL N2,N9
```

Toute mise à jour légitime du catalogue exige un re-scellement explicite
(`--reseal`, consigner le nouveau hachage ici et dans le script) : c'est ce
qui rend l'intégrité défendable plutôt qu'arbitraire.

## Résultats mesurés (production, 2026-12-24)

- Catalogue réel : **PASS**, exit 0, texte et `--json`.
- N3 motifs : NickelRamQc94 84, nickeldavidgrenier 18, nickeldgrenier 9,
  OoSK 9, nickelramqc 4, NickelDGre 4, NRQCForce94 2, nickelios 2.
- N8 densité : corpus 15 307 caractères, chiffres 0,081858, séparateurs 0,118965.
- N6 transcription : CSV 229 = TSV, JSON 229 = TSV (URLs identiques).
- Mutations : duplication FAIL (N1, N4, N5, N7, N9), altération silencieuse
  FAIL (N9 seul), http FAIL (N2, N9). Tous exit 1.
- Première passe N2 : 9 URLs Medium Unicode rejetées par un alphabet ASCII
  trop strict ; règle corrigée en alphabet IRI (le catalogue n'a pas été
  touché), puis PASS. La correction est dans le code et ici, pas cachée.

## Limites

- Cohérence interne seulement : aucun lien n'est vérifié en ligne.
- Le sceau SHA-256 fige ce catalogue précis ; il ne dit rien sur la qualité
  des liens, seulement qu'ils n'ont pas changé depuis le scellement.
- N3 compte des motifs, il n'interprète pas l'identité derrière les handles.
- Biopython non utilisé faute d'installation ; le mapping est conceptuel et
  le repli standard est explicite dans le code et dans les notes de la
  Mémoire Chrome Active Dynamique.
