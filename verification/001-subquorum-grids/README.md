# Verification for problem 001

- Statement checked against arXiv v4, Definition 2.2, Lemma 2.4, and Section 7.
- The strip argument propagates equality of entire indexed vectors (including reachable support) and a score shift under a fixed max-plus map. Comparing terminal optima alone does not prove a period.
- Published strip verifier and Lean hypercube theorem have not been independently replayed in this project. No assertion of formal verification is made for the rectangular target.
- For a proposed refutation use the raw colored vertex set and labels, compute the local neighbor counts at every colored vertex and compare its number of colors with the published dissociation formula.

## First-round independent checks

Separate AI reviewers checked the degree-four reduction and the seam-averaging proofs. The integer DP regression was rerun on seven instances. No Lean replay or checkable MILP infeasibility certificate is claimed.
