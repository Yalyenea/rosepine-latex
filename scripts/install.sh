#!/usr/bin/env bash
# Install only missing requirements from the BasicTeX package list.
set -euo pipefail
cd "$(dirname "$0")/.."
for tool in tlmgr kpsewhich; do
  command -v "$tool" >/dev/null || { echo "Install BasicTeX first ($tool is missing)." >&2; exit 1; }
done

check_packages() {
  missing=()
  while read -r package probe; do
    case "$package" in ''|'#'*) continue ;; esac
    case "$probe" in
      @*) command -v "${probe#@}" >/dev/null && continue ;;
      *)  kpsewhich "$probe" >/dev/null && continue ;;
    esac
    missing+=("$package")
  done < docs/tex-packages.txt
}

check_packages
if (( ${#missing[@]} )); then
  manager=("$(command -v tlmgr)")
  if [[ ! -w "$(kpsewhich -var-value=TEXMFROOT)/tlpkg" ]]; then
    manager=(sudo "${manager[@]}")
  fi
  if [[ -n "${1:-}" ]]; then manager+=(--repository "$1"); fi
  printf 'Missing packages: %s\n' "${missing[*]}"
  "${manager[@]}" install "${missing[@]}"
  check_packages
  if (( ${#missing[@]} )); then
    printf 'Still missing: %s\n' "${missing[*]}" >&2
    exit 1
  fi
fi
echo 'BasicTeX packages and build tools are ready.'
