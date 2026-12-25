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
