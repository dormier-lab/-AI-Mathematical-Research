# Project 001: local replay of the exact-target candidate

**Status: FORMALIZED locally; official fork precheck accepted for the exact archived head.** This note describes local replay, not an upstream trusted proof receipt or a claim of priority. See the [submission package](../README.md) for fork binding and current scope. Do not copy
this note, the replay tools, the registry, any target files, or logs into the
submission. Only the 55 Lean sources under `lean/proofs/proposition/` belong there.

## Fixed inputs

- [Registry](https://github.com/lean4human/L4H-20261211-184607-F467-SahbiRectangularGridSubQuorumConjecture/blob/a3a50c998c2228e5d111b0f025d580d6375966de/lean/targets.json)
  and [Target.lean](https://github.com/lean4human/L4H-20261211-184607-F467-SahbiRectangularGridSubQuorumConjecture/blob/a3a50c998c2228e5d111b0f025d580d6375966de/lean/targets/proposition/Target.lean)
  at base `a3a50c998c2228e5d111b0f025d580d6375966de`. The ID is
  `proposition`; the target has SHA-256
  `e1c6c2f5d3389c2c6247017d73e8f87d4b70384e41d6688553b6e41f36d997d8`.
- Lean `leanprover/lean4:v4.35.0` (commit
  `eb6cafb7290e8bd5f2937522d8d804f58f02bafc`). Mathlib
  `56a005855ea17e0b0958f73ec801ae140b0a1679`, including all eight Git
  package revisions in its manifest. The local script checks those revisions
  and tracked-file cleanliness. It assumes the prepared binaries and upstream
  package build products are trustworthy; it does not rebuild Mathlib.
- Mathesis harness revision
  `d1b183641e0034958572fd9d11ea0f424bd7d938`. The local scripts **do not**
  run the hosted harness. The [source policy](https://github.com/the-omega-institute/mathesis/blob/d1b183641e0034958572fd9d11ea0f424bd7d938/api/crates/verifier/src/lib.rs)
  and [proof planning](https://github.com/the-omega-institute/mathesis/blob/d1b183641e0034958572fd9d11ea0f424bd7d938/sdk/proof-harness/src/lib.rs)
  require one proof-only project, at most 512 helpers, at most 1 MiB per file
  and at most 8 MiB total. This candidate uses 54 helpers (263,480 bytes)
  plus the 760-byte solution. The internal lint is conservative: no hash
  characters even in helper comments, no additional library roots.
- The [registered source](https://github.com/lean4human/L4H-20261211-184607-F467-SahbiRectangularGridSubQuorumConjecture/blob/45175d6eb82aa8013b566f9bf04f385031c42311/README.md)
  is the original topic statement. It is not replaced by a later paper's
  narrower quantifier. In particular both independently positive side lengths
  are admitted; the goal is two greatest-value statements, with the displayed
  maximum of the two oriented formulas, not merely an equality of two values.
- Use the research archive's original `Bridge.lean` (SHA-256
  `4a73444796550f12be99e43eed2895fe912c179dd76db4c7fe202580de3241fa`).
  The public proof entry inlines its proof text after the approved imports,
  excluding the external diagnostic command. The only other theorem proved in
  the entry is the final frozen-target declaration.

## Reproduce from an empty local workspace

On Linux, use a prepared checkout of the pinned, unmodified Mathlib and the
release toolchain above. If preparing a new Mathlib checkout, fetch its pinned
dependencies and run `lake exe cache get` there once. The Python replay itself
does not fetch data. Set these paths, using absolute paths and an unused
directory for each output:

- `TOPIC`: a clean checkout of the specified topic base;
- `MATHLIB`: the pinned Mathlib checkout with its standard Lake build cache;
- `LEAN_BIN`: the toolchain directory containing `lean`, `leanexport`,
  `leanchecker` and `nanoda_bin`, not a directory of elan proxy links;
- `PROOF`: the archived directory containing only `Solution.lean` and `Modules/`;
- `BRIDGE`: the research archive's `Bridge.lean`;
- `CHECK`: a directory containing `replay.py` and `inspect_export.py`.

```bash
set -eo pipefail
out=$(mktemp -d)
python3 "$CHECK/replay.py" \
  --lean-bin "$LEAN_BIN" --mathlib "$MATHLIB" \
  --target "$TOPIC/lean/targets/proposition/Target.lean" \
  --registry "$TOPIC/lean/targets.json" --bridge "$BRIDGE" \
  --modules "$PROOF/Modules" --work "$out/build" \
  --complete Sahbi.AllGrids Sahbi.Assembly.all_grids \
  --stage "$out/stage" 2>&1 | tee "$out/replay.log"
diff -rq "$PROOF" "$out/stage/lean/proofs/proposition"
python3 "$CHECK/inspect_export.py" "$out/build/Solution.export"
```

The `diff` is part of the test. The replay regenerates the proposed entry from
the pinned bridge and the proved universal grid statement; check that it and
the dependency closure are byte-identical to the proposed submission.
The expected SHA-256 of `Solution.lean` is
`915f98f708ef41b0ddf2a39e7674e85e09ced8afd1e71bc7a967db1b422793e7`;
the locally computed project digest, with the verifier's JSON framing, is
`c5a7535e8fc63eb95b633b5f69a154293e48ff9241e0564648a14613111e2559`.
Neither is a receipt digest.

For a fresh independent result, do not reuse another party's build directory.
For development only, reusing one's own directory checks the source, imported
closure and generated object hashes before reusing a compiled helper.
The default mode *without* `--complete` checks a historical conditional
statement only and refuses to stage a proof. It must not be used as evidence
that the final theorem holds.

## What was checked

The entry is generated only after Lean checks a proof of
`∀ m n : ℕ, 1 ≤ m → 1 ≤ n → Sahbi.Goal m n` without any additional hypotheses.
The proof of `Sahbi.Assembly.quota_on_walk` uses `Board.quota` on a reachability
class, whose members are endpoints and which is closed under steps to any
neighboring endpoint. The transposed quota follows from `Board.flip` and
`walk_flip`. The directional alternative is `Board.dichotomy`.
`Sahbi.Assembly.assemble` handles a single row or column first, applies
`upper_of_even` on the even-side branch, and uses the component budgets on
the remaining odd-by-odd branch. The bridge handles the exact finite-filter
expressions of the registered target.

The external audit checks the theorem's type and prints its transitive axioms.
The bundled exporter writes the proof and its dependency closure. The script
cross-checks the export's axiom set before using NanoDa with Lake's standard
settings and again with a hard error on any unapproved axiom, then replays
the same export via `leanchecker --from-export`. The structural inspection
separately requires a theorem (not just a constant), its literal type to be
the safe definition `wishpool_target_prop`, and the major proof dependencies
to occur in the export. This last inspection is not itself a type checker.

## What remains official-only

The [submission guide](https://github.com/lean4human/L4H-20261211-184607-F467-SahbiRectangularGridSubQuorumConjecture/blob/a3a50c998c2228e5d111b0f025d580d6375966de/lean/PROOF_SUBMISSION.md)
and [workflow](https://github.com/lean4human/L4H-20261211-184607-F467-SahbiRectangularGridSubQuorumConjecture/blob/a3a50c998c2228e5d111b0f025d580d6375966de/.github/workflows/paper-proof.yml)
control acceptance. Use a proof-only branch such as `feat/lean-proof` based
on the current protected upstream `main`, compare the frozen inputs again,
enable Actions in the fork and inspect the **Fork proof precheck** job in
**Paper target contribution** for that precise head. A fork push or manual
dispatch is required; a skipped verification step or a local test is not a
successful precheck. The official offline check uses 5 GB of memory, 2 CPUs
and 128 PIDs. Local per-child peak RSS is not a cgroup memory bound.

The [trusted comparator](https://github.com/the-omega-institute/mathesis/blob/d1b183641e0034958572fd9d11ea0f424bd7d938/sdk/proof-harness/src/kernel.rs)
does additional statement comparison and runs under a separate sandbox.
The local replay does not run that comparator, the fork gate or the official
proof workflow. No local log is a replacement for the head-bound original
plan, receipt, kernel log, run/attempt and artifact digest. Approval for a
public proof PR and a rights-holder's CC BY 4.0 confirmation are separate
requirements. The research claim remains open until its acceptance criteria
are met.
