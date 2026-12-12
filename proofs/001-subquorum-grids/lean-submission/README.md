# Exact Lean proof: local verification and fork precheck

**FORMALIZED. The official fork precheck passed. No trusted PR verdict or receipt has been issued.** The exact declaration `wishpool_solution : wishpool_target_prop` was independently compiled and checked in Lean 4.35.0 using the pinned, unchanged target. All 54 helper sources were independently compiled and kernel-replayed. The exact axiom report contains only `propext`, `Classical.choice`, and `Quot.sound`.

- [Exact Solution.lean](lean/proofs/proposition/Solution.lean) and [54 required helpers](lean/proofs/proposition/Modules/Sahbi).
- [Exact Lean check and axiom log](verification/local-exact-target.log), [source digests](verification/source-manifest.sha256), and [independent helper replay](verification/helper-replay.md).
- [Local reproducibility instructions](verification/LOCAL_REPLAY.md), [mathematical proof changes](PROOF-CHANGES.md), and [draft PR text](PR-DRAFT.md).
- [Independent Claude manuscript review](../../../verification/001-subquorum-grids/claude-independent-review.md) and [licensing checklist](../../../verification/001-subquorum-grids/third-party-materials.md).

The submission-shaped content is only the 55 Lean files under `lean/proofs/proposition/`. Keep everything else in this research archive, outside the actual proof PR. The physical upstream base is `a3a50c998c2228e5d111b0f025d580d6375966de`; frozen target SHA-256 `e1c6c2f5d3389c2c6247017d73e8f87d4b70384e41d6688553b6e41f36d997d8`; Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`; Mathesis `d1b183641e0034958572fd9d11ea0f424bd7d938`. The compiled `Solution.lean` hash is `915f98f708ef41b0ddf2a39e7674e85e09ced8afd1e71bc7a967db1b422793e7`. The locally computed Mathesis project digest is `c5a7535e8fc63eb95b633b5f69a154293e48ff9241e0564648a14613111e2559`, not a platform receipt.

The [claim issue](https://github.com/lean4human/L4H-20261211-184607-F467-SahbiRectangularGridSubQuorumConjecture/issues/2) is open. No formal proof PR is submitted or authorized by this archive, and no license grant is made here.

## Full local independent-kernel replay

The frozen source passed [the full local replay](verification/local-full-replay.log) at **2026-12-12 11:31:42 UTC**, and [strict NanoDa](verification/nanoda-strict.log) reported **8,659 declarations checked with no errors** after its pretty-printer output was redirected to stdout. Only the same three standard axioms were allowed. `leanchecker --from-export` passed. The exported proof was 51,730,059 bytes, with SHA-256 `6cb14a972c90ea0a767fe51d632f3ee54bdd9dd51a4341a38355c34d57f8f4a6` and an [independent exported-expression inspection](verification/inspect-export.log). The [proof-body trace](verification/trace-proof-paths.md) is supplemental, not a second certification claim.

The final replay took 354.35 seconds under two-CPU affinity, reusing 44 content-verified objects just built in the [preceding clean dependency pass](verification/local-cold-dependencies.log); the final 10 helpers and exact solution were rebuilt. Peak child RSS was 5,618,952 KiB (about 5.36 GiB) on this host. This is not a measurement under the official memory cgroup and does not establish that the GitHub precheck can pass its resource bound.

### Platform status

The [public verification fork](https://github.com/huyueyang095-lab/L4H-20261211-184607-F467-SahbiRectangularGridSubQuorumConjecture) exists. After explicit authorization, Actions was enabled and the 55 checked source files were published on the dedicated `feat/lean-proof` precheck branch. The [official fork precheck](https://github.com/huyueyang095-lab/L4H-20261211-184607-F467-SahbiRectangularGridSubQuorumConjecture/actions/runs/48969386423/job/150616469088), attempt 1, passed on HEAD `aaaa8ea767a3bad6ff116cd846fbadc4cd2dd0e8` against base `a3a50c998c2228e5d111b0f025d580d6375966de`. The bound comparison step succeeded and Mathesis reported `accepted`, including both NanoDa and Lean kernel phases. Its comparator time was **154.003 seconds**. The official memory cgroup was capped at 5 GiB, reached that recorded peak, and logged **zero OOM kills**. See the [run binding](verification/fork-precheck-binding.json) and [verification log excerpt](verification/fork-precheck.log). This is not a trusted PR replay or receipt. No upstream proof PR or license grant has been made.
