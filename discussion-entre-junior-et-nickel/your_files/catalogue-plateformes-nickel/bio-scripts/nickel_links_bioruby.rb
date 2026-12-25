#!/usr/bin/env ruby
# frozen_string_literal: true
# Correspondance nœuds froids (audit ../nickel-link-audit/cold_logic_nodes.py) :
#   N1-Sequence=Bio.Seq/SeqRecord  N2-Alphabet=https+alphabet IRI
#   N3-Motif=handles  N4-Alignement=doublons  N5-Phylogenie=categories
#   N6-Transcription=TSV/CSV/JSON  N7-Traduction=types/provenance
#   N8-DensiteGC=densite caracteres  N9-IntegriteMutation=SHA-256 scelle
#   MemoireChromeActiveDynamique=registre faits verifies / notes (concept Nickel).
# Ce script implemente le sous-ensemble falsifiable N1,N2,N4,N5,N7 ;
# l'audit complet des 9 noeuds est cold_logic_nodes.py.

# BioRuby — validation falsifiable du catalogue des plateformes de Nickel.
# Usage  : ruby nickel_links_bioruby.rb [chemin/nickel-links.tsv]
# Défaut : ../nickel-links.tsv relatif au script.
# Mêmes assertions que le kit. Verdict PASS/FAIL, exit 0/1.
# NOTE : écrit et relu, NON exécuté dans l'environnement de production
# (ruby absent). À lancer pour reproduire.

require "csv"
require "uri"

EXPECTED_TOTAL = 229
EXPECTED_CATEGORIES = {
  "GitHub" => 55, "Hugging Face" => 18, "Medium" => 25, "YouTube" => 18,
  "Suno" => 6, "Google Drive/Docs/Colab" => 67, "Réseaux sociaux" => 15,
  "Ressources secondaires" => 25
}.freeze
EXPECTED_TYPES = { "profil" => 23, "ressource" => 206 }.freeze
EXPECTED_ZERO_PROVENANCE = 11

def normalize(url)
  uri = URI.parse(url.strip)
  "#{uri.scheme.downcase}://#{uri.host.downcase}" \
    "#{uri.path.sub(%r{/\z}, '')}#{uri.query ? "?#{uri.query}" : ''}"
rescue URI::InvalidURIError
  url.strip.downcase
end

path = ARGV[0] || File.expand_path("../nickel-links.tsv", __dir__)
begin
  rows = CSV.read(path, headers: true, col_sep: "\t", encoding: "UTF-8")
rescue SystemCallError => e
  puts "FAIL: catalogue illisible: #{path} (#{e.message})"
  puts "VERDICT: FAIL"
  exit 1
end

failures = []
cats = Hash.new(0)
types = Hash.new(0)
seen = Hash.new(0)
zero_provenance = 0

rows.each_with_index do |r, i|
  line = i + 2
  cats[r["categorie"]] += 1
  types[r["type"]] += 1
  seen[normalize(r["url"].to_s)] += 1
  uri = begin
    URI.parse(r["url"].to_s.strip)
  rescue URI::InvalidURIError
    nil
  end
  if uri.nil? || uri.scheme&.downcase != "https" || !uri.host&.include?(".") ||
     r["url"].to_s.include?(" ")
    failures << "ligne #{line}: URL invalide #{r['url'].inspect}"
  end
  failures << "ligne #{line}: type inconnu #{r['type'].inspect}" unless EXPECTED_TYPES.key?(r["type"])
  if r["categorie"].to_s.strip.empty? || r["nom"].to_s.strip.empty?
    failures << "ligne #{line}: catégorie ou nom vide"
  end
  if r["occurrences"].to_s !~ /\A\d+\z/
    failures << "ligne #{line}: occurrences non entier #{r['occurrences'].inspect}"
  elsif r["occurrences"].to_i.zero? && r["sources"].to_s.strip.empty?
    zero_provenance += 1
  end
end

failures << "total #{rows.size} != #{EXPECTED_TOTAL}" if rows.size != EXPECTED_TOTAL
failures << "catégories #{cats} != #{EXPECTED_CATEGORIES}" if cats != EXPECTED_CATEGORIES
failures << "types #{types} != #{EXPECTED_TYPES}" if types != EXPECTED_TYPES
dupes = seen.select { |_, n| n > 1 }.keys
failures << "URL normalisées en double: #{dupes}" unless dupes.empty?
if zero_provenance != EXPECTED_ZERO_PROVENANCE
  failures << "entrées sans provenance #{zero_provenance} != #{EXPECTED_ZERO_PROVENANCE}"
end

puts "BioRuby: #{path}"
puts "  total=#{rows.size} (attendu #{EXPECTED_TOTAL})"
EXPECTED_CATEGORIES.keys.sort.each do |cat|
  puts "  #{cat}: #{cats[cat]} (attendu #{EXPECTED_CATEGORIES[cat]})"
end
puts "  profil=#{types['profil']} ressource=#{types['ressource']}"
puts "  sans provenance=#{zero_provenance} (attendu #{EXPECTED_ZERO_PROVENANCE})"
failures.each { |f| puts "  FAIL: #{f}" }
puts failures.empty? ? "VERDICT: PASS" : "VERDICT: FAIL"
exit(failures.empty? ? 0 : 1)
