#!/usr/bin/env bash
# Run in a fresh Linux x86_64 environment with curl, git and zstd.
set -euo pipefail
src="$(cd "$(dirname "$0")" && pwd)"
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
cd "$work"
curl -fLsS --retry 2 -o lean.tar.zst https://github.com/leanprover/lean4/releases/download/v4.24.0/lean-4.24.0-linux.tar.zst
echo 'b14f5e5159219dd1a1956c3b806813319f5e94ccd5bdfd56f54520609a5bb5ec  lean.tar.zst' | sha256sum -c -
tar --zstd -xf lean.tar.zst
export PATH="$work/lean-4.24.0-linux/bin:$PATH"
lean --version
git init -q mathlib
cd mathlib
git remote add origin https://github.com/leanprover-community/mathlib4.git
git fetch --depth 1 origin f897ebcf72cd16f89ab4577d0c826cd14afaafc7
git checkout -q --detach FETCH_HEAD
git rev-parse HEAD
lake exe cache get
status=0
for file in "$src"/*.lean; do
  lake env lean "$file" 2>&1 | tee "$work/output" || status=1
  if grep -Eq 'sorryAx|declaration uses .sorry.' "$work/output"; then exit 1; fi
done
exit "$status"
