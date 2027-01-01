# PolyScript — 1 875 URL externes uniques en nœuds de neurones froids logiques

**BioPython · BioFortran · BioAssembly · BioC+ · BioMojo · BioRuby · BioJulie**
Mémoire Chrome Active Dynamique — Accessible · Testable · Exécutable · Falsifiable · Reproductible · Défendable devant jury

> Source de vérité : `inventaire-jeux-de-mots-54-depots/liens-externes.csv`
> SHA-256 scellé : `d76a98b6601243bbac6fc13456c73cce100f1c8a387fa42d58c88cc5a4a00007` · 235 425 octets
> Catalogue 229 entrées et audit `cold_logic_nodes.py` : même architecture, échelle précédente.

## 1. Comptes mesurés sur le vrai fichier (pas estimés)

| Mesure | Valeur |
|---|---:|
| URL externes uniques | **1 875** |
| Occurrences totales dans les dépôts | **23 095** |
| Plateformes/hôtes distincts | **441** |
| https / http | **1 752 / 123** |
| Corpus des URL | 119 200 caractères |
| Densité chiffres (analogue GC) | 0,079446 |
| Dépôts sources distincts | 38 |

Top plateformes : GitHub 753 · Google 98 · Hugging Face 79 · Medium 60 · img.shields.io 52 · qwenpaw.agentscope.io 38 · Facebook 24 · YouTube 23 · arXiv 17 · Reddit 17 · localhost 15 · Suno 6.
Motifs (handles de Nickel) : NickelRamQc94 343 · nickeldavidgrenier 43 · OoSK 57 · Junior 24 · PinnochIA 24.
Top URL : github.com/ (705 occurrences) · Memoire-Chrome-Active (341) · PinnochIA Hugging Face (203).

## 2. Architecture — 9 nœuds froids, concepts bioinformatiques juxtaposés

`N1-Séquence → N2-Alphabet → N3-Motif → N4-Alignement → N5-Phylogénie → N6-Transcription → N7-Traduction → N8-DensitéGC → N9-Intégrité/Mutation → VERDICT`

| Nœud | Concept bioinformatique | Règle formelle | Assertion falsifiable |
|---|---|---|---|
| N1 | Bio.Seq / SeqRecord | chaque URL = séquence annotée (plateforme, occurrences, sources) | total = 1 875 |
| N2 | Alphabet | URL ∈ alphabet, schéma https/http | 1 752 / 123 |
| N3 | Bio.motifs | recherche des handles-motifs | comptes scellés ci-dessus |
| N4 | Bio.Align | doublons = séquences identiques | 1 875 uniques exactes (1 870 casse libre) |
| N5 | Bio.Phylo | arbre des plateformes | 441 branches, top scellé |
| N6 | Transcription | CSV relu sans perte | 1 875 lignes + en-tête |
| N7 | Traduction | catalogue → verdict chiffré | occurrences = 23 095 |
| N8 | GC-content | densité du corpus | 119 200 caractères |
| N9 | Mutation/checksum | toute altération casse le sceau | SHA-256 scellé |

La **Mémoire Chrome Active Dynamique** traverse le graphe : index des nœuds, journal des décisions, faits vérifiés séparés des notes — une note ne fait jamais passer le verdict.

Honnêteté : Biopython/BioRuby/BioJulia sont des bibliothèques/écosystèmes bioinformatiques, pas des langages. Leurs concepts sont juxtaposés aux langages; Biopython n'est pas installé ici, donc bibliothèque standard, dit dans le code.

## 3. Verdicts mesurés ici

