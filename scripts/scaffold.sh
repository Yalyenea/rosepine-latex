#!/usr/bin/env bash
# Copy a starter into DEST and replace ++PLACEHOLDERS++.
set -euo pipefail

FACTORY="$(cd "$(dirname "$0")/.." && pwd)"
KIND="${1:-}"
DEST_ARG="${2:-}"
VARIANT="${3:-}"
ENGINE="${4:-latex}"

usage() {
  cat <<'EOF'
Usage:
  scaffold.sh book      DEST [zh|en]          # default zh
  scaffold.sh thesis    DEST [zh|en]          # default zh
  scaffold.sh paper     DEST [bi|en|zh]       # default bi
  scaffold.sh slide     DEST [zh|en]
  scaffold.sh notes     DEST [zh|en]
  scaffold.sh handout   DEST [zh|en]
  scaffold.sh exercises DEST [zh|en]
  scaffold.sh poster    DEST [zh|en]

  scaffold.sh KIND DEST LANG typst          # same kinds and languages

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
        if path.suffix == ".typ" and k != "++HANDOUT++":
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
  book|thesis|slide|notes|handout|exercises|poster)
    VARIANT="${VARIANT:-zh}"
    case "$VARIANT" in zh|en) ;; *) echo "$KIND lang must be zh|en"; exit 1 ;; esac
    SRC="$FACTORY/starters/$KIND-$VARIANT"
    ;;
  *) usage ;;
esac

TITLE="$BASE"
TITLE_ZH="$BASE"
AUTHORS="Author"
SUBTITLE="Subtitle"
SUBTITLE_ZH="副标题"
AFFIL=""
COURSE=""
DUE=""
HANDOUT=false
if [[ "$VARIANT" == zh && "$KIND" != paper ]]; then
  TITLE="Project Title"
  AUTHORS="作者"
fi

case "$KIND" in
  thesis)
    if [[ "$VARIANT" == zh ]]; then AFFIL="学校 / 学院"; else AFFIL="University"; fi
    ;;
  paper)
    AFFIL="Affiliation"
    ;;
  notes|exercises)
    if [[ "$VARIANT" == zh ]]; then COURSE="课程"; else COURSE="Course"; fi
    if [[ "$KIND" == notes ]]; then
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
  handout)
    SUBTITLE="Handout"
    SUBTITLE_ZH="讲义"
    HANDOUT=true
    ;;
esac

[[ ! -e "$DEST" ]] || { echo "target exists: $DEST"; exit 1; }
case "$ENGINE" in
  typst)
    SRC="$FACTORY/starters/typst"
    TEMPLATE="$KIND"
    if [[ "$KIND" == handout ]]; then TEMPLATE=slide; fi
    mkdir -p "$DEST/imgs"
    cp "$SRC/justfile" "$DEST/"
    cp -R "$FACTORY/rosepine/typst" "$DEST/rosepine"
    if [[ "$VARIANT" == bi ]]; then
      cp "$SRC/paper-en.typ" "$DEST/main.typ"
      cp "$SRC/paper-zh.typ" "$DEST/main_zh.typ"
    else
      cp "$SRC/$TEMPLATE-$VARIANT.typ" "$DEST/main.typ"
    fi
    if [[ "$KIND" == paper || "$KIND" == thesis ]]; then
      cp "$SRC/refs.bib" "$DEST/"
    fi
    ;;
  latex)
    [[ -d "$SRC" ]] || { echo "missing starter: $SRC"; exit 1; }
    mkdir -p "$(dirname "$DEST")"
    cp -R "$SRC" "$DEST"
    theme="$DEST/rosepine"
    case "$KIND" in
      book|thesis) theme="$DEST/manuscript/rosepine" ;;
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

{
  printf '%s=%s\n' "++HANDOUT++" "$HANDOUT"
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
