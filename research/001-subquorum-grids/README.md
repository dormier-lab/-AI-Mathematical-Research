# Research routes for problem 001

**Historical research routes.** For current status and resumption read the [project state](../../problems/001-subquorum-grids/STATE.md) and [handoff](../../problems/001-subquorum-grids/HANDOFF.md).

- **Proof route:** seek an upper bound via local charging, strip potentials, or structural reductions; state exactly whether it applies to the actual colorings or the representative-pair relaxation.
- **Falsification route:** search for an explicit coloring beating the formula just beyond the published strip range. The endpoint constraints must be checked before interpreting a witness from a relaxation.
- **Cross-check:** compare structural constraints with optimized finite witnesses in both directions. Report a precise obstruction instead of assuming a failed proof route disproves the conjecture.

First round: [exact degree-four reduction and binary formulation](degree-four-reduction.md), `AI-REVIEWED`.

- [Seam-averaging upper bounds on even-by-even grids](strip-seam-bounds.md), `AI-REVIEWED`.
- [Exact DP regressions and MILP pilot](../../experiments/001-subquorum-grids/README.md).
- [Minimum-matching normal form](minimum-matching-normal-form.md), `AI-REVIEWED`.
- [Straight-segment case on even grids](straight-segment-case.md), `AI-REVIEWED`.
