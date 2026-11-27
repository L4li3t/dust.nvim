#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."

themes=(dust dark_magic forest rest2 utena)

for theme in "${themes[@]}"; do
  nvim --headless --noplugin -u NONE \
    -c "set rtp+=themes/$theme" \
    -c "luafile themes/$theme/scripts/smoke.lua" \
    -c "qa"
done

nvim --headless --noplugin -u NONE \
  -c "set rtp+=." \
  -c "runtime plugin/dust.lua" \
  -c "luafile scripts/collection-smoke.lua" \
  -c "qa"
