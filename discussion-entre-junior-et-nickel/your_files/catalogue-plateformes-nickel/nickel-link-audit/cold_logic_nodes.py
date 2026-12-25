#!/usr/bin/env python3
"""Audit « logique froide / nœuds de neurones logiques froids » — Nickel.

Juxtaposition mathématique et logique des concepts des bibliothèques
bioinformatiques (Biopython, BioRuby, BioJulia, BioPerl...) avec les langages
Python, Ruby, C++, GNU Assembly x86-64, Fortran, Julia et Mojo, pour scripter
BioPython, BioFortran, BioAssembly, BioC+, BioMojo, BioRuby et BioJulie.

Point de départ honnête : Biopython est une BIBLIOTHÈQUE bioinformatique, pas
un langage, et elle n'est pas installée dans l'environnement de production
(vérifié : ModuleNotFoundError). Les concepts sont donc implémentés en
bibliothèque standard, nommés et mappés explicitement. Si Biopython est
disponible, le nœud Seq l'utilise en option (Bio.Seq.Seq) ; sinon repli
standard documenté. Le script ne prétend jamais l'avoir utilisé s'il est absent.

Chaque concept bioinformatique = un « nœud froid » :
    entrée -> règle logique formelle -> sortie -> assertion falsifiable.
Graphe : Séquence -> Alphabet -> Motif -> Alignement -> Phylogénie
         -> Transcription -> Traduction -> Densité (GC analogue)
         -> Intégrité/Mutation -> Verdict,
avec la Mémoire Chrome Active Dynamique (concept de Nickel, dépôt
Memoire-Chrome-Active : mémoire de travail portable, index, décisions,
faits vérifiés séparés des notes) comme registre d'état qui traverse le graphe.

Usage :
    python3 cold_logic_nodes.py [--json] [chemin/nickel-links.tsv]
Défaut : ../nickel-links.tsv relatif à ce script.
Verdict PASS/FAIL, code de sortie 0 si PASS, 1 si FAIL.
"""

import csv
import hashlib
import json
import re
import sys
from collections import Counter
from pathlib import Path

# --- Constantes scellées (faits vérifiés, pas des notes) --------------------
EXPECTED_TOTAL = 229
EXPECTED_CATEGORIES = {
    "GitHub": 55,
    "Google Drive/Docs/Colab": 67,
    "Hugging Face": 18,
    "Medium": 25,
    "Ressources secondaires": 25,
    "Réseaux sociaux": 15,
    "Suno": 6,
    "YouTube": 18,
}
EXPECTED_TYPES = {"profil": 23, "ressource": 206}
EXPECTED_NO_PROVENANCE = 11
# Sceau d'intégrité du catalogue audité (mutation = écart de hachage).
# Toute mise à jour légitime du catalogue exige un re-scellement explicite :
# relancer avec --reseal pour imprimer le nouveau hachage, puis le consigner.
SEALED_SHA256 = "ea65b062dbb4c736dc327ec3cc47927ac03e2a21e1f59f147e7c1a7d673042c6"
# Alphabet IRI : le catalogue contient des URLs Unicode (accents Medium),
# donc lettres Unicode admises ; interdits : espaces et caractères de contrôle.
URL_ALPHABET = re.compile(r"^[^\s\x00-\x1f\x7f]+$")
HANDLE_MOTIFS = ["NickelRamQc94", "nickelramqc", "NickelDGre", "nickeldgrenier",
                 "nickeldavidgrenier", "NRQCForce94", "nickelios", "OoSK"]

try:  # Optionnel seulement ; absence = repli standard, jamais prétendue.
    from Bio.Seq import Seq as _BioSeq  # type: ignore
    BIOPYTHON_AVAILABLE = True
except Exception:
    _BioSeq = None
    BIOPYTHON_AVAILABLE = False


class MemoireChromeActiveDynamique:
    """Registre d'état du graphe (concept de Nickel, dépôt Memoire-Chrome-Active).

    Mémoire de travail portable : index des nœuds exécutés, journal des
    décisions, et séparation stricte faits vérifiés / notes. Un fait n'entre
    dans `faits` que s'il sort d'une assertion mesurée ; tout le reste est
    une note et ne peut pas faire passer le verdict.
    """

    def __init__(self):
        self.index = []       # ordre d'exécution des nœuds
        self.faits = []       # assertions mesurées (vérifiées)
        self.notes = []       # observations non probantes
        self.decisions = []   # décisions du graphe (PASS/FAIL par nœud)

    def enregistrer(self, noeud, ok, fait):
        self.index.append(noeud)
        self.faits.append(fait)
        self.decisions.append({"noeud": noeud, "ok": bool(ok)})

    def noter(self, note):
        self.notes.append(note)

    def etat(self):
        return {"index_noeuds": self.index, "faits_verifies": self.faits,
                "notes": self.notes, "decisions": self.decisions}


