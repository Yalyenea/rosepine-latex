#!/usr/bin/env bash
# Render the eight starters, their presets and selected print layouts.
set -euo pipefail
cd "$(dirname "$0")/.."
engine=${1:-latex}
case "$engine" in
  latex|typst) ;;
  *) echo "Usage: just previews [latex|typst]" >&2; exit 1 ;;
esac

out="$PWD/docs/previews"
mkdir -p .tmp "$out"
tmp=$(mktemp -d "$PWD/.tmp/previews.XXXXXX")
trap 'rm -rf "$tmp"' EXIT

render_latex() {
  local pdf=main.pdf dpi=130 page=1
  case "$kind" in
    book)
      pdf=build/main.pdf
      if [[ "$preset" == textbook ]]; then page=4; fi ;;
    paper)
      pdf="build/$title-$lang.pdf"
      just build double
      pdftoppm -singlefile -png -r 130 "build/$title-$lang-double.pdf" "$out/paper-double-$lang" ;;
    exercises)
      just build exam
      pdftoppm -singlefile -png -r 130 exam.pdf "$out/exam-$lang" ;;
    poster) dpi=36 ;;
    slide)
      sed -e 's/{Subtitle}/{Arithmetic series}/; s/{副标题}/{等差数列求和}/' \
          -e 's/{Author}/{Ada Lovelace}/; s/{作者}/{林澄}/' main.tex > sample.tex
      mv sample.tex main.tex
      just build all
      pdftoppm -png -r 120 -f 1 -l 2 main.pdf "$out/slide-$lang"
      pdftoppm -singlefile -png -r 120 handout.pdf "$out/handout-$lang"
      pdftoppm -singlefile -png -r 120 notes.pdf "$out/slide-notes-$lang"
      just build slide night
      pdftoppm -singlefile -png -r 120 main-night.pdf "$out/slide-$lang-night"
      return ;;
  esac
  just build
  pdftoppm -singlefile -png -f "$page" -l "$page" -r "$dpi" "$pdf" "$out/$name-$lang"
}

render_typst() {
  local page=1 ppi=120
  case "$name" in
    textbook) page=4 ;;
    poster) ppi=36 ;;
    paper) typst compile --input format=double --pages 1 --ppi 120 main.typ "$out/typst-paper-double-$lang.png" ;;
    exercises) typst compile --input format=exam --pages 1 --ppi 120 main.typ "$out/typst-exam-$lang.png" ;;
    slide)
      page=4
      typst compile --input mode=night --pages 4 --ppi 120 main.typ "$out/typst-slide-$lang-night.png"
      typst compile --input format=handout --pages 1 --ppi 120 main.typ "$out/typst-handout-$lang.png"
      typst compile --input format=notes --pages 1 --ppi 120 main.typ "$out/typst-slide-notes-$lang.png" ;;
  esac
  typst compile --pages "$page" --ppi "$ppi" main.typ "$out/typst-$name-$lang.png"
}

preview() {
  local kind=$1 preset=$2 name=${2:-$1} title=$3
  if [[ "$lang" == en ]]; then title=$4; fi
  local dir="$tmp/$name-$lang/$title"
  bash scripts/scaffold.sh "$kind" "$dir" "$lang" "$engine" "$preset"
  (cd "$dir" && "render_$engine")
}

for lang in zh en; do
  preview book "" 数列与求和 "Sequences and Sums"
  preview book textbook 计数原理 "Counting Principles"
  preview book thesis 离散结构中的求和方法 "Summation in Discrete Structures"
  preview paper "" 有限求和 "Finite Sums"
  preview article "" 社区换书会指南 "A Neighborhood Book Swap"
  preview article notes 等差数列 "Arithmetic Progressions"
  preview article report 文档编译性能评估 "Document Build Performance"
  preview article essay 多走七分钟 "Seven Extra Minutes"
  preview slide "" 玫瑰松 "Rose Pine"
  preview exercises "" 概率基础 "Probability"
  preview cheatsheet "" 离散数学速查 "Discrete Mathematics"
  preview poster "" 等差数列求和的几何解释 "The Geometry of Arithmetic Series"
  preview cv "" 林澄 "Alex Chen"
  preview cv academic 林予安 "Jamie Lin"
done

echo "Previews saved in $out"
