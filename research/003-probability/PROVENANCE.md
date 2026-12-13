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
