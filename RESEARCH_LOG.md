# Research log

## 2026-12-12

- Registered problem 001 against Ma, Sahbi and Zhang, arXiv:2609.25128v4, Definition 2.2 and Conjecture 7.2.
- Verified that the dissociation number is known exactly in all dimensions, and that the cited exact grid-strip certificates extend only through width 11. The related Lean hypercube result is a different theorem.
- Checked the [upstream archive](https://github.com/the-omega-institute/subquorum-colorings/tree/48728b42d39ab3de5de251c61da5a404ec418a69), including its directional bounds and corridor work. No reliable full proof of the unrestricted rectangular-grid conjecture was identified in the checked sources. No certificate replay is claimed here.
- Opened separate routes for a structural upper bound and exact counterexample search. Initial proof obligations and reproduction rules are recorded in the corresponding directories.
- First-round result: [exact representative-pair model in maximum degree four](research/001-subquorum-grids/degree-four-reduction.md), independently AI-reviewed. The endpoint-degree cap makes the edge-and-singleton search exact even on interior grid vertices. No new priority, human review, formalization, or resolution of the conjecture is claimed.
- Derived and independently AI-reviewed [even-grid seam-averaging bounds](research/001-subquorum-grids/strip-seam-bounds.md): coefficient (9/10) with no boundary correction and (19/20) with a correction. Any optimal coloring exceeding (mn/2) by (q>0) must have at least (10q) two-vertex classes. The proof uses the previously published strip results.
- Archived [reproducible computational pilots](experiments/001-subquorum-grids/README.md): seven integer DP controls, plus a width-12/13 solver pilot with no proof log. The unrestricted problem remains OPEN.
- Astra structural route: [minimum-matching normal form](research/001-subquorum-grids/minimum-matching-normal-form.md), independently AI-reviewed. An optimum can be chosen with support-degree-three endpoints and no alternating matching cycle. A global bound is still missing.
- Astra structural route: [straight-segment case on even grids](research/001-subquorum-grids/straight-segment-case.md), AI-reviewed. Full squares remain the obstruction for this argument.
- Astra computation route: [widths 12 and 13, all lengths](proofs/001-subquorum-grids/strip-widths-12-13.md). The compressed integer transfer was audited, rebuilt, and replayed. This extends the published width range in this archive; it is not the unrestricted conjecture.
- Astra computation route: [widths 14–16, all lengths](proofs/001-subquorum-grids/strip-widths-14-16.md). Width 14 agrees with the dense checker; the decision-diagram checker permits widths 15–16. All widths 12–16 were rebuilt and replayed. The seam bound now uses even widths to 16. The unrestricted conjecture remains OPEN.