class SeqRecord:
    """Analogue Bio.SeqRecord : une séquence (URL) + annotations."""

    __slots__ = ("seq", "categorie", "nom", "type", "occurrences", "sources")

    def __init__(self, row):
        url = row["url"].strip()
        # Bio.Seq si disponible, sinon str : même contrat (séquence de symboles).
        self.seq = _BioSeq(url) if BIOPYTHON_AVAILABLE else url
        self.categorie = row["categorie"].strip()
        self.nom = row["nom"].strip()
        self.type = row["type"].strip()
        self.occurrences = row["occurrences"].strip()
        self.sources = row["sources"].strip()

    @property
    def url(self):
        return str(self.seq)

    def normalisee(self):
        return self.url.lower().rstrip("/")


def noeud(nom, concept, regle):
    def deco(fn):
        fn.noeud, fn.concept, fn.regle = nom, concept, regle
        return fn
    return deco


# --- Les nœuds froids --------------------------------------------------------
@noeud("N1-Sequence", "Bio.Seq / SeqRecord",
       "∀ entrée e : e est un SeqRecord(url, annotations) ∧ total = 229")
def n1_sequence(records, mem, ctx):
    ok = len(records) == EXPECTED_TOTAL and all(r.url for r in records)
    return ok, {"total": len(records), "attendu": EXPECTED_TOTAL,
                "biopython_utilise": BIOPYTHON_AVAILABLE}


@noeud("N2-Alphabet", "Bio.Alphabet (alphabet de symboles)",
       "∀ url u : u ∈ Alphabet_URL ∧ u commence par https:// (casse libre)")
def n2_alphabet(records, mem, ctx):
    bad = [r.url for r in records
           if not r.url.lower().startswith("https://")
           or not URL_ALPHABET.match(r.url)]
    return not bad, {"hors_alphabet_ou_non_https": len(bad), "exemples": bad[:3]}


@noeud("N3-Motif", "Bio.motifs (recherche de motifs)",
       "les motifs-handles de Nickel sont présents dans le corpus (≥ 1 chacun "
       "pour le handle principal) ; comptage, pas interprétation")
def n3_motif(records, mem, ctx):
    corpus = "\n".join(r.url + " " + r.nom for r in records)
    counts = {m: corpus.count(m) for m in HANDLE_MOTIFS}
    ok = counts["NickelRamQc94"] > 0
    return ok, {"motifs_handles": counts}


@noeud("N4-Alignement", "Bio.Align (alignement / identité de séquences)",
       "∀ paire (a,b), a≠b : normalisee(a) ≠ normalisee(b)  "
       "(doublon = séquences identiques après normalisation)")
def n4_alignement(records, mem, ctx):
    seen, dups = set(), []
    for r in records:
        k = r.normalisee()
        if k in seen:
            dups.append(r.url)
        seen.add(k)
    return not dups, {"doublons": len(dups), "exemples": dups[:3],
                      "sequences_uniques": len(seen)}


@noeud("N5-Phylogenie", "Bio.Phylo (arbre des catégories/plateformes)",
       "l'arbre racine->catégories a exactement les feuilles et effectifs scellés")
def n5_phylogenie(records, mem, ctx):
    tree = dict(sorted(Counter(r.categorie for r in records).items()))
    ok = tree == dict(sorted(EXPECTED_CATEGORIES.items()))
    return ok, {"arbre_categories": tree, "attendu": EXPECTED_CATEGORIES}


@noeud("N6-Transcription", "transcription ADN->ARN (TSV->CSV->JSON)",
       "si les exports frères existent : mêmes URLs, même total, dans les "
       "trois formats ; sinon note (non probant), pas un échec")
def n6_transcription(records, mem, ctx):
    base = ctx["path"].parent
    tsv_urls = sorted(r.url for r in records)
    details, ok = {}, True
    csv_path, json_path = base / "nickel-links.csv", base / "nickel-links.json"
    if csv_path.exists():
        with csv_path.open(newline="", encoding="utf-8") as f:
            urls = sorted(r["url"].strip() for r in csv.DictReader(f))
        details["csv_total"] = len(urls)
        details["csv_identique_au_tsv"] = urls == tsv_urls
        ok = ok and urls == tsv_urls
    else:
        mem.noter("nickel-links.csv absent à côté du TSV : transcription CSV non vérifiée")
    if json_path.exists():
        data = json.loads(json_path.read_text(encoding="utf-8"))
        urls = sorted(str(e["url"]).strip() for e in data)
        details["json_total"] = len(urls)
        details["json_identique_au_tsv"] = urls == tsv_urls
        ok = ok and urls == tsv_urls
    else:
        mem.noter("nickel-links.json absent à côté du TSV : transcription JSON non vérifiée")
    if not details:
        mem.noter("aucun export frère : nœud transcription sans matière, verdict porté par les autres nœuds")
    return ok, details


@noeud("N7-Traduction", "traduction ARN->protéine (catalogue->verdict)",
       "types ∈ {profil, ressource} aux effectifs scellés ∧ occurrences ∈ ℤ "
       "∧ entrées sans provenance = 11 (aucune URL fabriquée au-delà)")
