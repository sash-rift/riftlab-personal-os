#!/usr/bin/env bash
# Builds Decisions/<slug>/report.html from the report template.
# Usage: bash build-report.sh <decision-folder>
# Reads:  report-data.json (required), _brief.md, _prompts/<seat>.md, _positions/<seat>.md
# The memos, prompts and brief are copied in word for word; nothing is retyped.
set -euo pipefail

dir="${1:?Usage: build-report.sh <decision-folder>}"
here="$(cd "$(dirname "$0")" && pwd)"
tpl="$here/report-template.html"
out="$dir/report.html"

[ -f "$dir/report-data.json" ] || { echo "Missing $dir/report-data.json" >&2; exit 1; }
grep -q '<!--RECORD-->' "$tpl" || { echo "Template marker missing" >&2; exit 1; }

# Keep embedded text from closing its <script> block early.
safe() { sed 's#</script#<\\/script#g' "$1"; }
emit() { # emit <id> <type> <file>
  [ -f "$3" ] || return 0
  printf '<script type="%s" id="%s">\n' "$2" "$1"
  safe "$3"
  printf '\n</script>\n'
}

{
  sed '/<!--RECORD-->/,$d' "$tpl"
  emit report-data application/json "$dir/report-data.json"
  emit md-brief text/markdown "$dir/_brief.md"
  for f in "$dir"/_prompts/*.md; do
    [ -e "$f" ] && emit "prompt-$(basename "$f" .md)" text/plain "$f"
  done
  for f in "$dir"/_positions/*.md; do
    [ -e "$f" ] && emit "md-$(basename "$f" .md)" text/markdown "$f"
  done
  sed '1,/<!--RECORD-->/d' "$tpl"
} > "$out"

echo "$out"
