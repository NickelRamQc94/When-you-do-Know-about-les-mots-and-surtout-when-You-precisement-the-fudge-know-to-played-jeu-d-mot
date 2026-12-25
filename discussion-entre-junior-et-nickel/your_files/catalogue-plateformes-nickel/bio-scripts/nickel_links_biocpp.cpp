// Correspondance nœuds froids (audit ../nickel-link-audit/cold_logic_nodes.py) :
//   N1-Sequence=Bio.Seq/SeqRecord  N2-Alphabet=https+alphabet IRI
//   N3-Motif=handles  N4-Alignement=doublons  N5-Phylogenie=categories
//   N6-Transcription=TSV/CSV/JSON  N7-Traduction=types/provenance
//   N8-DensiteGC=densite caracteres  N9-IntegriteMutation=SHA-256 scelle
//   MemoireChromeActiveDynamique=registre faits verifies / notes (concept Nickel).
// Ce script implemente le sous-ensemble falsifiable N1,N2,N4,N5,N7 ;
// l'audit complet des 9 noeuds est cold_logic_nodes.py.
// BioC++ — validation falsifiable du catalogue des plateformes de Nickel.
// Compilation : g++ -std=c++17 -O2 -o nickel_links_biocpp nickel_links_biocpp.cpp
// Usage       : ./nickel_links_biocpp [chemin/nickel-links.tsv]
// Défaut      : ../nickel-links.tsv relatif au répertoire courant du binaire
//               (lancer depuis bio-scripts/). Verdict PASS/FAIL, exit 0/1.
#include <algorithm>
#include <cctype>
#include <fstream>
#include <iostream>
#include <map>
#include <set>
#include <string>
#include <vector>

static std::vector<std::string> split(const std::string& s, char sep) {
    std::vector<std::string> out;
    std::string cur;
    for (char c : s) {
        if (c == sep) { out.push_back(cur); cur.clear(); }
        else cur += c;
    }
    out.push_back(cur);
    return out;
}

static std::string lower(std::string s) {
    std::transform(s.begin(), s.end(), s.begin(),
                   [](unsigned char c) { return std::tolower(c); });
    return s;
}

static std::string normalize(const std::string& url) {
    std::string u = url;
    while (!u.empty() && (u.back() == '/' || u.back() == '\r')) u.pop_back();
    auto pos = u.find("://");
    if (pos == std::string::npos) return lower(u);
    std::string scheme = lower(u.substr(0, pos));
    std::string rest = u.substr(pos + 3);
    auto slash = rest.find('/');
    std::string host = lower(rest.substr(0, slash));
    std::string tail = (slash == std::string::npos) ? "" : rest.substr(slash);
    return scheme + "://" + host + tail;
}

int main(int argc, char** argv) {
    const std::string path = (argc > 1) ? argv[1] : "../nickel-links.tsv";
    const std::map<std::string, int> expectedCats = {
        {"GitHub", 55}, {"Hugging Face", 18}, {"Medium", 25},
        {"YouTube", 18}, {"Suno", 6}, {"Google Drive/Docs/Colab", 67},
        {"R\xc3\xa9seaux sociaux", 15}, {"Ressources secondaires", 25}};
    const int expectedTotal = 229, expectedProfil = 23,
              expectedRessource = 206, expectedZeroProv = 11;

    std::ifstream in(path);
    if (!in) {
        std::cout << "FAIL: catalogue illisible: " << path << "\nVERDICT: FAIL\n";
        return 1;
    }
    std::string line;
    std::getline(in, line);  // en-tête
    std::map<std::string, int> cats;
    std::set<std::string> seen;
    int total = 0, profil = 0, ressource = 0, zeroProv = 0, failures = 0;
    auto fail = [&](const std::string& msg) {
        std::cout << "  FAIL: " << msg << "\n"; ++failures;
    };
    while (std::getline(in, line)) {
        if (!line.empty() && line.back() == '\r') line.pop_back();
        if (line.empty()) continue;
        ++total;
        auto f = split(line, '\t');
        if (f.size() < 6) { fail("ligne " + std::to_string(total + 1) +
                                 ": moins de 6 champs"); continue; }
        cats[f[0]]++;
        if (f[3] == "profil") ++profil;
        else if (f[3] == "ressource") ++ressource;
        else fail("type inconnu: " + f[3]);
        std::string norm = normalize(f[2]);
        if (!seen.insert(norm).second) fail("URL en double: " + norm);
        if (lower(f[2]).rfind("https://", 0) != 0 ||
            f[2].find(' ') != std::string::npos)
            fail("URL invalide: " + f[2]);
        bool digits = !f[4].empty() &&
            std::all_of(f[4].begin(), f[4].end(),
                        [](unsigned char c) { return std::isdigit(c); });
        if (!digits) fail("occurrences non entier: " + f[4]);
        else if (std::stoi(f[4]) == 0 && f[5].empty()) ++zeroProv;
        if (f[0].empty() || f[1].empty()) fail("catégorie ou nom vide");
    }
    if (total != expectedTotal)
        fail("total " + std::to_string(total) + " != 229");
    for (const auto& [cat, exp] : expectedCats)
        if (cats[cat] != exp)
            fail(cat + " " + std::to_string(cats[cat]) + " != " +
                 std::to_string(exp));
    if ((int)cats.size() != (int)expectedCats.size())
        fail("catégories inattendues");
    if (profil != expectedProfil || ressource != expectedRessource)
        fail("types profil/ressource incorrects");
    if (zeroProv != expectedZeroProv)
        fail("sans provenance " + std::to_string(zeroProv) + " != 11");

    std::cout << "BioC++: " << path << "\n  total=" << total
              << " (attendu 229)\n";
    for (const auto& [cat, exp] : expectedCats)
        std::cout << "  " << cat << ": " << cats[cat]
                  << " (attendu " << exp << ")\n";
    std::cout << "  profil=" << profil << " ressource=" << ressource
              << "\n  sans provenance=" << zeroProv << " (attendu 11)\n";
    std::cout << (failures ? "VERDICT: FAIL\n" : "VERDICT: PASS\n");
    return failures ? 1 : 0;
}
