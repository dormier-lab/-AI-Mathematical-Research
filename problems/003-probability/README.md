# 003 · Probability research

**AI-REVIEWED candidates.** This archive makes no claim to priority, peer review or a resolution accepted by the mathematical community. See the [seven-round review](REVIEW.md), [current evidence](STATE.md), [replay and limits](../../verification/003-probability/README.md) and [handoff](HANDOFF.md).

## A. Persistence tails

[Donnart and Simon](https://arxiv.org/abs/2604.05670v1) ask whether the normalized survival sequence of an autoregressive chain with coefficient in $[-1,0)$ is infinitely divisible. The proposed argument writes the jump intensities as probabilities of solving a finite cyclic recurrence divided by its length. It allows ties. The random variable is the **normalized tail law**, not the time of first failure.

- **FORMALIZED** for the logarithmic derivative, normalization and infinite divisibility via probability convolution roots. [Exact statements and limits](../../verification/003-probability/README.md). The [14 December extension](https://github.com/huyueyang095-lab/-AI-Mathematical-Research/commit/c0a0697623a6d98aebac00b43d998cedcde241c6) checks compound Poisson masses and the complex PGF on the closed unit disc.
- [Persistence rate, feasible starts and a counterexample to the zero-start infimum](../../research/003-probability/rate.md)
- [Ruelle’s Theorem A as an antecedent, boundary terms and a three-point threshold](../../research/003-probability/expanding.md)
- [Short argument and alternative counting formula](../../proofs/003-probability/cycles.md)
- [Three-page LaTeX source with references](../../proofs/003-probability/Cyclic_resets.tex)
- [Finite-rank proof and atom corrections, in Chinese](../../proofs/003-probability/finite_rank.md)
- [Independent AI review and comparison with renewal, loop and reflected-process literature](../../research/003-probability/ar_review.md)

## B. Stopped Brownian coordinates

[Harvey, Liaw and Portella](https://doi.org/10.1016/j.spa.2025.104575) study the expected maximum absolute coordinate at a stopping time relative to the expected square root of that time. The distinction between fixed independent Brownian coordinates and a supremum over co-adapted couplings matters even in dimension two.

- [Strict bounds and the asymmetric heat inequality](../../proofs/003-probability/martingale/proof.md)
- [Planar co-adapted switching construction](../../proofs/003-probability/martingale/coadapted.md) and [extensions](../../proofs/003-probability/martingale/extensions.md)
- [Second-order asymptotics for independent coordinates](../../proofs/003-probability/martingale/asymptotic.md)
- [Independent AI review, source comparison and a discrete conjectural corollary](../../research/003-probability/mart_review.md)

## C. Rademacher tails

**OPEN.** The [Hollom–Portier strict endpoint](https://arxiv.org/pdf/2306.07811#page=23) is unresolved in this archive. See the [initial partial result](../../proofs/003-probability/rademacher.md) and the [review with two proposed extensions](../../research/003-probability/rad_review.md).

## Attribution

The human maintainer initiated and directed this research programme and authorized the archive. AI workers generated the mathematical arguments, checks and text. [Roles, verification and search limits](../../research/003-probability/PROVENANCE.md) identify what was reviewed.
