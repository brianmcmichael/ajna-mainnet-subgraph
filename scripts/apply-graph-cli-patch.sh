#!/usr/bin/env bash
set -euo pipefail

PATCH_FILE="patches/graph-cli-precompiled-wasm.patch"

if [ ! -f "$PATCH_FILE" ]; then
  echo "Patch file $PATCH_FILE missing" >&2
  exit 1
fi

# Apply the patch quietly; --forward prevents failure if it is already applied.
patch --directory="$(dirname "$0")/.." --forward --strip=1 < "$PATCH_FILE" >/dev/null || true