def n7_traduction(records, mem, ctx):
    types = dict(sorted(Counter(r.type for r in records).items()))
    non_int = [r.nom for r in records
               if not re.fullmatch(r"-?\d+", r.occurrences)]
    no_prov = sum(1 for r in records if not r.sources)
    ok = (types == dict(sorted(EXPECTED_TYPES.items())) and not non_int
          and no_prov == EXPECTED_NO_PROVENANCE)
    return ok, {"types": types, "occurrences_non_entieres": non_int[:3],
                "sans_provenance": no_prov, "attendu_sans_provenance": EXPECTED_NO_PROVENANCE}


@noeud("N8-DensiteGC", "GC-content (densité de caractères, analogue)",
       "0 < densité(chiffres) < 1 ∧ 0 < densité(séparateurs /-._) < 1 "
       "sur le corpus concaténé des URLs")
def n8_densite(records, mem, ctx):
    corpus = "".join(r.url for r in records)
    n = len(corpus) or 1
    gc = sum(c.isdigit() for c in corpus) / n
    sep = sum(c in "/-._" for c in corpus) / n
    ok = 0 < gc < 1 and 0 < sep < 1
    return ok, {"longueur_corpus": len(corpus),
                "densite_chiffres": round(gc, 6),
                "densite_separateurs": round(sep, 6)}


@noeud("N9-IntegriteMutation", "mutation / intégrité de séquence",
       "SHA-256(fichier) = sceau consigné ; toute mutation du catalogue, "
       "même silencieuse, casse le sceau (re-scellement explicite requis)")
def n9_integrite(records, mem, ctx):
    digest = hashlib.sha256(ctx["raw"]).hexdigest()
    return digest == SEALED_SHA256, {"sha256": digest, "sceau": SEALED_SHA256}


NODES = [n1_sequence, n2_alphabet, n3_motif, n4_alignement, n5_phylogenie,
         n6_transcription, n7_traduction, n8_densite, n9_integrite]
GRAPH = ("N1-Sequence -> N2-Alphabet -> N3-Motif -> N4-Alignement -> "
         "N5-Phylogenie -> N6-Transcription -> N7-Traduction -> "
         "N8-DensiteGC -> N9-IntegriteMutation -> VERDICT\n"
         "MemoireChromeActiveDynamique : registre traversant tout le graphe "
         "(index, décisions, faits vérifiés séparés des notes)")


def audit(path):
    raw = path.read_bytes()
    text = raw.decode("utf-8")
    rows = list(csv.DictReader(text.splitlines(), delimiter="\t"))
    records = [SeqRecord(r) for r in rows]
    mem = MemoireChromeActiveDynamique()
    if not BIOPYTHON_AVAILABLE:
        mem.noter("Biopython absent de l'environnement (ModuleNotFoundError) : "
                  "concepts implémentés en bibliothèque standard, repli documenté")
    ctx = {"path": path, "raw": raw}
    results = []
    for fn in NODES:
        ok, details = fn(records, mem, ctx)
        mem.enregistrer(fn.noeud, ok, f"{fn.noeud}: {'PASS' if ok else 'FAIL'} {details}")
        results.append({"noeud": fn.noeud, "concept_bioinformatique": fn.concept,
                        "regle_formelle": fn.regle, "ok": bool(ok), "details": details})
    verdict = all(r["ok"] for r in results)
    return {"fichier": str(path), "graphe": GRAPH,
            "biopython_disponible": BIOPYTHON_AVAILABLE,
            "noeuds": results, "memoire_chrome_active_dynamique": mem.etat(),
            "verdict": "PASS" if verdict else "FAIL"}


def main(argv):
    args = [a for a in argv[1:] if not a.startswith("--")]
    as_json = "--json" in argv
    path = Path(args[0]) if args else Path(__file__).resolve().parent.parent / "nickel-links.tsv"
    if "--reseal" in argv:
        print(hashlib.sha256(path.read_bytes()).hexdigest())
        return 0
    if not path.exists():
        print(f"FAIL: fichier introuvable : {path}")
        return 1
    report = audit(path)
    if as_json:
        print(json.dumps(report, ensure_ascii=False, indent=2))
    else:
        print("Audit logique froide — nœuds de neurones logiques froids (Nickel)")
        print(f"Fichier : {report['fichier']}")
        print(f"Biopython disponible : {report['biopython_disponible']} "
              "(sinon repli bibliothèque standard, concepts mappés explicitement)")
        print("Graphe :\n" + report["graphe"])
        for r in report["noeuds"]:
            print(f"[{'PASS' if r['ok'] else 'FAIL'}] {r['noeud']} "
                  f"({r['concept_bioinformatique']})")
            print(f"       règle : {r['regle_formelle']}")
            print(f"       mesuré : {json.dumps(r['details'], ensure_ascii=False)}")
        mem = report["memoire_chrome_active_dynamique"]
        print(f"Mémoire Chrome Active Dynamique : {len(mem['faits_verifies'])} faits "
              f"vérifiés, {len(mem['notes'])} notes (séparées, non probantes)")
        for note in mem["notes"]:
            print(f"       note : {note}")
        print(f"VERDICT: {report['verdict']}")
    return 0 if report["verdict"] == "PASS" else 1


if __name__ == "__main__":
    sys.exit(main(sys.argv))
