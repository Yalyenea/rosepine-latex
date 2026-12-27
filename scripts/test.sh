#!/usr/bin/env bash
# Exercise the public recipes without requiring TeX or Typst to be installed.
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p .tmp
tmp="$(mktemp -d "$PWD/.tmp/scaffold-test.XXXXXX")"

check() {
  local kind="$1" lang="$2"
  local tex="$tmp/latex/$kind-$lang" typ="$tmp/typst/$kind-$lang"
  if [[ "$lang" == bi ]]; then
    # The default paper recipe must preserve the path and use a pdfLaTeX-safe title.
    tex="$tex/"'双语 $USER'
    typ="$typ/"'双语 $USER'
    just paper "$tex"
    just typst paper "$typ"
    grep -Fq '\PaperTitle}{Project Title}' "$tex/main.tex"
    grep -Fq '双语 \$USER' "$tex/main_zh.tex"
    grep -Fq '双语 $USER' "$typ/main_zh.typ"
  else
    just "$kind" "$tex" "$lang"
    just typst "$kind" "$typ" "$lang"
  fi
  test -f "$tex/justfile"
  test -f "$typ/justfile"
  if [[ "$kind" == book || "$kind" == thesis ]]; then tex="$tex/manuscript"; fi
  test -f "$tex/rosepine/palette.tex"
  test -f "$typ/rosepine/base.typ"
  test -f "$typ/main.typ"
  if [[ "$kind" == paper && "$lang" == zh ]]; then
    test ! -f "$tex/main.tex"
    test -f "$tex/main_zh.tex"
  else
    test -f "$tex/main.tex"
  fi
  if [[ "$lang" == bi ]]; then
    test -f "$tex/main_zh.tex"
    test -f "$typ/main_zh.typ"
  else
    test ! -f "$typ/main_zh.typ"
    if [[ "$lang" == en ]]; then test ! -f "$tex/main_zh.tex"; fi
  fi
  case "$kind" in
    slide) grep -q 'handout: false' "$typ/main.typ" ;;
    handout) grep -q 'handout: true' "$typ/main.typ" ;;
    paper|thesis) test -f "$typ/refs.bib" ;;
  esac
}

for kind in book thesis paper slide notes handout exercises poster; do
  check "$kind" zh
  check "$kind" en
done
check paper bi
if grep -REn --include='*.tex' --include='*.typ' --include='*.bib' --include='*.md' \
     --include='justfile' '\+\+[A-Z0-9-]+\+\+' "$tmp"; then
  echo "unreplaced placeholders" >&2
  exit 1
fi
# Retain failed cases for inspection. Discard only this run's scratch projects.
rm -rf "$tmp"
echo "ok: 34 starter projects"
