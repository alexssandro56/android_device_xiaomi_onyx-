#!/usr/bin/env bash
# SPDX-FileCopyrightText: The OuroborOS Project
# SPDX-License-Identifier: Apache-2.0
#
# Sets up an OuroborOS merge branch in one repo of a synced tree:
# base = ZeroOne (zero-17), with the Yasvara and Infinity X branches fetched
# as remotes, and lists the commits each one has that the base lacks, so you
# can cherry-pick them.
#
# Usage, from the root of the synced tree:
#   rom/scripts/ouro-port.sh frameworks/base
#   rom/scripts/ouro-port.sh packages/apps/Settings
set -euo pipefail

path=${1:?usage: $0 <project path, e.g. frameworks/base>}
repo_name=android_${path//\//_}            # frameworks/base -> android_frameworks_base
ix_name=${path//\//_}                      # Infinity X drops the android_ prefix

cd "$path"
git remote get-url zeroone  >/dev/null 2>&1 || git remote add zeroone  "https://github.com/ZeroOne-OS/$repo_name"
git remote get-url yasvara  >/dev/null 2>&1 || git remote add yasvara  "https://github.com/Yasvara/$repo_name"
git remote get-url infinity >/dev/null 2>&1 || git remote add infinity "https://github.com/ProjectInfinity-X/$ix_name"
git remote get-url lineage  >/dev/null 2>&1 || git remote add lineage  "https://github.com/LineageOS/$repo_name"

git fetch zeroone zero-17
git fetch lineage lineage-24.0
git fetch yasvara yasvara-17.0 || echo "!! no Yasvara fork of $path"
git fetch infinity 17          || echo "!! no Infinity X fork of $path"

git checkout -B ouro-17 zeroone/zero-17

echo
echo "== Infinity X commits not in LineageOS (newest first, first 200) =="
git log --oneline --no-merges lineage/lineage-24.0..infinity/17 2>/dev/null | head -200 || true
echo
echo "== Yasvara commits about Pentas / Nada / FrameFX =="
git log --oneline --no-merges -i -E --grep='pentas|nada|framefx|pantau|game' \
    zeroone/zero-17..yasvara/yasvara-17.0 2>/dev/null || true
echo
echo "Next: git cherry-pick <sha>... ; fix conflicts ; git push <your fork> ouro-17"
