#!/usr/bin/env python3
"""BioPython — nœuds froids sur les 1 875 URL externes uniques de Nickel.
Concepts Bio.* juxtaposés, bibliothèque standard (Biopython absent = dit).
Usage: python3 polyscript1875_biopython.py [liens-externes.csv] [--json]"""
import csv, hashlib, json, sys, collections, pathlib
EXPECTED = dict(total=1875, occurrences=23095, https=1752, http=123,
    plateformes=441, corpus=119200,
    top={"GitHub":753,"Google":98,"Hugging Face":79,"Medium":60,"YouTube":23,"Suno":6},
    motifs={"NickelRamQc94":343,"nickeldavidgrenier":43,"OoSK":57,"Junior":24,"PinnochIA":24},
    sha256="d76a98b6601243bbac6fc13456c73cce100f1c8a387fa42d58c88cc5a4a00007")
def main():
    args=[a for a in sys.argv[1:] if a!="--json"]; as_json="--json" in sys.argv
    p=pathlib.Path(args[0]) if args else pathlib.Path(__file__).resolve().parents[2]/"inventaire-jeux-de-mots-54-depots/liens-externes.csv"
    raw=p.read_bytes(); rows=list(csv.DictReader(raw.decode("utf-8").splitlines()))
    urls=[r["url"] for r in rows]; plat=collections.Counter(r["plateforme"] for r in rows)
    corpus="".join(urls)
    nodes=[]
    def node(name,concept,rule,ok,details): nodes.append(dict(noeud=name,concept=concept,regle=rule,ok=bool(ok),details=details))
    node("N1-Sequence","Bio.Seq/SeqRecord","total=1875",len(rows)==1875,{"total":len(rows)})
    node("N2-Alphabet","Bio.Alphabet","https=1752 ∧ http=123",
         sum(u.lower().startswith("https://") for u in urls)==1752 and sum(u.lower().startswith("http://") for u in urls)==123,
         {"https":sum(u.lower().startswith("https://") for u in urls),"http":sum(u.lower().startswith("http://") for u in urls)})
    motifs={m:sum(m.lower() in u.lower() for u in urls) for m in EXPECTED["motifs"]}
    node("N3-Motif","Bio.motifs","motifs handles = comptes scellés",motifs==EXPECTED["motifs"],motifs)
    node("N4-Alignement","Bio.Align","1875 séquences exactes uniques",len(set(urls))==1875,{"uniques":len(set(urls)),"uniques_casse_libre":len(set(u.lower() for u in urls))})
    node("N5-Phylogenie","Bio.Phylo","441 plateformes ∧ top scellé",len(plat)==441 and all(plat[k]==v for k,v in EXPECTED["top"].items()),{"plateformes":len(plat),"top":dict(plat.most_common(6))})
    node("N6-Transcription","Seq.transcribe","CSV relu = 1875 lignes + en-tête",raw.decode("utf-8").count("\n")>=1875,{"octets":len(raw)})
    occ=sum(int(r["occurrences"]) for r in rows)
    node("N7-Traduction","Seq.translate","occurrences totales=23095",occ==23095,{"occurrences":occ})
    node("N8-DensiteGC","gc_fraction","corpus=119200 caractères",len(corpus)==119200,
         {"corpus":len(corpus),"densite_chiffres":round(sum(c.isdigit() for c in corpus)/len(corpus),6)})
    sha=hashlib.sha256(raw).hexdigest()
    node("N9-IntegriteMutation","checksum","SHA-256 scellé",sha==EXPECTED["sha256"],{"sha256":sha})
    ok=all(n["ok"] for n in nodes)
    out=dict(fichier=str(p),graphe="N1->N2->N3->N4->N5->N6->N7->N8->N9->VERDICT",
             memoire="Memoire Chrome Active Dynamique: faits verifies separes des notes",
             noeuds=nodes,verdict="PASS" if ok else "FAIL")
    print(json.dumps(out,ensure_ascii=False,indent=2) if as_json else
          "\n".join(f"{n['noeud']}: {'OK' if n['ok'] else 'FAIL'} {n['details']}" for n in nodes)+f"\nVERDICT: {out['verdict']}")
    return 0 if ok else 1
if __name__=="__main__": sys.exit(main())
