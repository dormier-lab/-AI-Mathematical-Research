# 003 · Research and verification record

13 December 2026. Starting repository revision 3a2108eaf8652a85d3a4cba868fbec9f2ce7dfb1. Mathematical sources and their limitations are listed in each review. File links in this record refer to the revision containing the record.

The human maintainer initiated the study, set field preferences and review expectations, and authorized repository archiving. No human proof, independent human validation, author agreement or priority certification is recorded.

| Work event | Contributor role | Evidence |
|---|---|---|
| A, initial search and proof | AI process researcher | Located the conjecture. Developed the operator approach, the [finite-rank argument](../../proofs/003-probability/finite_rank.md) and [finite checks](../../experiments/003-probability/check_cycles.py). |
| A, pathwise proof | Coordinating AI and AI process referee | The coordinator derived the common-word reset argument. The referee checked ties, normalization, clipping and the expanding case and supplied the crossing proof. [Draft](../../proofs/003-probability/Cyclic_resets.tex). |
| B, initial results | AI martingale researcher | Proposed the [strict bounds and sub-Gaussian characterization](../../proofs/003-probability/martingale/proof.md) and [replay](../../experiments/003-probability/check_bounds.py). |
| B, subsequent results | Coordinating AI and AI martingale referee | The coordinator derived the [independent asymptotic estimate](../../proofs/003-probability/martingale/asymptotic.md). The referee audited the bounds and developed the [planar construction](../../proofs/003-probability/martingale/coadapted.md) and its extensions. |
| C, initial partial result | AI probability inequalities researcher | [Three-coordinate argument](../../proofs/003-probability/rademacher.md). |
| Second review | Three separate AI reviewers | [A](ar_review.md), [B](mart_review.md), [C](rad_review.md). The discrete corollary in B and improved thresholds in C originated during this review. A new calculation in a review still requires its own independent check. |
| Archive and verification | Coordinating AI | Rechecked sources, wrote the marked-edge variant, Lean modules and [rational threshold checks](../../experiments/003-probability/check_rademacher.py), and replayed the finite checks. |

The AI platform was ChatGPT Work. Exact model snapshots and effort settings were not independently attested. Separate roles do not establish model diversity. This record summarizes the work and is not a substitute for public model-event attestations. No claim is made about undisclosed work by other researchers.

## 003 A · Lean extension, 13 December 2026

[Replayed code](../../verification/003-probability/README.md) at 8d1b486aa1259fb53256c1f25df2e7ec793069e9. The coordinating AI integrated and checked the proofs, connected the extreme events and first-hit renewal to the logarithmic derivative, derived the uniform probability bound, normalized the roots and checked their convolution interpretation. The six roles below reported to the coordinator. For each, the invocation requested `gpt-6.3-astra` with `persistent` reasoning. This records the requested configuration only. No independent attestation of the serving model, effort or public work-event ID is available. The coordinator's exact model and effort are unattested.

| AI role | Contribution |
|---|---|
| Event and series proofs | Cylinder measurability and dependence, wrap indexing, inverse identity and the formal differential equation for roots. |
| Independence | Product laws on ordered finite blocks and agreement of unclipped and clipped survival events. |
| Pathwise forcing | Negative and alternating blocks, survival under adjacent comparisons, and the probabilistic failure dichotomy. |
| Finite sums | Extreme-label disjoint sums and summability and mass of a power-series root. |
| Probability of forcing | Positive rationally separated levels and positive measure of the forcing cylinder. |
| Statement review and intensity estimate | Compared definitions and hypotheses with the intended raw law and reviewed the proposed convolution formulation. Supplied the coefficient estimate for total jump intensity. |

This was a source-informed AI review of the statement and proof strategy. It did not constitute an independent reconstruction of all Lean proofs. The human review status is unchanged.

## 14 December 2026 · round 2

Baseline 326fbe6ef60405af7f6fd492938be698b7540269. The coordinating AI integrated and checked the [mathematical note](expanding.md), deduced the uniform mass guarantee, wrote the [germ checks](../../experiments/003-probability/check_germs.py), proved the [Lean extension](../../verification/003-probability/Compound.lean) and ran the [replay](../../verification/003-probability/compound-replay.txt). Each worker below reported to the coordinator. Exact model snapshots and effort settings for all these AI roles are unattested. No public model event or human validation is claimed.

| AI role | Contribution |
|---|---|
| Atomic examples | Derived the fixed-support family, delayed first obstruction and finite-horizon smoothing. |
| Independent atomic review | Audited the survival language and sign thresholds in [§3](expanding.md). |
| Prior-art search | Located Ruelle's Theorem A and derived the germ reduction, parity correction and reciprocal bridge identity in [§§1–2](expanding.md). |
| Independent determinant review | Checked the two rows, resonance and parity parsing directly against Ruelle pp. 64–66. |
| Threshold replay | Wrote and tested the [integer and rational verifier](../../experiments/003-probability/check_atomic_threshold.py). |
| Lean statement review | Compared both new AR declarations with the intended survival law, including ties and zero intensity. |
| Independent final mathematical review | Audited the reciprocal correction and §3, including the zero-positive-mass exception and smoothing. |

