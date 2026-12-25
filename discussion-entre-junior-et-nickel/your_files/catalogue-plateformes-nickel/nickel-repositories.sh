#!/usr/bin/env bash
# Catalogue des plateformes de Nickel — lecture seule.
# Lit les exports persistants situés dans le même dossier que ce script.
set -euo pipefail
script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
usage() {
  cat <<'EOF'
Usage :
  ./nickel-repositories.sh --catalog tsv|csv|json
  ./nickel-repositories.sh --catalog-category "Hugging Face"
  ./nickel-repositories.sh --catalog-category Medium|YouTube|Suno|GitHub
  ./nickel-repositories.sh --help

Catégories : GitHub, Hugging Face, Medium, YouTube, Suno,
Google Drive/Docs/Colab, Réseaux sociaux, Ressources secondaires.
EOF
}
case "${1:-}" in
  --catalog)
    case "${2:-}" in
      tsv) cat "$script_dir/nickel-links.tsv" ;;
      csv) cat "$script_dir/nickel-links.csv" ;;
      json) cat "$script_dir/nickel-links.json" ;;
      *) usage >&2; exit 2 ;;
    esac
    ;;
  --catalog-category)
    if [[ $# -ne 2 ]]; then usage >&2; exit 2; fi
    awk -F '\t' -v cat="$2" 'NR==1 || $1==cat' "$script_dir/nickel-links.tsv"
    ;;
  --help|-h|"") usage ;;
  *) usage >&2; exit 2 ;;
esac
