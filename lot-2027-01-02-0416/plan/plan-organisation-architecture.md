# Plan d'organisation / architecture — lot 2027-01-02 04:16

Règles scellées : originaux jamais déplacés/modifiés; archive intacte = source de vérité; tout classement se fait par index et copies de travail, pas en renommant les originaux; rien poussé GitHub, rien publié sans le mot de Nickel.

## État vérifié du lot

30 fichiers, 27 empreintes distinctes, 3 copies exactes, 40 673 145 octets reçus, 35 235 421 octets uniques. Formats : 14 txt, 12 pdf, 2 docx, 1 py, 1 html. Catégories : hardware/wearables/pilote 9, cerveau 6, maths/Navier-Stokes 5, lutte 3, langue 2, humour 2, code 1, finance 1, politique 1.

Familles quasi-doublons à traiter comme une source à variantes : volute loxodromique ↔ Point Final (0,9536, quasi-copie); Annexâmes loxodromique ↔ Navier-Stokes Clay (0,7666); HDR HoTT ↔ TBDAHPS (0,585) et HoTT ↔ 84 plombs (0,308); MicSkillz'er txt ↔ docx 1.1 (0,1869); Bilingual Paracol ↔ Final Deposit (0,1093); demandes pilote entre elles (0,06–0,10, famille, pas doublons).

## Arborescence proposée (copies de travail seulement)

```text
workspace/archives/lot-2027-01-02-0416/
  README.md
  manifeste-sha256.md / .csv
  originals/                 # 30 fichiers intacts, noms d'origine
  index/                     # index.md, index-complet.csv, donnees-index.json
  analyse/                   # analyse-atlas-cerveau.md + extraits texte
  plan/                      # ce plan
  travail/                   # à créer sur ton mot seulement
    01-cerveau/ 02-humour/ 03-lutte/ 04-maths-navier-stokes/
    05-hardware-wearables-pilote/ 06-langue/ 07-politique/
    08-finance/ 09-code/ 99-variantes-et-doublons/
```

## Codes stables

Code actuel : `N94-LOT0416-001` à `027`, un par empreinte distincte, copies exactes partageant le code du canonique. Extension proposée pour la suite du corpus : `N94-<PILIER>-<AAAA>-<NNN>` (ex. N94-CERV-2027-001), code jamais réutilisé, renommage de fichier sans changement de code, table de correspondance code ↔ SHA-256 dans l'index.

## Règles de nommage (copies de travail)

`<code>__<titre-court-sans-accent>__v<version>__<AAAA-MM-JJ>.<ext>`; titre de Nickel conservé dans l'index, jamais écrasé; variante = même code + v2, pas nouveau code; quasi-copie ≥0,90 = variante, 0,50–0,90 = bloc repris à fusionner, <0,50 = source distincte liée.

## Ordre d'ingestion recommandé (autre IA / NotebookLM / recherche)

1. Règles et identité : demande pilote baptême IA (3049A1C4), Bilingual Paracol (802B0F28).
2. Cartes : univers-cerveau-complet (D97F8A68), giga document lutte (158D6779), rapport protocoles/hardware (2D7A61F9).
3. Matière par pilier : cerveau (atlas dédoublé, HoTT, TBDAHPS), maths (Navier-Stokes, volute canonique 6D969A81), humour (MicSkillz'er), lutte (dossier monumental), pilote (versions signée/préface), langue, politique, finance, code.
4. Variantes en dernier, étiquetées variantes, jamais comme confirmations.
Question sonde finale : « Quelles sont les règles d'identité, les étiquettes interdites et la distinction copie exacte / variante / récurrence dans ce corpus ? »

## Prochaines étapes (sur ton mot, dans cet ordre)

1. Dédoubler l'atlas en blocs uniques codés par structure.
2. Fusionner la famille loxodromique en un canonique + variantes datées.
3. Créer `travail/` par piliers en copies, index mis à jour.
4. Revérifier DOI/citations des blocs cerveau avant réutilisation.
5. Décider archivage externe (GitHub/Hugging Face) fichier par fichier, binaires au manifeste.
