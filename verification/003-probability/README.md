# Replay record · 003

## Lean 4

**Current scope.** See the [probability and convolution-root checks](#probability-and-convolution-roots) below.

**Original four supporting checks.** [Successful GitHub Actions job](https://github.com/huyueyang095-lab/-AI-Mathematical-Research/actions/runs/49045964225/job/150863337224) at [1df7a41](https://github.com/huyueyang095-lab/-AI-Mathematical-Research/commit/1df7a41c5c7a8fb242786e04acffd4be29abbbb3). [Log excerpt](lean-excerpt.txt). The experimental workflow is isolated on research/003-lean-check. No workflow is needed to replay on a Linux x86-64 machine with curl, git, tar and zstd.

~~~sh
bash verification/003-probability/replay.sh
~~~

Lean 4.24.0, mathlib4 revision f897ebcf72cd16f89ab4577d0c826cd14afaafc7 and its committed dependency manifest. The original three modules import Mathlib only. The script downloads the pinned Lean release, checks its SHA-256, fetches mathlib and its cache, runs each module directly, and prints the axiom lists. All four report propext, Classical.choice and Quot.sound. No sorryAx was reported. There was a non-fatal tactic-style warning at line 28 of CyclicResets.lean. An earlier setup attempt failed because the cache required the origin remote. It made no mathematical finding.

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

### Probability and convolution roots

**FORMALIZED** for the statements below, 13 December 2026. [Fixed source revision](https://github.com/huyueyang095-lab/-AI-Mathematical-Research/commit/8d1b486aa1259fb53256c1f25df2e7ec793069e9) · [Clean replay](https://github.com/huyueyang095-lab/-AI-Mathematical-Research/actions/runs/49109539048/job/151065889864) · [Output excerpt](lean-excerpt.txt). The unchanged supporting files and five additional Lean modules run in dependency order. The script checks 49 named axiom lists, including 39 additional checks. Each reports only `propext`, `Classical.choice` and `Quot.sound`. The old style warning in CyclicResets.lean is non-fatal.

#### Statement audit

Let $Z_i$ denote the **innovations** in the Lean theorem, indexed from zero. On an arbitrary probability space they are individually measurable, mutually independent (`iIndepFun`) and have the same pushforward law as $Z_0$. No continuity, density or moment assumption is made. For $0<t\le1$ the unclipped path is $Y_0=0$, $Y_{i+1}=Z_i-tY_i$. Put $p_n=\Pr(Y_1,\ldots,Y_n\ge0)$ and $P=\sum_{n\ge0}p_nz^n$.

- [ar_periodic_coefficient](Persistence.lean) gives $[z^n](P'P^{-1})=\Pr(E_{n+1})$ even at $t=0$, without requiring summability. Here [Safe](CyclicResets.lean) quantifies over nonnegative solutions of the original recurrence with equal endpoints. This is the formal logarithmic derivative version of the coefficient identity. `measurableSet_not_safe` checks the complement by a finite partition.
- [ar_normalized_tail_id](Divisibility.lean) assumes $0<t\le1$ and $\exists n,\ p_n<1$. It proves summability, positive total mass and `HasProbabilityRoots` for $p_n/\sum_i p_i$. Both the target and each root have nonnegative masses summing to one. For each integer $r\ge1$, [HasProbabilityRoots.convolution](Divisibility.lean) unpacks the conclusion as an ordinary $r$-fold convolution of one probability mass function on the naturals. This checks infinite divisibility in the discrete mass formulation. It concerns the normalized survival sequence, distinct from the first-failure distribution.
- **OPEN in Lean** for the full compound Poisson representation, including its analytic generating function on the closed unit disc. The summability of the proposed jump intensities is checked. No formal check of the mixed decomposition, expanding signs, nonlinear extension, B or C is claimed. Human review and priority remain open.

#### Reading the proof

| Step | Evidence | What to check |
|---|---|---|
| Survival | [Divisibility](Divisibility.lean), `surviveSet_iff_raw`, `rawTail_eq_persist` | First strict failure agrees before and after clipping. Zeros survive. |
| Cyclic paths | [CyclicResets](CyclicResets.lean) | A clipped path exists and a strictly resetting cycle excludes any other cycle. Multiple surviving cycles are allowed. |
| Probability | [ResetEvents](ResetEvents.lean), [Persistence](Persistence.lean) | Measurability and finite-coordinate dependence, disjoint ordered blocks under the iid law, a wrap crossing the endpoint, empty middle allowed. |
| Counting | [ResetSum](ResetSum.lean) | Summing a disjoint union by the two extreme labels gives $k+1$ offsets for a wrap of length $k+1$. See [Manning attribution](../../research/003-probability/circular_codes.md). |
| Renewal | [Persistence](Persistence.lean), [Renewal](Renewal.lean) | First hit at index $k$ has mass $p_k-p_{k+1}$. The first-hit recurrence supplies the inverse-series hypothesis used in the original algebraic lemma. |
| Normalization | [Forcing](Forcing.lean), [Normalization](Normalization.lean) | Nondegeneracy gives a negative input or a strict adjacent drop of positive probability. Independent forcing blocks imply $p_{B+n}\le r p_n$ for some $B>0$, $0\le r<1$. |
| Divisibility | [Divisibility](Divisibility.lean) | For $A=P'/P$, construct $R$ with $R(0)=1$ and $R'=AR/r$. Its coefficients are nonnegative by recursion. Uniqueness for the differential equation gives $R^r=P$. Since $R(0)=1$, each coefficient of $R$ is bounded by the corresponding coefficient of $P$. The Cauchy product gives the total mass identity, so normalizing $R$ gives the required root. |

The last step is a direct proof of the convolution-root conclusion. The [paper argument](../../proofs/003-probability/cycles.md) uses the compound Poisson route. Separately, taking the $(n,0)$ summand in $[z^n](AP)$ gives $\Pr(E_{n+1})/(n+1)\le p_{n+1}$, checked by `ar_intensity_le_persist` and `ar_intensity_summable`.

#### Dependencies

Lean and mathlib are pinned above. CyclicResets, Normalization and Renewal import Mathlib. ResetEvents and ResetSum each import CyclicResets. Persistence imports ResetEvents, Renewal and ResetSum. Forcing imports Persistence and Normalization. Divisibility imports Forcing. The replay makes fresh object files in a temporary directory, prints the two main signatures and expands the definition of `HasProbabilityRoots`. It does not use a precompiled project theorem.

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
