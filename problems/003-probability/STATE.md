# State · 003 · 13 December 2026

**Priority OPEN.** Literature review has identified related results and overlapping ingredients. No human or journal acceptance has been recorded. No full conjecture has been formalized in this project.

| Scope | Evidence and limitation |
|---|---|
| A. Normalized persistence tails for coefficient in $[-1,0)$ | **AI-REVIEWED** [candidate proof](../../proofs/003-probability/Cyclic_resets.tex), including innovations with atoms. There is no normalized law for $p_n\equiv1$. The distinguished-edge count is covered by Manning’s formula once circularity is proved. [Two-block argument and conditional mixed-law decomposition](../../research/003-probability/circular_codes.md) **AI-REVIEWED**. Lean checks the deterministic partition and conditional normalization. Product-measure and compound Poisson steps remain open in Lean. [Comparison](../../research/003-probability/ar_review.md). |
| A. Auxiliary checks | **AI-REVIEWED** counterexample to submultiplicativity in Remark 1(b) of the cited preprint. The existence of a persistence exponent does not follow from the proposed repair alone. **UNVERIFIED** [alternative argument](../../proofs/003-probability/finite_rank.md) and atom corrections outside the contraction range. |
| B. Independent Brownian coordinates | **AI-REVIEWED** [strict bounds](../../proofs/003-probability/martingale/proof.md), the argument for the author's manuscript Conjecture 5.7 and the [uniform estimate](../../proofs/003-probability/martingale/asymptotic.md). **OPEN** exact independent planar constant. Separate the already derivable asymptotic of the critical root from the upper estimate for arbitrary stopping times. |
| B. Co-adapted coordinates | **AI-REVIEWED** [planar candidate](../../proofs/003-probability/martingale/coadapted.md) over all couplings. No equality claim for all fixed couplings. **UNVERIFIED** [discrete transfer](../../research/003-probability/mart_review.md). |
| C. Strict one-sided Rademacher tail at $\sqrt{2}$ | **OPEN** overall. **AI-REVIEWED** [initial restricted range](../../proofs/003-probability/rademacher.md). **UNVERIFIED** [two improvements](../../research/003-probability/rad_review.md), with rational threshold tests. |

[Verification scope](../../verification/003-probability/README.md) · [Contributor record](../../research/003-probability/PROVENANCE.md) · [Next work](HANDOFF.md)
