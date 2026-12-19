# Replay record · 003

## Lean 4

**Current scope.** See [feasible starts](#feasible-starts--19-december-2026), [explicit forcing probabilities](#explicit-forcing-probabilities--18-december-2026), [prefix and normalized rate](#prefix-and-normalized-rate--17-december-2026), [total variation](#total-variation--16-december-2026), [compound Poisson masses and PGF](#compound-poisson-masses-and-pgf) and [convolution roots](#probability-and-convolution-roots).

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

**FORMALIZED** for the statements below, 13 December 2026. [Fixed source revision](https://github.com/huyueyang095-lab/-AI-Mathematical-Research/commit/8d1b486aa1259fb53256c1f25df2e7ec793069e9) · [Clean replay](https://github.com/huyueyang095-lab/-AI-Mathematical-Research/actions/runs/49109539048/job/151065889864) · [Output excerpt](lean-excerpt.txt). The unchanged supporting files and five additional Lean modules run in dependency order. At that revision the script checks 49 named axiom lists, including 39 additional checks. Each reports only `propext`, `Classical.choice` and `Quot.sound`. The old style warning in CyclicResets.lean is non-fatal.

#### Statement audit

Let $Z_i$ denote the **innovations** in the Lean theorem, indexed from zero. On an arbitrary probability space they are individually measurable, mutually independent (`iIndepFun`) and have the same pushforward law as $Z_0$. No continuity, density or moment assumption is made. For $0<t\le1$ the unclipped path is $Y_0=0$, $Y_{i+1}=Z_i-tY_i$. Put $p_n=\Pr(Y_1,\ldots,Y_n\ge0)$ and $P=\sum_{n\ge0}p_nz^n$.

- [ar_periodic_coefficient](Persistence.lean) gives $[z^n](P'P^{-1})=\Pr(E_{n+1})$ even at $t=0$, without requiring summability. Here [Safe](CyclicResets.lean) quantifies over nonnegative solutions of the original recurrence with equal endpoints. This is the formal logarithmic derivative version of the coefficient identity. `measurableSet_not_safe` checks the complement by a finite partition.
- [ar_normalized_tail_id](Divisibility.lean) assumes $0<t\le1$ and $\exists n,\ p_n<1$. It proves summability, positive total mass and `HasProbabilityRoots` for $p_n/\sum_i p_i$. Both the target and each root have nonnegative masses summing to one. For each integer $r\ge1$, [HasProbabilityRoots.convolution](Divisibility.lean) unpacks the conclusion as an ordinary $r$-fold convolution of one probability mass function on the naturals. This checks infinite divisibility in the discrete mass formulation. It concerns the normalized survival sequence, distinct from the first-failure distribution.
- The 13 December build stops at summability of the jump intensities on the compound Poisson route. See the 14 December extension below. No formal check of the mixed decomposition, expanding signs, nonlinear extension, B or C is claimed. Human review and priority remain open.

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

Lean and mathlib are pinned above. CyclicResets, Normalization and Renewal import Mathlib. ResetEvents and ResetSum each import CyclicResets. Persistence imports ResetEvents, Renewal and ResetSum. Forcing imports Persistence and Normalization. Divisibility imports Forcing. The replay makes fresh object files in a temporary directory, prints the main signatures and expands the definition of `HasProbabilityRoots`. It does not use a precompiled project theorem.

### Compound Poisson masses and PGF

**FORMALIZED** · 14 December 2026 · [Exact source](https://github.com/huyueyang095-lab/-AI-Mathematical-Research/commit/c0a0697623a6d98aebac00b43d998cedcde241c6) · [Local replay output](compound-replay.txt) · [Compound.lean](Compound.lean). The only new import is Divisibility, with its dependencies above. The same pinned Lean binary (SHA-256 checked), mathlib commit and cache were used. Ran the module loop from replay.sh with a fresh object directory for all nine project modules. The log removes the local checkout prefix. All 53 requested axiom lists contain exactly propext, Classical.choice and Quot.sound. The style warning at CyclicResets.lean:28 persists. This run used the local toolchain, with no new CI result claimed.

Under the iid hypotheses above, $0<t\le1$ and some $p_n<1$, put $j_0=0$, $j_n=\Pr(E_n)/n$ for $n>0$, $L=\sum j_n$, $q_n=p_n/\sum p_i$. The quantifier in Safe counts a feasible word once even when the path is nonunique.

- **exponential_coeff** proves $[z^n]P=\sum_{k\ge0}[z^n]J^k/k!$ by strong induction on $n$, using $P(0)=1$, $J(0)=0$ and $P'=J'P$. **exponential_mass** uses nonnegativity and summability to exchange the two sums.
- **ar_compound_poisson** instantiates $J$ with jumpMass. It proves $j_n\ge0$, summability of both sequences $j,p$, $\sum p_i=e^L$ and the convergent mass formula $q_n=e^{-L}\sum_{k\ge0}j^{*k}(n)/k!$. The zeroth convolution is unit mass at zero. This also handles $L=0$.
- **ar_compound_pgf** gives summability of the exponent series and
  $\sum_{n\ge0}q_nz^n=\exp\left(\sum_{n\ge0}j_n(z^n-1)\right)\qquad(z\in\mathbb C,\ |z|\le1).$
  The proof dominates the complex double series by the nonnegative mass series, then sums each convolution by the Cauchy product. An independent AI checked the signatures against the raw path, indexing, ties, normalization and boundary hypotheses.

The conversion from nonnegative log coefficients to compound Poisson masses and a PGF is standard. The AR input is the identification of those coefficients. Constructing independent Poisson variables on a common space is outside these declarations. None of the expanding, mixed-factor or nonlinear extensions is claimed as formalized.

### Truncation · 15 December 2026

**FORMALIZED** [ar_truncation](Truncation.lean) imports Compound and its dependencies listed above. [Local replay](truncation-replay.txt) at the revision containing this file, from a fresh object directory with the pinned compiler, mathlib and cache. The module loop of replay.sh checked ten files and 54 named axiom lists. Only propext, Classical.choice and Quot.sound appeared. Local path prefix removed. The previous style warning persists. No CI or human validation claimed.

For the same iid raw survival law with $0<t\le1$ and some $p_n<1$, put $S=\sum p_i$. There exist $B\ge1$ and $0\le r<1$ such that for every $k\ge0$, $p_{i+kB}\le r^k p_i$ for all $i\ge0$. Hence
$$
 \sum_{n\ge kB}p_n/S\le r^k,\qquad
 \sum_{n\ge kB} j_n\le S-\sum_{i<kB}p_i\le r^k S.
$$
The second bound uses $j_0=0$ and $j_n\le p_n$. These are inclusive tails. The parameters are existential. The next module uses this intensity estimate.

### Total variation · 16 December 2026

**FORMALIZED** [Variation.lean](Variation.lean) imports Truncation and its dependencies above. [Local replay](variation-replay.txt) at the revision containing this module. The compiler checksum and mathlib revision are pinned in replay.sh. Git transport failed during setup, so this run used source archives at the pinned revisions, verified the mathlib Git tree, and populated the cache using the mathlib cache functions. With a fresh project object directory the module loop of replay.sh compiled all eleven files and checked 57 named axiom lists. The path-normalized first ten modules matched the previous log byte for byte. Only propext, Classical.choice and Quot.sound appeared. The existing style warning at CyclicResets.lean:28 persists. This is a local check, with no new CI or human validation claimed.

For the same iid assumptions, $0<t\le1$ and some $p_n<1$, put $Q_n=p_n/S$. For any natural cutoff $N$, retain $u_i=j_i\mathbf1_{\{i<N\}}$, with omitted intensity $D=\sum_{i\ge N}j_i$. Define $C_u(n)=e^{-\sum_i u_i}\sum_{h\ge0}u^{*h}(n)/h!$.

- **cp_distribution** checks nonnegativity, mass one and convergence of the defining series for any nonnegative summable intensity on the naturals. It sums the convolution powers first over the state and then over the count.
- **ar_variation** checks these mass properties for the retained law, summability of absolute errors and
  $\tfrac12\sum_n|Q_n-C_u(n)|\le 1-e^{-D}\le D$.
  Indeed $Q_n\ge e^{-D}C_u(n)$ by monotonicity of convolution powers. Subtract this common lower bound from both distributions and add the two remaining masses.
- **ar_variation_rate** combines this with ar_truncation. There exist $B\ge1$ and $0\le r<1$ such that at every $N=kB$ the same total variation distance is at most $S-\sum_{i<N}p_i\le r^kS$.

The cutoff limits individual jump sizes. The sum of retained jumps need not lie below the cutoff. At $N=0,1$ the retained law is unit mass at zero, and $k=0$ is included even for $r=0$. The block parameters remain existential.

### Prefix and normalized rate · 17 December 2026

**FORMALIZED** [Prefix.lean](Prefix.lean) imports Variation and the dependencies listed above. [Local replay](prefix-replay.txt) at the revision containing this module. The same pinned Lean checksum, mathlib commit and dependency manifest were used. Setup used source archives with revision checks, a verified mathlib tree, local Lake package overrides, and mathlib cache functions. The module loop of replay.sh compiled twelve modules in a fresh project object directory. The path-normalized output through Variation matched the previous eleven-module log byte for byte. All 60 requested axiom reports give only propext, Classical.choice and Quot.sound. The previous style warning in CyclicResets persists. This is a local replay.

With the same iid assumptions and $0<t\le1$, write $p_n$ for raw survival, $j_i$ for the periodic jump intensities, $S=\sum p_i$, $Q_n=p_n/S$. The last two declarations require some $p_n<1$.

- **ar_prefix_recursion** gives $(n+1)p_{n+1}=\sum_{i=0}^n(i+1)j_{i+1}p_{n-i}$ even without nondegeneracy. This is the standard coefficient recursion obtained by multiplying the logarithmic derivative by the survival series.
- **ar_prefix_certificate** takes any $N\ge0$. Keep $u_i=j_i$ for $i<N$ and zero otherwise. Put $D=\sum_{i\ge N}j_i$. It checks
  $C_u(n)=p_n\exp(-\sum_{i<N}j_i)$ for $n<N$, and
  $\tfrac12\sum_n|Q_n-C_u(n)|\le 1-e^{-D}\le\sum_{n\ge N}Q_n$.
  Indeed, for $n<N$ each convolution power uses only indices below $N$, so $Q_n=e^{-D}C_u(n)$. Summing on this prefix gives the second inequality. The first is ar_variation.
- **ar_normalized_rate** consequently gives total variation at most $r^k$ for $N=kB$ with the common existential block parameters, removing the previous factor $S$. At $N=0$ the prefix is empty. At $N=1$ the retained law is concentrated at zero and the tail inequality is exact.

Given the first $N-1$ positive intensities, the first two statements determine the retained masses below $N$ by finite sums and an exponential, starting at $p_0=1$. The Lean statements certify identities over the reals. They supply neither a numerical oracle for cycle probabilities nor an algorithm for finding block parameters.

### Explicit forcing probabilities · 18 December 2026

**FORMALIZED** [Forcing.lean](Forcing.lean) and [Certified.lean](Certified.lean) with [thirteen-module replay](certified-replay.txt) at the revision containing the latter file. Forcing imports Persistence and Normalization. Certified imports Prefix, with transitive dependencies as in the replay loop. Same pinned Linux Lean release, mathlib and manifest as above. The twelve-module baseline matched the previous prefix log byte for byte after path normalization. Setup used source archives checked against their PAX revisions, Lake package overrides, ProofWidgets v0.0.74 and the mathlib download and unpack functions. A fresh project object directory was used to compile all thirteen modules with the replay.sh loop. All 65 distinct axiom queries returned exactly propext, Classical.choice and Quot.sound. The pre-existing tactic-style warning in CyclicResets remains. This was a local run.

The iid hypotheses are independence, measurability and equality of pushforward measures. For $0<t\le1$ let $p_n$ be survival from zero, $S=\sum p_i$ and $j_i$ the periodic jump intensities. Given a measurable cylinder $A$ depending on the first $B$ letters that forces a **strict** reset from every nonnegative start, and $0<d\le\Pr(A)$, the bound is
$
 0<S<\infty,\qquad
 \frac12\sum_n\left|\frac{p_n}{S}-C_u(n)\right|\le (1-d)^k,\qquad
 u_i=j_i{\bf1}_{i<kB},\quad k\ge0 .
$

- **ar_cylinder_step** gives $p_{B+n}\le(1-\Pr(A))p_n$ with no positivity assumption on the event mass. The previous existential lemma follows by specialization. **ar_certified_rate** derives nondegeneracy at $B$, iterates the step, then applies the prefix estimate.
- **forceSet_mass** calculates the alternating event probability. **ar_alternating_rate** takes $B=1+2m$, $L<m(tH-L)$ and $0<d\le l(hl)^m$ with $l=\Pr(X\le L)$ and $h=\Pr(X\ge H)$. Equality at either letter cut is allowed. Equality in the bound on $L$ would fail to certify strict failure.
- **ar_negative_rate** takes $B=1$ and $0<d\le\Pr(X<0)$. For $d=1$ the bound is zero at every positive $k$ and one at $k=0$.

For example, for equally likely letters $0,1$ at $t=1$, use $L=0,H=1,m=1,d=1/8$. The omitted jumps start at $3k$ and total variation is at most $(7/8)^k$. This substitution illustrates the general theorem. The five Lean declarations do not select optimal thresholds or compute probabilities from distribution data. They concern the contracting range only.

### Feasible starts · 19 December 2026

**FORMALIZED** word-level part of [the rate argument](../../research/003-probability/rate.md) at the revision containing [Endpoints.lean](Endpoints.lean) and [the fourteen-module transcript](endpoints-replay.txt). Endpoints imports Divisibility, hence Forcing, Persistence, Normalization, ResetEvents, ResetSum, Renewal, CyclicResets and Mathlib. The parameter here is any $t>0$. No distribution assumptions enter.

- **fromStart_step** checks the free-start affine formula against the recurrence (letter index zero updates state zero to state one). **ar_endpoint_partition** identifies a unique earliest zero label of the prescribed parity for a feasible word. The initial state is included in the inequalities. The hypothesis $b<2,\ b\le n$ permits only parity zero for an empty word.
- **ar_contact_split** characterizes each label $k\le n$ by the weak suffix of length $n-k$ and reversed reciprocal prefix of length $k$, both from zero, with strictness only at positive even reverse distances. **ar_free_split** combines the statements. Uniqueness concerns the label within one parity. Both parities can use the same feasible start.
- **AI-REVIEWED** only for the subsequent probability identities, comparison of generating series, limit theorem and uniform counterexample. These statements have no Lean declaration in this replay.

Local Linux replay used the pinned Lean release and mathlib revision above. Setup used source archives with PAX revision checks for mathlib and its eight manifest dependencies, Lake path overrides, ProofWidgets v0.0.74 and mathlib cache download and unpack functions. The original thirteen modules were compiled in order in a fresh project object directory. Their path-normalized output matched [the previous log](certified-replay.txt) byte for byte. The same loop then checked Endpoints against those objects. All 69 named axiom reports gave exactly propext, Classical.choice and Quot.sound. The line 28 style warning persists. No uncompiled Lean source remains in this directory.

## Finite checks

**Finite evidence** with Python 3.12.16 and the standard library, run from the project root without optimization. These checks do not replace the proofs.

~~~sh
python3 experiments/003-probability/check_endpoints.py | diff -u verification/003-probability/endpoints.txt -
python3 experiments/003-probability/check_transport.py | diff -u verification/003-probability/transport.txt -
python3 experiments/003-probability/check_oscillation.py | diff -u verification/003-probability/oscillation.txt -
python3 experiments/003-probability/check_realization.py | diff -u verification/003-probability/realization.txt -
python3 experiments/003-probability/check_spectrum.py | diff -u verification/003-probability/spectrum.txt -
python3 experiments/003-probability/check_cycles.py | diff -u verification/003-probability/cycles.txt -
python3 experiments/003-probability/check_bounds.py | diff -u verification/003-probability/bounds.txt -
python3 experiments/003-probability/check_rademacher.py
python3 experiments/003-probability/check_atomic_threshold.py | diff -u verification/003-probability/atomic-threshold.txt -
python3 experiments/003-probability/check_germs.py
~~~

- [Log-concave bounds](../../research/003-probability/transport.md) checks nine polynomial density and drift pairs through order 12 against exact enclosures from iterates 19 and 20. [Output](transport.txt).
- [Oscillation](../../research/003-probability/oscillation.md) checks the finite positive runs at $t=4$, the atomic log coefficients through degree 256 and the interval estimates at six contraction parameters.
- [Realization](../../research/003-probability/realization.md) tests a rational squared spectrum with two separated negative orders and the [uniform square tail estimate](../../research/003-probability/spectrum.md) on 2,421 cases including the zero vector.
- [A](../../experiments/003-probability/check_cycles.py) checks 42,612 words across 11 weighted laws, 74 law/length pairs. Eight three-symbol laws use lengths 1 through 7 and three four-symbol laws use 1 through 6. The script compares a coefficient recurrence with an affine feasibility calculation. Numerators are scaled by the total symbol weight raised to the word length. Some samples concern the extended formula outside the main theorem.
- [B](../../experiments/003-probability/check_bounds.py) bounds both roots in dimension two by rational truncation with a geometric remainder. Printed differences and the bounds involving exponentials use floating point for illustration.
- [C](../../experiments/003-probability/check_rademacher.py) verifies the new threshold table and six-coordinate inequalities with rational arithmetic conditional on the cited probability comparisons. It prints a pass message once all assertions succeed.
- [Thresholds](../../experiments/003-probability/check_atomic_threshold.py) uses scaled integer survival masses and exact rational bisection. The [witnesses](atomic-threshold.txt) on $0,1,3$ at $t=2$ have their first negative coefficient at each even degree 4 through 32. For all nonnegative integer weights totaling eight on $-1,0,1,2,3,4$ at $t=3/2,2,5/2$, the second-order identity agrees in 3,861 cases (3,274 negative, 108 zero, 479 positive).
- [Germs](../../experiments/003-probability/check_germs.py) uses the uniform alphabet $-1,0,1,2$ and $t=1/2,1,3/2,2$. Each parameter prints 5,460 words passed for lengths 1 through 6. The open-domain trace, closed solutions, alternating cuts, renewal and logarithmic recurrences are compared in exact arithmetic. The first test implementation omitted the positive singleton term in its expanding reference value and failed on $(0,0)$ at $t=3/2$. The reference now computes both parity zeros from the closed solution independently of the open trace. See [derivations](../../research/003-probability/expanding.md).


[Endpoint test](../../experiments/003-probability/check_endpoints.py) · [output](endpoints.txt). For each $t=1/2,1,2$ enumerate every length 0 through 7 over $(-1,0,1,2)$ with weights $(1,2,3,1)/7$. Compare both earliest endpoint labels against all reversed-prefix cuts, including singleton intervals. Check the two parity products, the quotient after clearing its denominator, both block inequalities and, for $t\le1$, the odd-degree comparison. Entry $n$ in each printed array is the numerator over $7^n$. Counts of words and singletons are unweighted.