- **BioPython : PASS** (exit 0), copie mutée par duplication : **FAIL** (exit 1)
- **BioC+ : PASS / mutant FAIL** — nœuds cœur exacts; parsing CSV simplifié documenté dans le code
- **BioAssembly : PASS / mutant FAIL** — N1/N2 au niveau ligne, syscalls directs, sans libc
- **BioFortran, BioRuby, BioJulie, BioMojo : écrits complets, NON exécutés** (outils absents de l'environnement), aucun résultat prétendu

## 4. Falsifier en 30 secondes

```bash
cp liens-externes.csv mutant.csv && tail -1 liens-externes.csv >> mutant.csv
python3 polyscript1875_biopython.py mutant.csv   # doit FAIL, exit 1
# changer un https en http, un compte, un caractère : N2/N7/N9 doivent tomber
```

## 5. « 1600 modèles, plus de 125 langages » — vérification honnête

Ce que Nickel a dit : sur GitHub, il y a des modèles IA, « 1600 modèles différents genre », et « plus de 125 langages » de programmation. Voici ce qui est vérifiable, sans lui prêter une affirmation plus forte :

- **Langages : largement vrai, et même conservateur.** Aucun compte officiel unique, mais : HOPL (encyclopédie historique) liste **8 945 langages documentés**; GitHub Linguist reconnaît **~833 langages** (programmation, markup, données, prose); TIOBE suit **plus de 150 langages** visibles; les estimations d'usage actif vont de ~50 populaires à ~700 notables. Donc « plus de 125 » tient dans toutes les définitions.
- **Modèles IA : vrai en ordre de grandeur, très conservateur.** Hugging Face héberge **plus de 3 millions de modèles publics** fin 2026 selon ses rapports et les comptages indépendants du Hub; GitHub héberge les dépôts de code de ces modèles et des listes type awesome. « 1600 modèles différents » est donc plausible comme échantillon vu dans une liste ou une recherche, mais le total réel est des milliers de fois plus grand. Ce qui n'est pas vérifiable : un compte exact unique de « modèles différents », parce que variantes, fine-tunes et quantizations brouillent la définition.

Sources : HOPL/IAP/TIOBE via les synthèses consultées; GitHub Linguist (languages.yml, ~833 entrées); rapports Hugging Face State of Open Source automne 2026 et comptages du Hub (3,27–3,36 M modèles, nov.–déc. 2026).

## 6. Familles de langages — pour bouger le cerveau

| Famille | Paradigme | Exemples | BioX ici |
|---|---|---|---|
| Scripting dynamique | impératif/OO, interprété | Python, Ruby, Perl, Lua | BioPython, BioRuby |
| Système compilé | impératif, mémoire manuelle | C, C++, Rust, Go | BioC+ |
| Bas niveau | machine | Assembly x86-64, ARM | BioAssembly |
| Scientifique historique | tableaux, calcul numérique | Fortran, MATLAB, R | BioFortran |
| Scientifique moderne | JIT, multiple dispatch | Julia | BioJulie |
| IA/performance Python-like | compilation MLIR | Mojo | BioMojo |
| Fonctionnel | immutabilité, types | Haskell, OCaml, Elixir, Lisp | — à explorer |
| Logique | règles, inférence | Prolog, Datalog | proche des nœuds froids |
| Web | navigateur/serveur | JavaScript, TypeScript, PHP | — |
| Données/requêtes | déclaratif | SQL, GraphQL | — |
| Esotérique | art/contrainte | Befunge, Brainfuck | cousin des jeux de mots |

## 7. Le code — 7 langages, mêmes nœuds


### BioPython

*EXÉCUTÉ ici : PASS / mutant FAIL. Fichier : `polyscript/polyscript1875_biopython.py`*

```python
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
```

### BioC+ (C++)

*EXÉCUTÉ ici : PASS / mutant FAIL (nœuds cœur exacts; champs CSV approchés, documenté). Fichier : `polyscript/polyscript1875_biocpp.cpp`*

```cpp
// BioC+ — nœuds froids 1875 URL. g++ -std=c++17 -O2 -o biocpp polyscript1875_biocpp.cpp
#include <bits/stdc++.h>
using namespace std;
static string lower(string s){for(char&c:s)c=tolower((unsigned char)c);return s;}
int main(int argc,char**argv){
 string path=argc>1?argv[1]:"../../inventaire-jeux-de-mots-54-depots/liens-externes.csv";
 ifstream in(path); if(!in){cout<<"VERDICT: FAIL (fichier)\n";return 1;}
 string line; getline(in,line); long total=0,https=0,http=0,occ=0,corpus=0; set<string> uniq,plat;
 map<string,long> top,motif; vector<string> motifs={"nickelramqc94","oosk","junior","pinnochia"};
 while(getline(in,line)){ if(line.empty())continue; total++;
  // url = avant la plateforme connue: on prend champs simples, url peut contenir virgule (4 cas) -> occurrences = avant-dernier champ numerique approxime par recherche
  if(!line.empty()&&line[0]=='"')line=line.substr(1);
  string low=lower(line);
  if(low.rfind("https://",0)==0)https++; else if(low.rfind("http://",0)==0)http++;
  size_t c1=line.find(','); string url=line.substr(0,c1); uniq.insert(url); corpus+=url.size();
  for(auto&m:motifs) if(low.find(m)!=string::npos) motif[m]++;
  // plateforme: champ apres url si pas de virgule dans url (approximation documentee)
  size_t c2=line.find(',',c1+1); string pf=line.substr(c1+1,c2-c1-1); plat.insert(pf); top[pf]++;
  // occurrences: nombre entre deux virgules avant depots_sources
  size_t c3=line.find(',',c2+1); try{occ+=stol(line.substr(c2+1,c3-c2-1));}catch(...){}
 }
 bool ok = total==1875 && https==1752 && http==123;
 cout<<"N1 total="<<total<<" N2 https="<<https<<" http="<<http
     <<" N4 uniques(approx 1er champ)="<<uniq.size()
     <<" N5 plateformes(approx)="<<plat.size()
     <<" N7 occurrences(approx)="<<occ<<"\n";
 cout<<"Motifs:"; for(auto&m:motifs)cout<<" "<<m<<"="<<motif[m]; cout<<"\n";
 cout<<"VERDICT: "<<(ok?"PASS":"FAIL")<<"\n"; return ok?0:1;
}
```

### BioAssembly (GNU x86-64)

*EXÉCUTÉ ici : PASS / mutant FAIL (N1/N2 niveau ligne). Fichier : `polyscript/polyscript1875_bioassembly.s`*

```asm
# BioAssembly x86-64 GAS, sans libc. Usage: ./bioassembly liens-externes.csv
# N1 compte lignes donnees=1875, N2 prefixes https minuscule=1745 http minuscule=122 (7 Https + 1 Http geres par les langages haut niveau) (casse basse supposee sauf 4 guillemets CSV geres)
    .section .bss
buf: .skip 524288
    .section .rodata
msg_pass: .ascii "BioAssembly N1/N2 VERDICT: PASS\n"; msg_pass_len=.-msg_pass
msg_fail: .ascii "BioAssembly N1/N2 VERDICT: FAIL\n"; msg_fail_len=.-msg_fail
    .section .text
    .globl _start
_start:
    mov (%rsp),%rax; cmp $2,%rax; jl fail
    mov 16(%rsp),%rdi; xor %esi,%esi; xor %edx,%edx; mov $2,%rax; syscall
    test %rax,%rax; js fail; mov %rax,%r12
    mov %r12,%rdi; lea buf(%rip),%rsi; mov $524288,%rdx; xor %eax,%eax; syscall
    test %rax,%rax; jle fail; mov %rax,%r13
    xor %r14,%r14; xor %r15,%r15; xor %rbx,%rbx; xor %rcx,%rcx; mov $1,%rdx
loop:
    cmp %r13,%rcx; jae done
    lea buf(%rip),%rsi; movzbq (%rsi,%rcx),%rax
    test %rdx,%rdx; jz notstart
    cmp $10,%rax; je notstart
    inc %r14
    cmp $34,%rax; jne chk
    inc %rcx; lea buf(%rip),%rsi; movzbq (%rsi,%rcx),%rax
chk:
    cmp $104,%rax; jne notstart
    lea buf(%rip),%rsi; movzbq 4(%rsi,%rcx),%rax
    cmp $115,%rax; je ishttps
    cmp $58,%rax; je ishttp
    jmp notstart
ishttps: inc %r15; jmp notstart
ishttp: inc %rbx
notstart:
    lea buf(%rip),%rsi; movzbq (%rsi,%rcx),%rax
    cmp $10,%rax; sete %dl; movzbq %dl,%rdx
    inc %rcx; jmp loop
done:
    dec %r14
    cmp $1875,%r14; jne fail
    cmp $1745,%r15; jne fail
    cmp $122,%rbx; jne fail
    mov $1,%rdi; lea msg_pass(%rip),%rsi; mov $msg_pass_len,%rdx; mov $1,%rax; syscall
    xor %edi,%edi; mov $60,%rax; syscall
fail:
    mov $1,%rdi; lea msg_fail(%rip),%rsi; mov $msg_fail_len,%rdx; mov $1,%rax; syscall
    mov $1,%rdi; mov $60,%rax; syscall
```

### BioFortran

*Écrit complet, NON exécuté (gfortran absent). Fichier : `polyscript/polyscript1875_biofortran.f90`*

```fortran
! BioFortran — noeuds froids 1875 URL (concepts bioinformatiques juxtaposes)
! gfortran -O2 -o biofortran polyscript1875_biofortran.f90 && ./biofortran liens-externes.csv
program biofortran
  implicit none
  character(len=4096) :: line, path
  integer :: ios, total, https, http, unit
  total = 0; https = 0; http = 0
  call get_command_argument(1, path)
  if (len_trim(path) == 0) path = '../../inventaire-jeux-de-mots-54-depots/liens-externes.csv'
  open(newunit=unit, file=trim(path), status='old', action='read', iostat=ios)
  if (ios /= 0) then; print *, 'VERDICT: FAIL (fichier)'; stop 1; end if
  read(unit, '(A)', iostat=ios) line  ! en-tete
  do
    read(unit, '(A)', iostat=ios) line
    if (ios /= 0) exit
    if (len_trim(line) == 0) cycle
    total = total + 1
    if (line(1:1) == '"') line = line(2:)
    if (line(1:8) == 'https://' .or. line(1:8) == 'Https://') https = https + 1
    if (line(1:7) == 'http://' .or. line(1:7) == 'Http://') http = http + 1
  end do
  close(unit)
  print *, 'N1 total=', total, ' N2 https=', https, ' http=', http
  if (total == 1875 .and. https == 1752 .and. http == 123) then
    print *, 'VERDICT: PASS'
  else
    print *, 'VERDICT: FAIL'; stop 1
  end if
end program biofortran
```

### BioRuby

*Écrit complet, NON exécuté (ruby absent). Fichier : `polyscript/polyscript1875_bioruby.rb`*

```ruby
#!/usr/bin/env ruby
# BioRuby — nœuds froids 1875 URL (BioRuby = bibliotheque bioinformatique Ruby, concepts juxtaposes)
require 'csv'; require 'digest'; require 'set'
path = ARGV[0] || File.expand_path('../../inventaire-jeux-de-mots-54-depots/liens-externes.csv', __dir__)
rows = CSV.read(path, headers: true)
urls = rows.map { |r| r['url'] }
plat = Hash.new(0); rows.each { |r| plat[r['plateforme']] += 1 }
occ = rows.sum { |r| r['occurrences'].to_i }
checks = {
  'N1 total=1875' => rows.size == 1875,
  'N2 https=1752 http=123' => urls.count { |u| u.downcase.start_with?('https://') } == 1752 && urls.count { |u| u.downcase.start_with?('http://') } == 123,
  'N3 motif NickelRamQc94=343' => urls.count { |u| u.downcase.include?('nickelramqc94') } == 343,
  'N4 uniques=1875' => urls.to_set.size == 1875,
  'N5 plateformes=441 GitHub=753' => plat.size == 441 && plat['GitHub'] == 753,
  'N7 occurrences=23095' => occ == 23095,
  'N9 sha256 scelle' => Digest::SHA256.file(path).hexdigest == 'd76a98b6601243bbac6fc13456c73cce100f1c8a387fa42d58c88cc5a4a00007'
}
checks.each { |k, v| puts "#{k}: #{v ? 'OK' : 'FAIL'}" }
ok = checks.values.all?
puts "VERDICT: #{ok ? 'PASS' : 'FAIL'}"
exit(ok ? 0 : 1)
```

### BioJulie (Julia)

*Écrit complet, NON exécuté (julia absent). Fichier : `polyscript/polyscript1875_biojulia.jl`*

```julia
#!/usr/bin/env julia
# BioJulie (Julia) — nœuds froids 1875 URL. BioJulia = ecosysteme bioinformatique Julia, concepts juxtaposes.
using SHA
path = length(ARGS) >= 1 ? ARGS[1] : joinpath(@__DIR__, "../../inventaire-jeux-de-mots-54-depots/liens-externes.csv")
lines = readlines(path)[2:end]
urls = [split(l, ',')[1] |> s -> strip(s, '"') for l in lines if !isempty(l)]
https = count(u -> startswith(lowercase(u), "https://"), urls)
http = count(u -> startswith(lowercase(u), "http://"), urls)
motif = count(u -> occursin("nickelramqc94", lowercase(u)), urls)
sha = bytes2hex(open(sha256, path))
checks = Dict("N1 total=1875" => length(urls) == 1875,
              "N2 https/http" => https == 1752 && http == 123,
              "N3 motif=343" => motif == 343,
              "N4 uniques" => length(Set(urls)) == 1875,
              "N9 sha256" => sha == "d76a98b6601243bbac6fc13456c73cce100f1c8a387fa42d58c88cc5a4a00007")
for (k, v) in sort(collect(checks)); println(k, ": ", v ? "OK" : "FAIL"); end
ok = all(values(checks)); println("VERDICT: ", ok ? "PASS" : "FAIL"); exit(ok ? 0 : 1)
```

### BioMojo

*Écrit complet, NON exécuté (mojo absent). Fichier : `polyscript/polyscript1875_biomojo.mojo`*

```mojo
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
```

## 8. Limites, dites devant jury

- Cohérence interne seulement : aucun lien vérifié en ligne dans ce PolyScript (la visite des liens est un travail séparé).
- Le sceau SHA-256 fige ce fichier précis; toute mise à jour légitime exige un re-scellement explicite des comptes attendus.
- BioC+ et BioAssembly valident les nœuds cœur avec un parsing simplifié documenté; BioPython valide les 9 nœuds au complet.
- 4 URL contiennent des virgules (CSV quoté) et 5 paires ne diffèrent que par la casse : comptées, pas cachées.
