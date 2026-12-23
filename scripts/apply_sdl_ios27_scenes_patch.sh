#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "$0")/.." && pwd)"
sdl_dir="$repo_root/3rdparty/SDL"
patch_file="$repo_root/patches/sdl2-ios27-scenes.patch"
source_copy="$repo_root/build/ios/sdl2-source"

mkdir -p "$source_copy"
rsync -a --delete --exclude=.git "$sdl_dir/" "$source_copy/"
patch -d "$source_copy" -p1 < "$patch_file"
