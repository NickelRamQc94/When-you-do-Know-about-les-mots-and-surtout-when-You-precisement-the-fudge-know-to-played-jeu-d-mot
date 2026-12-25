#!/usr/bin/env python3
# Correspondance nœuds froids (audit ../nickel-link-audit/cold_logic_nodes.py) :
#   N1-Sequence=Bio.Seq/SeqRecord  N2-Alphabet=https+alphabet IRI
#   N3-Motif=handles  N4-Alignement=doublons  N5-Phylogenie=categories
#   N6-Transcription=TSV/CSV/JSON  N7-Traduction=types/provenance
#   N8-DensiteGC=densite caracteres  N9-IntegriteMutation=SHA-256 scelle
#   MemoireChromeActiveDynamique=registre faits verifies / notes (concept Nickel).
# Ce script implemente le sous-ensemble falsifiable N1,N2,N4,N5,N7 ;
# l'audit complet des 9 noeuds est cold_logic_nodes.py.
"""BioPython — validation falsifiable du catalogue des plateformes de Nickel.

Lit nickel-links.tsv (argument 1, sinon ../nickel-links.tsv relatif au script)
et vérifie les assertions du kit. Verdict PASS/FAIL, code de sortie 0 si PASS,
1 si FAIL. Aucune dépendance externe (bibliothèque standard seulement).
"""
import csv
import sys
from collections import Counter
from pathlib import Path
from urllib.parse import urlparse

EXPECTED_TOTAL = 229
EXPECTED_CATEGORIES = {
    "GitHub": 55,
    "Hugging Face": 18,
    "Medium": 25,
    "YouTube": 18,
    "Suno": 6,
    "Google Drive/Docs/Colab": 67,
    "Réseaux sociaux": 15,
    "Ressources secondaires": 25,
}
EXPECTED_TYPES = {"profil": 23, "ressource": 206}
# 10 dépôts de la liste de Nickel sans URL dans l'inventaire + profil
# Hugging Face NickelDGre ajouté depuis le handle vérifié (voir rapport).
EXPECTED_ZERO_PROVENANCE = 11


def normalize(url: str) -> str:
    p = urlparse(url.strip())
    return f"{p.scheme.lower()}://{p.netloc.lower()}{p.path.rstrip('/')}" + (
        f"?{p.query}" if p.query else ""
    )


def main() -> int:
    path = (
        Path(sys.argv[1])
        if len(sys.argv) > 1
        else Path(__file__).resolve().parent.parent / "nickel-links.tsv"
    )
    failures = []
    try:
        with path.open(encoding="utf-8", newline="") as fh:
            rows = list(csv.DictReader(fh, delimiter="\t"))
    except OSError as exc:
        print(f"FAIL: catalogue illisible: {path} ({exc})")
        return 1

    if not rows or set(rows[0]) != {
        "categorie", "nom", "url", "type", "occurrences", "sources"
    }:
        failures.append(f"en-tête inattendu: {list(rows[0]) if rows else 'vide'}")

    cats = Counter(r["categorie"] for r in rows)
    types = Counter(r["type"] for r in rows)
    if len(rows) != EXPECTED_TOTAL:
        failures.append(f"total {len(rows)} != {EXPECTED_TOTAL}")
    if dict(cats) != EXPECTED_CATEGORIES:
        failures.append(f"catégories {dict(cats)} != {EXPECTED_CATEGORIES}")
    if dict(types) != EXPECTED_TYPES:
        failures.append(f"types {dict(types)} != {EXPECTED_TYPES}")

    seen = Counter(normalize(r["url"]) for r in rows)
    dupes = [u for u, n in seen.items() if n > 1]
    if dupes:
        failures.append(f"URL normalisées en double: {dupes}")

    zero_provenance = 0
    for i, r in enumerate(rows, start=2):
        p = urlparse(r["url"].strip())
        if p.scheme.lower() != "https" or "." not in p.netloc or " " in r["url"]:
            failures.append(f"ligne {i}: URL invalide {r['url']!r}")
        if r["type"] not in EXPECTED_TYPES:
            failures.append(f"ligne {i}: type inconnu {r['type']!r}")
        if not r["categorie"].strip() or not r["nom"].strip():
            failures.append(f"ligne {i}: catégorie ou nom vide")
        if not r["occurrences"].isdigit():
            failures.append(f"ligne {i}: occurrences non entier {r['occurrences']!r}")
        elif int(r["occurrences"]) == 0 and not r["sources"].strip():
            zero_provenance += 1
    if zero_provenance != EXPECTED_ZERO_PROVENANCE:
        failures.append(
            f"entrées sans provenance {zero_provenance} != {EXPECTED_ZERO_PROVENANCE}"
        )

    print(f"BioPython: {path}")
    print(f"  total={len(rows)} (attendu {EXPECTED_TOTAL})")
    for cat in sorted(EXPECTED_CATEGORIES):
        print(f"  {cat}: {cats.get(cat, 0)} (attendu {EXPECTED_CATEGORIES[cat]})")
    print(f"  profil={types.get('profil', 0)} ressource={types.get('ressource', 0)}")
    print(f"  sans provenance={zero_provenance} (attendu {EXPECTED_ZERO_PROVENANCE})")
    if failures:
        for f in failures:
            print(f"  FAIL: {f}")
        print("VERDICT: FAIL")
        return 1
    print("VERDICT: PASS")
    return 0


if __name__ == "__main__":
    sys.exit(main())
