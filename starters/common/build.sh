#!/usr/bin/env bash
# Standalone build driver. The generated justfile supplies the project settings.
set -euo pipefail
kind=$1 engine=$2 lang=$3 variant=$4 mode=${5:-auto}
root=$PWD
out=build
if [[ "$engine" == latex && "$kind" != book && "$kind" != paper ]]; then
  out=.
fi

case "$kind" in
  slide)     formats=(slide handout notes) ;;
  exercises) formats=(student solutions teacher exam key) ;;
  poster)    formats=(landscape portrait) ;;
  cheatsheet) formats=(3 2 4) ;;
  paper) formats=(single double) ;;
  *) formats=("$kind") ;;
esac

usage() {
  echo "just build [${formats[*]} all] [day night]"
  if [[ "$lang" == bi ]]; then echo "just build en  /  just build zh"; fi
  echo "just build night    # default format in night mode"
}
if [[ "$variant" == --list ]]; then usage; exit 0; fi
if [[ "$variant" == day || "$variant" == night ]]; then
  [[ "$mode" == auto ]] || { usage >&2; exit 1; }
  mode=$variant
  variant=default
fi
case "$mode" in
  auto) color="" ;;
  day) color='\def\RosePineDay{}' ;;
  night) color='\def\RosePineNight{}' ;;
  *) usage >&2; exit 1 ;;
esac

compile() {
  local fmt=$1 language=$2 input=main target=main flags=""
  case "$kind:$fmt" in
    slide:handout) target=handout; flags='\def\RosePineHandout{}' ;;
    slide:notes) target=notes; flags='\def\RosePineHandout{}\def\RosePineNotes{}' ;;
    exercises:solutions) target=solutions; flags='\def\RosePineSolutions{}' ;;
    exercises:exam) target=exam; flags='\def\RosePineExam{}' ;;
    exercises:key) target=key; flags='\def\RosePineExam{}\def\RosePineSolutions{}' ;;
    exercises:teacher) target=teacher; flags='\def\RosePineSolutions{}\def\RosePineTeacher{}' ;;
    poster:portrait) target=portrait; flags='\def\RosePinePortrait{}' ;;
    poster:landscape) if [[ "$variant" != default ]]; then flags='\def\RosePineLandscape{}'; fi ;;
    cheatsheet:*) flags="\\def\\RosePineColumns{$fmt}"
      if [[ "$fmt" != 3 ]]; then target="columns-$fmt"; fi ;;
    paper:*)
      if [[ "$engine" == latex ]]; then
        target="${root##*/}-$language"
        if [[ "$language" == zh ]]; then input=main_zh; fi
      elif [[ "$lang" == bi && "$language" == zh ]]; then
        input=main_zh; target=main_zh
      fi
      if [[ "$fmt" == double ]]; then
        target="$target-double"
        flags='\def\RosePineDouble{}'
      fi ;;
  esac
  if [[ "$mode" == night ]]; then target="$target-night"; fi
  local dest="$root/$out/$target.pdf"
  mkdir -p "$out"
  if [[ "$engine" == typst ]]; then
    local args=(--input "mode=$mode")
    if [[ "$variant" != default ]]; then args+=(--input "format=$fmt"); fi
    typst compile "${args[@]}" "$input.typ" "$dest"
  else
    # Different jobs must never share aux files, especially slides and answer keys.
    local compiler=-pdf cache=".tmp/rosepine/$language-$fmt-$mode"
    if [[ "$language" == zh ]]; then compiler=-xelatex; fi
    (
      if [[ "$kind" == book ]]; then cd manuscript; fi
      mkdir -p "$cache"
      export BIBINPUTS="../../../:${BIBINPUTS:-}"
      latexmk "$compiler" -interaction=nonstopmode -halt-on-error \
        -outdir="$cache" -usepretex="$color$flags" "$input.tex"
      cp "$cache/$input.pdf" "$dest"
    )
  fi
  echo "$out/$target.pdf"
}

build_one() {
  if [[ "$lang" == bi ]]; then
    compile "$1" en
    compile "$1" zh
  else
    compile "$1" "$lang"
  fi
}

if [[ "$kind" == paper && ( "$variant" == en || "$variant" == zh ) ]]; then
  [[ "$lang" == bi || "$lang" == "$variant" ]] || { usage >&2; exit 1; }
  compile single "$variant"
elif [[ "$variant" == all ]]; then
  for fmt in "${formats[@]}"; do build_one "$fmt"; done
elif [[ "$variant" == default ]]; then
  build_one "${formats[0]}"
else
  for fmt in "${formats[@]}"; do
    if [[ "$fmt" == "$variant" ]]; then build_one "$fmt"; exit 0; fi
  done
  usage >&2
  exit 1
fi
