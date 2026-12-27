#!/usr/bin/env bash
# Copy a starter into DEST and replace ++PLACEHOLDERS++.
set -euo pipefail

FACTORY="$(cd "$(dirname "$0")/.." && pwd)"
KIND="${1:-}"
DEST_ARG="${2:-}"
VARIANT="${3:-}"
ENGINE="${4:-latex}"
PRESET="${5:-}"

usage() {
  cat <<'EOF'
Usage: scaffold.sh KIND DEST [zh|en|bi] [latex|typst] [PRESET]
  book       textbook, thesis
  article    notes, report, essay
  cv         job (default), academic
  paper      bi (default), en or zh
  slide, exercises, cheatsheet, poster
Languages default to zh except for paper.
DEST is the new project directory (absolute, or relative to $PWD).
EOF
  exit 1
}

[[ -n "$KIND" && -n "$DEST_ARG" ]] || usage

if [[ "$DEST_ARG" == /* ]]; then
  DEST="$DEST_ARG"
else
  DEST="$PWD/$DEST_ARG"
fi
DEST="${DEST%/}"
BASE="$(basename "$DEST")"

YEAR="$(date +%Y)"
MONTH="$(date +%m)"
DAY="$(date +%d)"

replace_in_tree() {
  local dest="$1"
  python3 - "$dest" "$ENGINE" "$VARIANT" <<'PY'
import json
import shlex
import sys
import unicodedata
from pathlib import Path

dest = Path(sys.argv[1])
env_path = dest / ".scaffold-env"
vals = {}
for line in env_path.read_text(encoding="utf-8").splitlines():
    if not line or "=" not in line:
        continue
    k, v = line.split("=", 1)
    vals[k] = v

# The English pdfLaTeX starter cannot typeset a CJK directory name.
if sys.argv[2] == "latex" and sys.argv[3] in ("en", "bi"):
    if any(unicodedata.east_asian_width(c) in ("W", "F") for c in dest.name):
        vals["++PROJECT-TITLE++"] = "Project Title"
        print("Set the English title in main.tex. The directory name contains wide characters.", file=sys.stderr)

suffixes = {".tex", ".typ", ".md", ".bib"}
names = {"justfile", "Justfile"}

for path in dest.rglob("*"):
    if not path.is_file():
        continue
    if path.name == ".scaffold-env":
        continue
    if path.suffix not in suffixes and path.name not in names:
        continue
    text = path.read_text(encoding="utf-8")
    orig = text
    for k, value in vals.items():
        if k not in text:
            continue
        if path.suffix == ".typ":
            value = json.dumps(value, ensure_ascii=False)[1:-1]
        elif path.suffix == ".tex":
            escapes = {c: "\\" + c for c in "&%$#_{}"}
            escapes.update({"\\": r"\textbackslash{}", "~": r"\textasciitilde{}", "^": r"\textasciicircum{}"})
            value = "".join(escapes.get(c, c) for c in value)
        text = text.replace(k, value)
    if text != orig:
        path.write_text(text, encoding="utf-8")
env_path.unlink()
print(f"Created: {dest}")
print(f"Next: cd {shlex.quote(str(dest))} && just build")
PY
}

case "$KIND" in
  paper)
    VARIANT="${VARIANT:-bi}"
    case "$VARIANT" in bi|en|zh) ;; *) echo "paper lang must be bi|en|zh"; exit 1 ;; esac
    SRC="$FACTORY/starters/paper"
    ;;
  book|slide|exercises|poster|article|cheatsheet|cv)
    VARIANT="${VARIANT:-zh}"
    case "$VARIANT" in zh|en) ;; *) echo "$KIND lang must be zh|en"; exit 1 ;; esac
    SRC="$FACTORY/starters/$KIND-$VARIANT"
    ;;
  *) usage ;;
esac

TYP="$FACTORY/starters/typst/$KIND-$VARIANT.typ"
preset_root="$FACTORY/starters/presets/$KIND"
overlay=""
case "$KIND:$PRESET" in
  *:|cv:job) ;;
  book:thesis|article:notes|article:report|article:essay)
    SRC="$preset_root/$PRESET-$VARIANT"
    TYP="$SRC.typ" ;;
  book:textbook|cv:academic)
    overlay="$preset_root/$PRESET-$VARIANT"
    TYP="$overlay.typ" ;;
  *) echo "Unknown preset '$PRESET' for $KIND. Run just to see the available presets." >&2; exit 1 ;;
esac

TITLE="$BASE"
TITLE_ZH="$BASE"
AUTHORS="Author"
SUBTITLE="Subtitle"
SUBTITLE_ZH="副标题"
AFFIL=""
COURSE=""
DUE=""
if [[ "$VARIANT" == zh && "$KIND" != paper ]]; then
  TITLE="Project Title"
  AUTHORS="作者"
fi

case "${PRESET:-$KIND}" in
  textbook)
    SUBTITLE="Student edition"
    SUBTITLE_ZH="学生用书"
    ;;
  thesis)
    if [[ "$VARIANT" == zh ]]; then AFFIL="学校 / 学院"; else AFFIL="University"; fi
    ;;
  paper)
    AFFIL="Affiliation"
    ;;
  notes|exercises)
    if [[ "$VARIANT" == zh ]]; then COURSE="课程"; else COURSE="Course"; fi
    if [[ "$PRESET" == notes ]]; then
      SUBTITLE="Lecture 1"
      SUBTITLE_ZH="第 1 讲"
    else
      SUBTITLE="Homework 1"
      SUBTITLE_ZH="作业 1"
      if [[ "$VARIANT" == zh ]]; then DUE="截止日期：待填"; else DUE="Due: TBA"; fi
    fi
    ;;
  poster)
    if [[ "$VARIANT" == zh ]]; then COURSE="单位 / 会议"; else COURSE="Affiliation / venue"; fi
    ;;
esac

[[ ! -e "$DEST" ]] || { echo "target exists: $DEST"; exit 1; }
case "$ENGINE" in
  typst)
    SRC="$FACTORY/starters/typst"
    [[ "$VARIANT" == bi || -f "$TYP" ]] || { echo "Missing $TYP" >&2; exit 1; }
    mkdir -p "$DEST/imgs"
    cp -R "$FACTORY/rosepine/typst" "$DEST/rosepine"
    if [[ "$VARIANT" == bi ]]; then
      cp "$SRC/paper-en.typ" "$DEST/main.typ"
      cp "$SRC/paper-zh.typ" "$DEST/main_zh.typ"
    else
      cp "$TYP" "$DEST/main.typ"
    fi
    if [[ "$KIND" == paper || "$PRESET" == thesis ]]; then
      cp "$SRC/refs.bib" "$DEST/"
    fi
    ;;
  latex)
    [[ -d "$SRC" ]] || { echo "missing starter: $SRC"; exit 1; }
    mkdir -p "$(dirname "$DEST")"
    cp -R "$SRC" "$DEST"
    if [[ -n "$overlay" ]]; then cp -R "$overlay/." "$DEST/"; fi
    theme="$DEST/rosepine"
    case "$KIND" in
      book) theme="$DEST/manuscript/rosepine" ;;
      paper)
        if [[ "$VARIANT" == en ]]; then
          rm -f "$DEST/main_zh.tex" "$DEST/preamble_zh.tex"
          rm -rf "$DEST/inputs_zh"
        elif [[ "$VARIANT" == zh ]]; then
          rm -f "$DEST/main.tex" "$DEST/preamble.tex"
          rm -rf "$DEST/inputs"
        fi
        ;;
    esac
    mkdir "$theme"
    cp "$FACTORY"/rosepine/*.tex "$theme/"
    ;;
  *) usage ;;
esac

cp "$FACTORY"/starters/common/{justfile,build.sh} "$DEST/"
if [[ "$ENGINE" == typst ]]; then
  cat >> "$DEST/justfile" <<'JUST'

watch entry="main":
  mkdir -p build
  typst watch {{quote(entry + ".typ")}} {{quote("build/" + entry + ".pdf")}}
JUST
fi
if [[ "$KIND" == paper ]]; then
  cat >> "$DEST/justfile" <<'JUST'

build-en:
  @just build en

build-zh:
  @just build zh

cleanall: clean
  rm -rf build
JUST
fi

{
  printf '%s=%s\n' "++KIND++" "$KIND"
  printf '%s=%s\n' "++ENGINE++" "$ENGINE"
  printf '%s=%s\n' "++LANG++" "$VARIANT"
  printf '%s=%s\n' "++PROJECT-TITLE++" "$TITLE"
  printf '%s=%s\n' "++PROJECT-TITLE-ZH++" "$TITLE_ZH"
  printf '%s=%s\n' "++PROJECT-SUBTITLE++" "$SUBTITLE"
  printf '%s=%s\n' "++PROJECT-SUBTITLE-ZH++" "$SUBTITLE_ZH"
  printf '%s=%s\n' "++PROJECT-AUTHORS++" "$AUTHORS"
  printf '%s=%s\n' "++PROJECT-AFFIL++" "$AFFIL"
  printf '%s=%s\n' "++COURSE++" "$COURSE"
  printf '%s=%s\n' "++DUE++" "$DUE"
  printf '%s=%s\n' "++YEAR++" "$YEAR"
  printf '%s=%s\n' "++MONTH++" "$MONTH"
  printf '%s=%s\n' "++DAY++" "$DAY"
} > "$DEST/.scaffold-env"

replace_in_tree "$DEST"