Earlier independent AI feedback prompted the strict-band and atom-at-zero checks, and clarification of the scope of the odd signs and prior counting formula. The coordinator reran the [3,861 cases](../../verification/003-probability/atomic-threshold.txt). Two details for reading the [earlier argument](circular_codes.md) are worth retaining. Before the first strict failure the clipped and raw paths agree by induction, including at ties. The failure update itself sends the clipped path to zero, so it belongs to the ending block. The index set in the mixed product is at most countable and depends on $t$ through feasibility. No assertion of a finite or parameter-independent product is intended.

## 15 December 2026 · round 3

Baseline d4c8d566ca22fffd38abe8daca538264e9baa77e. The coordinating AI checked the source statements, derived the finite spectral criterion via periodic integration, the no-loss estimate and isolated-order construction, integrated [the direct determinant proof](spectrum.md), and wrote the [rational checks](../../experiments/003-probability/check_spectrum.py), [Lean truncation proof](../../verification/003-probability/Truncation.lean) and [fresh replay](../../verification/003-probability/truncation-replay.txt). Model snapshots and effort levels for all roles are unattested. No public model event, human review or priority claim.

- A separate mathematical AI reporting to the coordinator derived the direct survival-kernel determinant proof, supplied explicit cutoffs, spectral approximation and the missing-jump corollary, audited the isolated-order and no-loss arguments and checked [the two products](expanding.md) including the first-branch conjugacy. The coordinator checked matrix entries and cutoffs independently and tested them against the probability recursion.
- A separate verification AI reporting to the coordinator recovered the pinned toolchain and dependencies, replayed the nine baseline modules, and independently compiled and checked the statement and axioms of ar_truncation. The first dependency setup failed on the ProofWidgets release download. Retrying with the pinned release available enabled the mathlib cache and both checks.
- Prior independent AI review motivated the revised attribution, the distinction between endpoint and weak bridge terms, and the precise sign corollary. The strict-reset proof uses equality of raw and clipped paths up to the update preceding the first strict failure. That update of failure completes the block, giving probability $p_{k-1}-p_k$. Empirical approximation is optional for the reset proof and is used in the determinant argument. The mixed necklace family is at most countable and depends on the parameter.

## 16 December 2026 · round 4

