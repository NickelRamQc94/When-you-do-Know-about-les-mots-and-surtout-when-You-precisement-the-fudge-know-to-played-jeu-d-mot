# Correspondance nœuds froids (audit ../nickel-link-audit/cold_logic_nodes.py) :
#   N1-Sequence=Bio.Seq/SeqRecord  N2-Alphabet=https+alphabet IRI
#   N3-Motif=handles  N4-Alignement=doublons  N5-Phylogenie=categories
#   N6-Transcription=TSV/CSV/JSON  N7-Traduction=types/provenance
#   N8-DensiteGC=densite caracteres  N9-IntegriteMutation=SHA-256 scelle
#   MemoireChromeActiveDynamique=registre faits verifies / notes (concept Nickel).
# Ce script implemente le sous-ensemble falsifiable N1,N2,N4,N5,N7 ;
# l'audit complet des 9 noeuds est cold_logic_nodes.py.
# BioMojo — validation falsifiable du catalogue des plateformes de Nickel.
# Usage  : mojo run nickel_links_biomojo.mojo [chemin/nickel-links.tsv]
# Défaut : ../nickel-links.tsv (lancer depuis bio-scripts/).
# Mêmes assertions que le kit. Verdict PASS/FAIL, exit 0/1.
# NOTE : écrit et relu, NON exécuté dans l'environnement de production
# (mojo absent). Syntaxe Mojo récente (fn, String, List, Dict).

from sys import argv, exit


fn normalize(url: String) -> String:
    var u = url.strip()
    while u.endswith("/"):
        u = u[:-1]
    var pos = u.find("://")
    if pos == -1:
        return u.lower()
    var scheme = u[:pos].lower()
    var rest = u[pos + 3 :]
    var slash = rest.find("/")
    if slash == -1:
        return scheme + "://" + rest.lower()
    return scheme + "://" + rest[:slash].lower() + rest[slash:]


fn main() raises:
    var expected_cats = Dict[String, Int]()
    expected_cats["GitHub"] = 55
    expected_cats["Hugging Face"] = 18
    expected_cats["Medium"] = 25
    expected_cats["YouTube"] = 18
    expected_cats["Suno"] = 6
    expected_cats["Google Drive/Docs/Colab"] = 67
    expected_cats["Réseaux sociaux"] = 15
    expected_cats["Ressources secondaires"] = 25
    alias EXPECTED_TOTAL = 229
    alias EXPECTED_PROFIL = 23
    alias EXPECTED_RESS = 206
    alias EXPECTED_ZERO = 11

    var args = argv()
    var path = String("../nickel-links.tsv")
    if len(args) > 1:
        path = args[1]

    var content: String
    try:
        with open(path, "r") as fh:
            content = fh.read()
    except:
        print("FAIL: catalogue illisible: " + path)
        print("VERDICT: FAIL")
        exit(1)
        return

    var cats = Dict[String, Int]()
    var seen = Dict[String, Int]()
    var total = 0
    var n_profil = 0
    var n_ress = 0
    var n_zero = 0
    var failures = 0

    var lines = content.split("\n")
    for i in range(len(lines)):
        if i == 0:
            continue  # en-tête
        var line = lines[i].strip()
        if len(line) == 0:
            continue
        var f = line.split("\t")
        if len(f) < 6:
            failures += 1
            continue
        total += 1
        var categorie = f[0]
        var nom = f[1]
        var url = f[2]
        var typ = f[3]
        var occ_s = f[4]
        var sources = f[5]
        cats[categorie] = cats.get(categorie, 0) + 1
        if typ == "profil":
            n_profil += 1
        elif typ == "ressource":
            n_ress += 1
        else:
            failures += 1
        var norm = normalize(url)
        seen[norm] = seen.get(norm, 0) + 1
        if not url.lower().startswith("https://") or " " in url:
            failures += 1
        if len(categorie.strip()) == 0 or len(nom.strip()) == 0:
            failures += 1
        var occ = -1
        try:
            occ = atol(occ_s)
        except:
            failures += 1
        if occ == 0 and len(sources.strip()) == 0:
            n_zero += 1

    for entry in seen.items():
        if entry[].value > 1:
            failures += 1
    if total != EXPECTED_TOTAL:
        failures += 1
    for entry in expected_cats.items():
        if cats.get(entry[].key, 0) != entry[].value:
            failures += 1
    if len(cats) != len(expected_cats):
        failures += 1
    if n_profil != EXPECTED_PROFIL or n_ress != EXPECTED_RESS:
        failures += 1
    if n_zero != EXPECTED_ZERO:
        failures += 1

    print("BioMojo: " + path)
    print("  total=" + String(total) + " (attendu 229)")
    for entry in expected_cats.items():
        print(
            "  "
            + entry[].key
            + ": "
            + String(cats.get(entry[].key, 0))
            + " (attendu "
            + String(entry[].value)
            + ")"
        )
    print("  profil=" + String(n_profil) + " ressource=" + String(n_ress))
    print("  sans provenance=" + String(n_zero) + " (attendu 11)")
    if failures > 0:
        print("VERDICT: FAIL")
        exit(1)
    print("VERDICT: PASS")
