# AI Mathematical Research

This repository preserves precise statements, reproducible computations, proof reviews, and useful failures. It does not announce a resolution without the maintainer's confirmation.

[Research Charter · AI 数学研究纲要](RESEARCH_CHARTER.md) — Research priorities, verification, contributor credit and public release. See the [research protocol](RESEARCH_PROTOCOL.md) for day-to-day work.

## Current project index

| ID | Goal and current status | Latest verified evidence | Next action |
| --- | --- | --- | --- |
| 001 | [Sub-quorum coloring of rectangular grids](problems/001-subquorum-grids/README.md). Frozen Lean result **FORMALIZED**; Palomar **REGISTERED**; Lean4Human submission **BLOCKED**. | [Palomar v1](https://palomar-registry.org/entry.html?id=PALOMAR-2027-01-01-000202&version=1) (mechanically verified port); accepted fork precheck, no trusted upstream receipt. | Check both contributor-disclosure questions before submission. [State](problems/001-subquorum-grids/STATE.md) · [Handoff](problems/001-subquorum-grids/HANDOFF.md) |
| 002 | [Exact-distance-three domination](problems/002-exact-distance-domination/README.md). Prior density $2/23$ **AI-REVIEWED**; sharp finite coefficient 20 **OPEN**. | $11\le\liminf E_n/n\le20$; all-depth period-46 surcharge at least 6. | Consolidate: literature and proof review, internal manuscript, and low-frequency structural questions. [State](problems/002-exact-distance-domination/STATE.md) · [Handoff](problems/002-exact-distance-domination/HANDOFF.md) |
| 003 | [Probability research](problems/003-probability/README.md). Normalized tail roots, compound Poisson masses, PGF and explicit truncation bounds in total variation **FORMALIZED**. Martingale candidates **AI-REVIEWED**. Rademacher endpoint **OPEN**. | [Lean scope and replay](verification/003-probability/README.md), [rate correction](research/003-probability/rate.md) **AI-REVIEWED**, [seven-round review](problems/003-probability/REVIEW.md). | [Expanding mixture sign classification](research/003-probability/realization.md) **AI-REVIEWED**. [Oscillation beyond mixtures](research/003-probability/oscillation.md) **AI-REVIEWED**. [Log-concave threshold](research/003-probability/transport.md) **AI-REVIEWED**. [State](problems/003-probability/STATE.md) · [Handoff](problems/003-probability/HANDOFF.md) |

## Long-term research · 长期专题

[000 · Arithmetic tensor geometry · 算术张量几何](problems/000-arithmetic-tensor-geometry/README.md) studies properties, extensions and applications of the theory. **OPEN** · Can the two-error bound for shared indices extend to abelian code tensors? [State](problems/000-arithmetic-tensor-geometry/STATE.md) · [Handoff](problems/000-arithmetic-tensor-geometry/HANDOFF.md)

## Start or resume research

- Read the project's **STATE**, then **HANDOFF**, before relying on old conversations or starting a new search.
- [Research protocol](RESEARCH_PROTOCOL.md) · [Blind recovery checks](research/RECOVERY-TEST.md) · [Chronological log](RESEARCH_LOG.md)
- [Problems](problems/) · [Research](research/) · [Proofs](proofs/) · [Experiments](experiments/) · [Verification](verification/) · [Failed attempts](failed-attempts/)
