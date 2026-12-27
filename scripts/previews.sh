#!/usr/bin/env bash
# Render documentation from standalone projects built with the normal scaffolder.
set -euo pipefail
cd "$(dirname "$0")/.."
engine=${1:-latex}
case "$engine" in
  latex|typst) kinds=(book thesis paper slide notes handout exercises poster) ;;
  *) echo "Usage: just previews [latex|typst]" >&2; exit 1 ;;
esac

out="$PWD/docs/previews"
mkdir -p .tmp "$out"
tmp=$(mktemp -d "$PWD/.tmp/previews.XXXXXX")

render_latex() {
  local name="$1" pdf=main.pdf dpi=130
  if [[ "$kind" == slide || "$kind" == handout ]]; then
    sed -e 's/{Subtitle}/{Arithmetic series}/; s/{副标题}/{等差数列求和}/' \
        -e 's/{Author}/{Ada Lovelace}/; s/{作者}/{林澄}/' main.tex > sample.tex
    mv sample.tex main.tex
  fi
  just build
  case "$kind" in
    book|thesis) pdf=build/main.pdf ;;
    paper) pdf="build/$title-$lang.pdf" ;;
    poster) dpi=36 ;;
    slide)
      pdftoppm -png -r 120 -f 1 -l 2 "$pdf" "$out/$name"
      sed 's/^% \\def\\RosePineNight/\\def\\RosePineNight/' main.tex > night.tex
      mv night.tex main.tex
      just build
      name="$name-night"
      dpi=120
      ;;
  esac
  pdftoppm -singlefile -png -r "$dpi" "$pdf" "$out/$name"
}

render_typst() {
  local page=1 ppi=120
  case "$kind" in
    poster) ppi=36 ;;
    slide) page=4 ;; # Show the equation and callouts.
  esac
  typst compile --pages "$page" --ppi "$ppi" main.typ "$out/typst-$kind-$lang.png"
  if [[ "$kind" == slide ]]; then
    sed 's/night: false/night: true/' main.typ > night.typ
    typst compile --pages "$page" --ppi "$ppi" night.typ "$out/typst-slide-$lang-night.png"
  fi
}

for lang in en zh; do
  if [[ "$lang" == zh ]]; then title="玫瑰松"; else title="Rose Pine"; fi
  for kind in "${kinds[@]}"; do
    dir="$tmp/$kind-$lang/$title"
    bash scripts/scaffold.sh "$kind" "$dir" "$lang" "$engine"
    (
      cd "$dir"
      if [[ "$engine" == typst ]]; then
        render_typst
      else
        render_latex "$kind-$lang"
      fi
    )
  done
done

rm -rf "$tmp"
echo "Previews saved in $out"
