#!/bin/sh
set -eu

commit=0d7ad38d7751207a8939cd02a854b775f9ccd38c
CDPATH=
export CDPATH
spec_repo=$(git -C "$(dirname -- "$0")/../.." rev-parse --show-toplevel)
common_dir=$(git -C "$spec_repo" rev-parse --git-common-dir)
case $common_dir in
  /*) ;;
  *) common_dir=$spec_repo/$common_dir ;;
esac
web_repo=$(cd -- "$(dirname -- "$common_dir")/../web" && pwd)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT HUP INT TERM

git -C "$web_repo" cat-file -e "$commit^{commit}"
git -C "$web_repo" archive "$commit" | tar -x -C "$tmp"
(
  cd "$tmp"
  npm ci --ignore-scripts --no-audit --no-fund
  CVD_SPEC_DIR="$spec_repo" npm run core:test
)
