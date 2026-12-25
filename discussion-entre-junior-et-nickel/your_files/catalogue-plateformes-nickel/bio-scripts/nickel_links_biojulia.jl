#!/usr/bin/env julia
# Correspondance nœuds froids (audit ../nickel-link-audit/cold_logic_nodes.py) :
#   N1-Sequence=Bio.Seq/SeqRecord  N2-Alphabet=https+alphabet IRI
#   N3-Motif=handles  N4-Alignement=doublons  N5-Phylogenie=categories
#   N6-Transcription=TSV/CSV/JSON  N7-Traduction=types/provenance
#   N8-DensiteGC=densite caracteres  N9-IntegriteMutation=SHA-256 scelle
#   MemoireChromeActiveDynamique=registre faits verifies / notes (concept Nickel).
# Ce script implemente le sous-ensemble falsifiable N1,N2,N4,N5,N7 ;
# l'audit complet des 9 noeuds est cold_logic_nodes.py.
# BioJulie (Julia) — validation falsifiable du catalogue de Nickel.
# Usage  : julia nickel_links_biojulia.jl [chemin/nickel-links.tsv]
# Défaut : ../nickel-links.tsv relatif au script.
# Mêmes assertions que le kit. Verdict PASS/FAIL, exit 0/1.
# Bibliothèque standard seulement (pas de CSV.jl : parsing TSV manuel).
# NOTE : écrit et relu, NON exécuté dans l'environnement de production
# (julia absent). À lancer pour reproduire.

const EXPECTED_TOTAL = 229
const EXPECTED_CATEGORIES = Dict(
    "GitHub" => 55, "Hugging Face" => 18, "Medium" => 25,
    "YouTube" => 18, "Suno" => 6, "Google Drive/Docs/Colab" => 67,
    "Réseaux sociaux" => 15, "Ressources secondaires" => 25)
const EXPECTED_TYPES = Dict("profil" => 23, "ressource" => 206)
const EXPECTED_ZERO_PROVENANCE = 11

function normalize(url::AbstractString)
    u = strip(url)
    m = match(r"^([A-Za-z]+)://([^/]+)(.*)$", u)
    m === nothing && return lowercase(u)
    scheme, host, tail = m.captures
    return lowercase(scheme) * "://" * lowercase(host) * rstrip(tail, '/')
end

function main()
    path = length(ARGS) >= 1 ? ARGS[1] :
           joinpath(@__DIR__, "..", "nickel-links.tsv")
    lines = try
        readlines(path)
    catch err
        println("FAIL: catalogue illisible: $path ($err)")
        println("VERDICT: FAIL")
        return 1
    end
    failures = String[]
    cats = Dict{String,Int}()
    types = Dict{String,Int}()
    seen = Dict{String,Int}()
    zero_provenance = 0
    total = 0
    for (i, line) in enumerate(lines)
        i == 1 && continue                 # en-tête
        isempty(strip(line)) && continue
        total += 1
        f = split(line, '\t')
        if length(f) < 6
            push!(failures, "ligne $i: moins de 6 champs")
            continue
        end
        categorie, nom, url, type, occ, sources = f[1], f[2], f[3], f[4], f[5], f[6]
        cats[categorie] = get(cats, categorie, 0) + 1
        types[type] = get(types, type, 0) + 1
        norm = normalize(url)
        seen[norm] = get(seen, norm, 0) + 1
        if !startswith(lowercase(url), "https://") || occursin(' ', url)
            push!(failures, "ligne $i: URL invalide $url")
        end
        haskey(EXPECTED_TYPES, type) ||
            push!(failures, "ligne $i: type inconnu $type")
        (isempty(strip(categorie)) || isempty(strip(nom))) &&
            push!(failures, "ligne $i: catégorie ou nom vide")
        occ_val = tryparse(Int, occ)
        if occ_val === nothing || occ_val < 0
            push!(failures, "ligne $i: occurrences non entier $occ")
        elseif occ_val == 0 && isempty(strip(sources))
            zero_provenance += 1
        end
    end
    total != EXPECTED_TOTAL &&
        push!(failures, "total $total != $EXPECTED_TOTAL")
    cats != EXPECTED_CATEGORIES &&
        push!(failures, "catégories $cats != $EXPECTED_CATEGORIES")
    types != EXPECTED_TYPES &&
        push!(failures, "types $types != $EXPECTED_TYPES")
    dupes = [u for (u, n) in seen if n > 1]
    isempty(dupes) ||
        push!(failures, "URL normalisées en double: $dupes")
    zero_provenance != EXPECTED_ZERO_PROVENANCE && push!(failures,
        "entrées sans provenance $zero_provenance != $EXPECTED_ZERO_PROVENANCE")

    println("BioJulie: $path")
    println("  total=$total (attendu $EXPECTED_TOTAL)")
    for cat in sort(collect(keys(EXPECTED_CATEGORIES)))
        println("  $cat: $(get(cats, cat, 0)) (attendu $(EXPECTED_CATEGORIES[cat]))")
    end
    println("  profil=$(get(types, "profil", 0)) ressource=$(get(types, "ressource", 0))")
    println("  sans provenance=$zero_provenance (attendu $EXPECTED_ZERO_PROVENANCE)")
    for f in failures
        println("  FAIL: $f")
    end
    println(isempty(failures) ? "VERDICT: PASS" : "VERDICT: FAIL")
    return isempty(failures) ? 0 : 1
end

exit(main())
