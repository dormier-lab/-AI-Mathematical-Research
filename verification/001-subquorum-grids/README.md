# Verification for problem 001

For current evidence see [STATE](../../problems/001-subquorum-grids/STATE.md) and the [formal package](../../proofs/001-subquorum-grids/lean-submission/README.md). Historical review descriptions below refer to their original inputs.

- Statement checked against arXiv v4, Definition 2.2, Lemma 2.4, and Section 7.
- The strip argument propagates equality of entire indexed vectors (including reachable support) and a score shift under a fixed max-plus map. Comparing terminal optima alone does not prove a period.
- Published strip verifier and Lean hypercube theorem have not been independently replayed in this project. The hypercube result is separate from the independently replayed rectangular target in the formal package.
- For a proposed refutation use the raw colored vertex set and labels, compute the local neighbor counts at every colored vertex and compare its number of colors with the published dissociation formula.

## First-round independent checks

Separate AI reviewers checked the degree-four reduction and the seam-averaging proofs. The integer DP regression was rerun on seven instances. No Lean replay or checkable MILP infeasibility certificate is claimed.

## Astra round

- A separate reviewer audited the compressed transfer and replayed widths 12 and 13, with byte-identical logs. The archived source was also rebuilt with GCC 14.2.0 and both outputs compared byte-for-byte. Independent brute-force matching-and-singleton enumeration agreed on 2×1, 2×2, 2×3, 3×3, 3×4 and 4×3, with respective optima 2, 2, 4, 5, 7 and 7.
- The minimum-matching normal form and straight-segment restriction were independently AI-reviewed. The full-square interaction remains unresolved.

- The second integer transfer was independently audited for exact tuple identity, inferred node depth, shift equivariance, boundary rules, terminal admissibility, and integer ranges. Rebuilt and replayed widths 12–16 with identical stdout. The dense and compressed readouts agree wherever their logs overlap through width 14. This is not a same-index cross-format vector comparison or a Lean verification.

## Analytic even-by-even proof

Two independent AI reviews checked the reduction, local transitions and rectangular boundaries, unique predecessors and termination, and the joint per-tile capacity for the three stop types. The theorem is about the coloring number, not the unrestricted representative relaxation. No human review or Lean formalization is claimed.

The mixed-parity boundary proof was independently checked: core routing is not assumed to be a restricted feasible configuration; its signals are proved unable to leave the core, and the actual boundary triple estimate is separate.

The garbage-collection variant was reviewed for bias preservation and retention of the precise comparison window, then rebuilt and replayed for width 17. All finite bases and exact root translation passed. No proof assistant was used.

## Full candidate: double-odd proof reviews

- One independent AI reviewer inspected maximal ladder decomposition and boundary attachment, external-matching parity and uniqueness, the signed tail-transport identity (including direct links), and the complete vertical/horizontal ladder quota classification.
- A second independent AI reviewer checked the quota and sign transport again along with duplicated port capacity, cancellation of unused slots, orientation of exterior paths, all possible geometric intersections, and the planar crosscut implication.
- Both returned acceptance of the analytic proof after scrutiny. An independent exact small-grid check of the component inequalities was also run; it is supporting evidence only, not part of the proof.
- No proof assistant or human reviewer has replayed the full candidate. The original coloring statement (not the $Omega$ relaxation) is the claim under review. No public resolution or priority assertion is approved here.
