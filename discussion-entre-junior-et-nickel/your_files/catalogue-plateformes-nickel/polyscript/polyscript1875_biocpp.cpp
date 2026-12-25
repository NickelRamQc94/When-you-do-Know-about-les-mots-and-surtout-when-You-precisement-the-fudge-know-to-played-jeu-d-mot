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
