# Finite checks for problem 001

The standalone [integer frontier DP](exact-frontier.js) tests the [exact degree-four reduction](../../research/001-subquorum-grids/degree-four-reduction.md) rather than the weaker $\Omega$ relaxation.

Run with Node.js, without third-party packages:

    node experiments/001-subquorum-grids/exact-frontier.js 8 8

The first label is unoccupied, two labels track the remaining singleton-neighbor allowance, and six labels track a matching endpoint's pending direction and whether a vacant or missing neighbor has been seen. A completed interior matched endpoint needs at least one such neighbor, equivalently support degree at most three. A pending match forces its neighboring partner, and a conflict is rejected. Row-major order checks the last missing information for each vertex before forgetting it. Weight two on singletons and one on each matching endpoint gives an integer doubled objective. No right/down promise can leave the grid. Distinct states use exact base-nine integer keys for the stated width limit. Space grows exponentially with width; the representation limit is not a resource promise.

The following seven exact regressions were rerun in a separate JavaScript invocation on 2026-12-12. These instances are within the published strip range, so they check the implementation and do not extend that range.

| Grid | DP optimum | Formula $F$ |
| --- | ---: | ---: |
| 2×9 | 10 | 10 |
| 3×6 | 10 | 10 |
| 4×7 | 15 | 15 |
| 5×5 | 14 | 14 |
| 6×9 | 28 | 28 |
| 7×10 | 37 | 37 |
| 8×8 | 32 | 32 |

The accompanying [MILP pilot](grid_milp.py) tests the feasibility of $F+1$ colors with both matching orientations present. Single-orientation cases are already bounded by the [upstream directional result](https://github.com/the-omega-institute/subquorum-colorings/blob/48728b42d39ab3de5de251c61da5a404ec418a69/docs/GRID_RESULTS.md). The cuts for known-width subrectangles follow by retaining all interior singletons and internal matching edges and dropping crossing-edge endpoints. On SciPy 1.17.0 / HiGHS, 12×13 (and its transpose in a separate run) returned status 2, infeasible. The 12×12 and 13×13 runs timed out. The 12×13 result is **solver-reported only**; no independently checkable proof log was produced. It is not marked formally verified and does not settle width 12.

## Exact all-length certificate extension

See the [proof and state audit](../../proofs/001-subquorum-grids/strip-widths-12-13.md), the [independently implemented integer verifier](strip-verifier.cpp), and the [logs](logs/). The width-12 exact result supersedes the earlier floating-point pilot at 12×12 and 12×13.

The [decision-diagram implementation](strip-verifier-dag.cpp) and [proof of its compression](../../proofs/001-subquorum-grids/strip-widths-14-16.md) carry the all-length range through width 16. Logs for the dense and compressed width-14 checks are retained separately.

[Width 17](../../proofs/001-subquorum-grids/strip-width-17.md) uses the [collecting decision-diagram variant](strip-verifier-gc.cpp) and has a complete [execution log](logs/gc-17.txt).

## Small checks of a double-odd auxiliary hypothesis

Run `node experiments/001-subquorum-grids/normalized-residual-mask.js`. For each occupied mask, degrees 0/1 force singleton status and degree 3 forces matched-endpoint status; degrees 2/4 are rejected. The checker filters both positive residuals, then performs an exact recursive perfect-matching check of the endpoints. On 3×3, 3×5, and 5×5 it found 0, 11, and 203 masks respectively passing both positivity tests and the local degree and parity conditions, but none with a perfect matching. This is only a finite check of an auxiliary hypothesis. No inference is made for larger sizes or from optimizer timeouts.
