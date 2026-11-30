#!/usr/bin/env bash
# Local CI: the checks every change must pass.
# check-stages: quick merge release
# check-weight: light
#
#   quick, merge, release: secret scan, Ruby syntax and brew style for every cask
set -euo pipefail

case "${1-}" in
  "") ;;
  --stage) case "${2-}" in quick | merge | release) ;; *) echo "unknown stage: ${2-}" >&2; exit 2 ;; esac ;;
  *) echo "usage: check.sh [--stage quick|merge|release]" >&2; exit 2 ;;
esac

cd "$(git rev-parse --show-toplevel)"
step() { printf '\n==> %s\n' "$1"; }
need() { command -v "$1" >/dev/null || { echo "Missing tool: $1 ($2)" >&2; exit 1; }; }

need gitleaks "brew install gitleaks"
need ruby "comes with macOS"
need brew "https://brew.sh"

step "Secret scan"
gitleaks git --redact --no-banner

shopt -s nullglob
casks=(Casks/*.rb)
[ ${#casks[@]} -gt 0 ] || { echo "No casks yet"; exit 0; }

step "Ruby syntax"
for cask in "${casks[@]}"; do ruby -c "$cask" >/dev/null; echo "$cask: ok"; done

step "brew style"
brew style "${casks[@]}"

echo
echo "All checks passed."
