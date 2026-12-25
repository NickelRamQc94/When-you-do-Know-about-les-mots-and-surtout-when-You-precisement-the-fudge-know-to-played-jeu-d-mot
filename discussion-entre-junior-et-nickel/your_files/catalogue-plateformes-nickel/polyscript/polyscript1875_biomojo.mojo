# BioMojo — nœuds froids 1875 URL. Mojo: syntaxe Python-like, performance systeme.
# mojo run polyscript1875_biomojo.mojo -- liens-externes.csv
from sys import argv

fn main() raises:
    var path = argv()[1] if len(argv()) > 1 else "../../inventaire-jeux-de-mots-54-depots/liens-externes.csv"
    var text: String
    with open(path, "r") as f:
        text = f.read()
    var lines = text.split("\n")
    var total = 0
    var https = 0
    var http = 0
    var motif = 0
    for i in range(1, len(lines)):
        var line = lines[i]
        if len(line) == 0:
            continue
        total += 1
        var low = line.lower()
        if low.startswith("https://") or low.startswith("\"https://"):
            https += 1
        elif low.startswith("http://") or low.startswith("\"http://"):
            http += 1
        if "nickelramqc94" in low:
            motif += 1
    print("N1 total=", total, " N2 https~=", https, " http~=", http, " N3 motif(lignes)=", motif)
    if total == 1875 and https >= 1745 and http >= 122:
        print("VERDICT: PASS")
    else:
        print("VERDICT: FAIL")