Baseline [2a58122](https://github.com/huyueyang095-lab/-AI-Mathematical-Research/commit/2a58122f4d2b3fc16dbb2727756e9f105b9c8df5). The coordinating AI checked the source question, the single-rate formula and Ruelle's endpoint convention, conducted the [literature comparison](realization.md), derived the inverse scaling and a sign construction, integrated the proofs, wrote the [finite checks](../../experiments/003-probability/check_realization.py) and [total variation proof](../../verification/003-probability/Variation.lean), then ran the [eleven-module replay](../../verification/003-probability/variation-replay.txt). All four additional AI roles below reported to the coordinator. Model snapshots and effort settings are unattested throughout. No public work event, human review or priority confirmation is claimed.

- Spectral review checked the trace and inverse arguments and supplied the compact-operator proof of simplicity in [§1](realization.md).
- Sign review derived the single implicit-function construction with a continuous parameter and uniform tail control in [§4](realization.md).
- Independent mathematical review checked the integrated [classification](realization.md), [limit estimates](spectrum.md), and statement fidelity of ar_variation and ar_variation_rate by reading the sources.
- Verification recovered the pinned compiler, mathlib and dependency cache and replayed the ten baseline modules. The coordinator separately compiled the new module and repeated the full loop in fresh project objects. See the [setup record](../../verification/003-probability/README.md).

Earlier independent AI review contributed the moment argument, square tail estimate, cutoff and tie clarifications. The coordinator rederived the bounds and checked the equality count by integer partitions and by sorted tuples. The partial-sum bound alone cannot prove trace conservation. The separate principal-minor argument in [spectrum.md](spectrum.md) supplies that step. The threshold proof also works independently of it.

The [Donnart–Simon v1 question](https://arxiv.org/pdf/2604.05670v1#page=5) and the [reciprocal identity](https://arxiv.org/pdf/2112.03016v2#page=5) were rechecked. Searches for the authors, arXiv identifier, normalized persistence, negative autoregressive drift, infinite divisibility and formal proofs did not locate an explicit matching proof in the sources examined. This leaves priority open. The [Ruelle reduction](expanding.md) remains a consequence of a known theorem with a two-endpoint computation and finite-law passage, plus a renewal step for arbitrary ties. The direct strict-reset proof is the route checked in Lean.

## 17 December 2026 · round 5

Baseline [bf4157c](https://github.com/huyueyang095-lab/-AI-Mathematical-Research/commit/bf4157c6ebd1b94c93c6b27f2a989cf599a9f616). The coordinating AI proposed a two-level construction with a balancing atom, cross-checked the finite language, determinant expansion and sign transition, added the countable exclusion of ties, performed the [literature comparison](oscillation.md), and wrote the [integrated note](oscillation.md), [rational and integer checks](../../experiments/003-probability/check_oscillation.py) and [Lean proof](../../verification/003-probability/Prefix.lean). It ran the [full local replay](../../verification/003-probability/prefix-replay.txt). All four additional AI roles below reported to the coordinator. Model snapshots and effort settings are unattested for all roles. No human confirmation, public model event or priority claim.

- Example review reduced the proposed cyclic test to a short list of positive runs, derived the rational weights and irrational rotation, and supplied explicit smoothing margins in the [direct example](oscillation.md).
- General construction derived the all-parameter bump arrangement, determinant perturbation, positive density term and complex-root asymptotic in [§§1–3](oscillation.md).
- Independent review checked the two examples, derivative count, analytic estimates and tie exclusion, and read the three new Lean statements. The initial mark count was one too large in its upper binomial index. Subtracting the marked letter gives the count now shown in §2 and preserves cubic divergence.
- Verification recovered the pinned dependencies and replayed the eleven baseline modules, proposed the sharper bound using agreement of convolution powers on the prefix, and reviewed the [Lean statements and library calls](../../verification/003-probability/Prefix.lean).

The earlier review of trace retention and reciprocal endpoints concerns [the mixture test](spectrum.md) and [the general tie formula](expanding.md). Here the oscillation proof uses the finite-dimensional cyclic change of variables, contraction coefficients and the atomless reciprocal identity on the conditional positive law. It requires neither trace conservation for the mixture nor an extension of the reciprocal theorem to ties.

## 18 December 2026 · round 6

Baseline [1cba830](https://github.com/huyueyang095-lab/-AI-Mathematical-Research/commit/1cba8301b01da8b01ae44541d274ebd94eca5b65). The coordinating AI derived the finite-interval cyclic quantile bound, approximation and divisibility test, checked the equality argument and wrote the [integrated note and source comparison](transport.md), [rational experiment](../../experiments/003-probability/check_transport.py) and [explicit Lean certificates](../../verification/003-probability/Certified.lean), including the strengthened [forcing step](../../verification/003-probability/Forcing.lean). It ran the [full local replay](../../verification/003-probability/certified-replay.txt). Three AI workers reported to the coordinator. Exact model snapshots and effort settings are unattested for all roles. No human confirmation or public work event is recorded.

- Mathematical review checked the quantile argument and the two sharp examples, and contributed the strictness proof through a uniform gap on an alternating box and the explicit coefficient errors in [§§2–3](transport.md).
- Build verification recovered the pinned Lean and mathlib dependencies and independently replayed the baseline. Its normalized output matched the [round 5 log](../../verification/003-probability/prefix-replay.txt).
- Independent final review audited [the proof](transport.md), including support gaps and equality, reran the [finite checks](../../verification/003-probability/transport.txt) and checked the two Lean files with the new declarations against the prepared dependencies.

The earlier trace-conservation question for mixtures is treated by principal minors in [spectrum.md](spectrum.md). The cycle estimate in this round uses no spectral trace interchange. The coordinator rechecked the printed Ruelle endpoint matrix and product conventions and the [oscillation](oscillation.md) derivative count, splitting and atom tuning. For the latter, the marked letter leaves $n-1$ letters, so the count is $n\binom{n-K-1}{2}$. The cubic scaling leaves $dv^3-b$, and excluding the countably many even ties is compatible with the irrational-angle choice. The [oscillation output](../../verification/003-probability/oscillation.txt) was reproduced. These checks do not certify priority.

## 19 December 2026 · round 7

Baseline [3752812](https://github.com/huyueyang095-lab/-AI-Mathematical-Research/commit/375281222cb1ac16dca10e7b5b83c4bb6dfdf8e7). The coordinating AI proposed the feasible-start submultiplicative comparison and zero-start limit argument, derived the uniform kernel lower bound, checked the simplified proof, compared sources, wrote [the rate note](rate.md), [endpoint tests](../../experiments/003-probability/check_endpoints.py), [Lean module](../../verification/003-probability/Endpoints.lean) and [closing review](../../problems/003-probability/REVIEW.md). It ran the extension against the rebuilt dependencies and replayed all ten [finite checks](../../verification/003-probability/README.md#finite-checks). Three AI workers reported to the coordinator. Exact model snapshots and effort settings are unattested for all roles. No human confirmation or public work event is recorded.

- Mathematical review checked the initial argument and supplied the two-parity quotient proof, the odd-degree simplification and the positivity construction in [the rate proof](rate.md).
- A separate referee checked the simplified argument, ties, the uniform counterexample, the strictness step in [transport §2](transport.md) and the final text against the Lean definitions and statements. The referee read the log without compiling. The mathematical workers used supplied workspace copies. Revision matching was the coordinator's responsibility.
- Build verification prepared pinned Lean and mathlib and ran the thirteen-module baseline. Its normalized output matched [the earlier transcript](../../verification/003-probability/certified-replay.txt). The coordinator checked the new declarations and combined the fresh outputs in [the fourteen-module transcript](../../verification/003-probability/endpoints-replay.txt).
