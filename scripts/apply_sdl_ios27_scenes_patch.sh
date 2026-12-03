#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "$0")/.." && pwd)"
sdl_dir="$repo_root/3rdparty/SDL"
patch_file="$repo_root/patches/sdl2-ios27-scenes.patch"

if git -C "$sdl_dir" apply --reverse --check "$patch_file" >/dev/null 2>&1; then
    exit 0
fi

git -C "$sdl_dir" apply --check "$patch_file"
git -C "$sdl_dir" apply "$patch_file"
