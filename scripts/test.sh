#!/usr/bin/env bash
# Exercise the public recipes without requiring TeX or Typst to be installed.
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p .tmp
tmp="$(mktemp -d "$PWD/.tmp/scaffold-test.XXXXXX")"

check() {
  local kind="$1" lang="$2" preset="${3:-}"
  local id="$kind-$lang${preset:+-$preset}"
  local tex="$tmp/latex/$id" typ="$tmp/typst/$id"
  if [[ "$lang" == bi ]]; then
    # The default paper recipe must preserve the path and use a pdfLaTeX-safe title.
    tex="$tex/"'双语 $USER'
    typ="$typ/"'双语 $USER'
    just paper "$tex"
    just typst paper "$typ"
    grep -Fq '\PaperTitle}{Project Title}' "$tex/main.tex"
    grep -Fq '双语 \$USER' "$tex/main_zh.tex"
    grep -Fq '双语 $USER' "$typ/main_zh.typ"
  elif [[ -n "$preset" ]]; then
    just "$kind" "$tex" "$lang" "$preset"
    just typst "$kind" "$typ" "$lang" "$preset"
  else
    just "$kind" "$tex" "$lang"
    just typst "$kind" "$typ" "$lang"
  fi
  test -f "$tex/build.sh"
  test -f "$typ/build.sh"
  test -f "$tex/justfile"
  test -f "$typ/justfile"
  if [[ "$kind" == book ]]; then tex="$tex/manuscript"; fi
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
  case "$kind:$preset" in
    slide:)
      for project in "$tex" "$typ"; do
        (cd "$project" && just formats) | grep 'slide handout notes' >/dev/null
      done
      test -f "$tex/rosepine/theme-handout.tex"
      test -f "$typ/rosepine/slides.typ" ;;
    paper:|book:thesis) test -f "$typ/refs.bib"; test -f "$tex/refs.bib" ;;
    book:textbook) grep -q 'formulabox' "$tex/chapters/01-intro.tex" ;;
    article:notes) test -f "$tex/lectures/01-intro.tex" ;;
    article:report) grep -q 'reportheader' "$tex/main.tex" ;;
    article:essay) grep -q 'essayheader' "$tex/main.tex" ;;
    cv:academic) grep -q 'lin@example.org' "$typ/main.typ" ;;
    exercises:) (cd "$tex" && just formats) | grep 'exam key' >/dev/null ;;
  esac
}

for lang in zh en; do
  for kind in book article paper slide exercises poster cheatsheet cv; do
    check "$kind" "$lang"
  done
  for preset in textbook thesis; do check book "$lang" "$preset"; done
  for preset in notes report essay; do check article "$lang" "$preset"; done
  check cv "$lang" academic
done
if just book "$tmp/invalid" en report || [[ -e "$tmp/invalid" ]]; then
  echo "Invalid article preset accepted for book" >&2
  exit 1
fi
check paper bi
if grep -REn --include='*.tex' --include='*.typ' --include='*.bib' --include='*.md' \
     --include='justfile' '\+\+[A-Z0-9-]+\+\+' "$tmp"; then
  echo "unreplaced placeholders" >&2
  exit 1
fi
# Retain failed cases for inspection. Discard only this run's scratch projects.
rm -rf "$tmp"
echo "ok: 58 starter projects"
