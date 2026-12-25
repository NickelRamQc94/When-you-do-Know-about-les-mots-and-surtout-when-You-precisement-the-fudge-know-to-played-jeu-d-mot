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
