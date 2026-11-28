#!/usr/bin/env bash
# Prove a runner image has the tools and libraries listed in README.md.
# Usage: verify.sh <image>. Exits non-zero, naming each missing tool or library.
set -euo pipefail
image=${1:?usage: verify.sh <image>}

# Commands jobs call directly, without a setup-* action.
commands=(git gh jq curl unzip zstd gcc g++ make pkg-config python3 sudo)
# Libraries for GTK / WebKitGTK desktop builds.
pkgconfig=(gtk+-3.0 webkit2gtk-4.1)

docker run --rm --entrypoint bash "$image" -c '
  missing=0
  for c in '"${commands[*]}"'; do command -v "$c" >/dev/null || { echo "missing command: $c"; missing=1; }; done
  for p in '"${pkgconfig[*]}"'; do pkg-config --exists "$p" 2>/dev/null || { echo "missing library: $p"; missing=1; }; done
  sudo -n true 2>/dev/null || { echo "runner user cannot sudo without a password"; missing=1; }
  [ "$missing" = 0 ] && echo "runner image OK"
  exit "$missing"
'
