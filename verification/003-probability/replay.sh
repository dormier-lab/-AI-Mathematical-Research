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
# Put generated objects in the disposable workspace, never in the checkout.
mkdir -p "$work/olean"
export LEAN_PATH="$work/olean:$(lake env printenv LEAN_PATH)"
for module in CyclicResets Normalization Renewal ResetEvents ResetSum Persistence Forcing Divisibility Compound Truncation Variation Prefix Certified Endpoints; do
  file="$src/$module.lean"
  echo "Checking $module"
  lean -R "$src" -o "$work/olean/$module.olean" "$file" 2>&1 | tee "$work/output"
  if grep -Eq 'sorryAx|declaration uses .sorry.' "$work/output"; then exit 1; fi
  while read -r decl; do
    grep -Fq "'$decl' depends on axioms: [propext, Classical.choice, Quot.sound]" "$work/output" ||
      { echo "Missing or unexpected axiom report for $decl" >&2; exit 1; }
  done < <(awk '$1 == "#print" && $2 == "axioms" {print $3}' "$file")
done
