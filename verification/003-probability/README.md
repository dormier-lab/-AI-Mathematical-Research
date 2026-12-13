# Replay record · 003

## Lean 4

**FORMALIZED for the listed supporting declarations only.** Original four checks. [Successful GitHub Actions job](https://github.com/huyueyang095-lab/-AI-Mathematical-Research/actions/runs/49045964225/job/150863337224) at [1df7a41](https://github.com/huyueyang095-lab/-AI-Mathematical-Research/commit/1df7a41c5c7a8fb242786e04acffd4be29abbbb3). [Log excerpt](lean-excerpt.txt). The experimental workflow is isolated on research/003-lean-check. No workflow is needed to replay on a Linux x86-64 machine with curl, git, tar and zstd.

~~~sh
bash verification/003-probability/replay.sh
~~~

Lean 4.24.0, mathlib4 revision f897ebcf72cd16f89ab4577d0c826cd14afaafc7 and its committed dependency manifest. All modules import Mathlib only. The script downloads the pinned Lean release, checks its SHA-256, fetches mathlib and its cache, runs each module directly, and prints the axiom lists. All four report propext, Classical.choice and Quot.sound. No sorryAx was reported. There was a non-fatal tactic-style warning at line 28 of CyclicResets.lean. An earlier setup attempt failed because the cache required the origin remote. It made no mathematical finding.

| Declaration in namespace CyclicResets | What it checks |
|---|---|
| [reset_unique](CyclicResets.lean) | For any sequence of nonexpansive real maps, a strictly resetting closed orbit rules out any other starting value for a closed orbit. |
| [safe_iff](CyclicResets.lean) | A nonnegative periodic solution of the original recurrence exists exactly when some clipped closed orbit never resets strictly. |
| [ar_dichotomy](CyclicResets.lean) | For each real word of positive length m+1 and every t in [0,1], absence of a nonnegative periodic solution is equivalent to existence of a unique strictly resetting closed orbit. Existence of a clipped orbit follows by the intermediate value theorem. |
| [renewal_coefficient](Renewal.lean) | Given formal series P and U over the reals with ((1-X)P)U=1, the coefficient of degree n of P'((1-X)U) plus the marked gap convolution is 1. In the application P(0)=1 and the degree n corresponds to cycle length n+1. |

### Round 1 · 13 December 2026

[Successful job](https://github.com/huyueyang095-lab/-AI-Mathematical-Research/actions/runs/49086115057/job/150991816856) at [27822c2](https://github.com/huyueyang095-lab/-AI-Mathematical-Research/commit/27822c2788064fdaf5b7d7c22b5575fe52657b8a). Same replay command, toolchain and dependencies. All ten printed axiom lists contain only propext, Classical.choice and Quot.sound. See the [excerpt](lean-excerpt.txt). The earlier tactic-style warning remains.

| Additional declaration | Scope |
|---|---|
| CyclicResets.extremes_iff | For any sequence of real maps and fixed lengths, exact equivalence between a closed orbit with prescribed extreme strict hits and the wrap and middle events. A hit tests the raw input before clipping. |
| CyclicResets.extremes_cover | Existence of a closed orbit with a hit iff some triple of the correct length realizes those extreme labels. |
| CyclicResets.extremes_unique | Nonexpansive updates make such triples unique at fixed total length. |
| CyclicResets.extremeEquiv | Explicit inverse reindexing from extreme indices to wrap length minus one and suffix length for n+1 updates. |
| [CyclicResets.tail_summable](Normalization.lean) | Nonnegative real sequence satisfying the uniform block bound p(L+n) ≤ r p(n), r < 1, is summable. |
| CyclicResets.normalize_tail | Given summability, nonnegativity and p(0)=1, total mass is positive and the scaled sequence is nonnegative with sum one. |

**OPEN formal bridge.** See the [two-block proof](../../research/003-probability/circular_codes.md). No checked theorem here yet derives measurability and independence on the innovation product space, the renewal and uniform block bounds from that law, or the compound Poisson identification. The normalization check is a real-series statement. No formalization of B or C is claimed.

## Finite checks

**Finite evidence** with Python 3.12.16 and the standard library, run from the project root without optimization. These checks do not replace the proofs.

~~~sh
python3 experiments/003-probability/check_cycles.py | diff -u verification/003-probability/cycles.txt -
python3 experiments/003-probability/check_bounds.py | diff -u verification/003-probability/bounds.txt -
python3 experiments/003-probability/check_rademacher.py
~~~

- [A](../../experiments/003-probability/check_cycles.py) checks 42,612 words across 11 weighted laws, 74 law/length pairs. Eight three-symbol laws use lengths 1 through 7 and three four-symbol laws use 1 through 6. The script compares a coefficient recurrence with an affine feasibility calculation. Numerators are scaled by the total symbol weight raised to the word length. Some samples concern the extended formula outside the main theorem.
- [B](../../experiments/003-probability/check_bounds.py) bounds both roots in dimension two by rational truncation with a geometric remainder. Printed differences and the bounds involving exponentials use floating point for illustration.
- [C](../../experiments/003-probability/check_rademacher.py) verifies the new threshold table and six-coordinate inequalities with rational arithmetic conditional on the cited probability comparisons. It prints a pass message once all assertions succeed.
