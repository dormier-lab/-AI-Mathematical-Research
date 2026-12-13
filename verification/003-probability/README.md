# Replay record · 003

## Lean 4

**FORMALIZED for the four listed declarations only.** [Successful GitHub Actions job](https://github.com/huyueyang095-lab/-AI-Mathematical-Research/actions/runs/49045964225/job/150863337224) at [1df7a41](https://github.com/huyueyang095-lab/-AI-Mathematical-Research/commit/1df7a41c5c7a8fb242786e04acffd4be29abbbb3). [Log excerpt](lean-excerpt.txt). The experimental workflow is isolated on research/003-lean-check. No workflow is needed to replay on a Linux x86-64 machine with curl, git, tar and zstd.

~~~sh
bash verification/003-probability/replay.sh
~~~

Lean 4.24.0, mathlib4 revision f897ebcf72cd16f89ab4577d0c826cd14afaafc7 and its committed dependency manifest. Both modules import Mathlib only. The script downloads the pinned Lean release, checks its SHA-256, fetches mathlib and its cache, runs each module directly, and prints the axiom lists. All four report propext, Classical.choice and Quot.sound. No sorryAx was reported. There was a non-fatal tactic-style warning at line 28 of CyclicResets.lean. An earlier setup attempt failed because the cache required the origin remote. It made no mathematical finding.

| Declaration in namespace CyclicResets | What it checks |
|---|---|
| [reset_unique](CyclicResets.lean) | For any sequence of nonexpansive real maps, a strictly resetting closed orbit rules out any other starting value for a closed orbit. |
| [safe_iff](CyclicResets.lean) | A nonnegative periodic solution of the original recurrence exists exactly when some clipped closed orbit never resets strictly. |
| [ar_dichotomy](CyclicResets.lean) | For each real word of positive length m+1 and every t in [0,1], absence of a nonnegative periodic solution is equivalent to existence of a unique strictly resetting closed orbit. Existence of a clipped orbit follows by the intermediate value theorem. |
| [renewal_coefficient](Renewal.lean) | Given formal series P and U over the reals with ((1-X)P)U=1, the coefficient of degree n of P'((1-X)U) plus the marked gap convolution is 1. In the application P(0)=1 and the degree n corresponds to cycle length n+1. |

**OPEN formal bridge.** See the [distinguished-edge proof](../../proofs/003-probability/cycles.md). The coefficient identity assumes the renewal relation. No Lean theorem here constructs the circular partition, proves independence of blocks under a product measure, normalizes the tail law, or identifies a compound Poisson law. These propositions remain outside the checked declarations. No formalization of B or C is claimed.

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
