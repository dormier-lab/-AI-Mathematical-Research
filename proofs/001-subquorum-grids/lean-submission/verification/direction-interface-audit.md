# Project 001: direction lemma and interface audit

**Status: UNVERIFIED as an independent review of the entire result.** The direction lemma below compiled locally as a closed implication from the stated board hypotheses. This note also records a static review of other authors' interfaces. It is not a trusted platform receipt, an independent review of my own Lean code, a public priority claim, or a substitute for checking the complete submitted source.

## Direction lemma

A rectangular board has width $w\ge3$, height $h\ge3$, occupied set $O$, and a subset $P$ of matched sites. Write $T=O\setminus P$. Sites of $T$ have at most one occupied neighbor and sites of $P$ have three. The graph on $P$ has a unique perfect matching. Outside the board $O$ is false. These are the grid hypotheses encoded by **Board**. Perfection and uniqueness concern only the matched sites.

For any component $K$ of $P$, let $\Delta_H$ count vertical edges from $K$ to $T$ minus vertical edges from $K$ to real blanks; let $\Delta_V$ do the same for horizontal edges. Then
$$\Delta_H\le0\quad\text{or}\quad\Delta_V\le0.$$
The Lean theorem is **Sahbi.Crossing.Board.dichotomy** in **ComponentDirection.lean**. No parity or ordering of the side lengths is assumed.

**Why the two directions cannot both have positive excess.** With $b_H(z)$ and $b_V(z)$ the horizontal and vertical boundary indicators, an exact identity holds:
$$
\Delta_H+\Delta_V
=\sum_{z\in K}\left(2+b_H(z)+b_V(z)-\deg_K(z)\right).
$$
Indeed, a neighbor's contribution is twice its occupancy indicator minus its matched-site indicator minus its board-membership indicator. Summing over the four directions gives the formula. Thus a missing direction does not count as a real blank. This is **Board.joint_excess** in **JointExcess.lean**.

Let $Q$ be the set of sites on four-cycles of $P$. If $K\cap Q$ is nonempty, use graph distance in $K$ to $K\cap Q$. Each site outside $Q$ has a neighbor of strictly smaller distance. Counting all such descending edges at both endpoints provides at least two degree units per site outside $Q$, in total. No such edge is counted in both directions. Edges with both endpoints in $Q$ are separate; they provide two units per core site, and an additional unit at each core site with three core neighbors. This argument does not assume the core is connected. The implementation uses **degree_core_budget** in **CoreDegree.lean**, with exact reversal of a finite edge sum in **ReverseFlux.lean**.

Call a site an H-resource if it is in $Q$, has both horizontal neighbors in $Q$, and at least one vertical neighbor in $Q$. Define V-resources by transposition. A site cannot be both because that would give four occupied neighbors. Each resource therefore has one distinct additional degree unit. This is **Board.degree_four** and **Board.exclusive_bonus** in **FourCore.lean**.

To pay for $b_H$, consider a maximal boundary run of $P$ on the top or bottom row. The length is at least four, by the matching analysis in **BoundaryRun.lean**. Every consecutive pair in the run has both inward neighbors occupied by degree three; both inward sites see two occupied neighbors and are therefore in $P$. These four sites form a four-cycle. Each interior site of the run and its inward neighbor are consequently H-resources. Pay for each interior site from itself. Pay for each tip from the inward neighbor of the next site in the run.

This map is injective even when $h=3$. Interior and tip images have different boundary status. An image of a tip has both horizontal neighbors occupied, so it has at most one vertical neighbor in $P$. The preceding boundary site is thus determined by the image. Two tips next to that same site would force a run of length three. The argument transposes, and H- and V-resources are disjoint. Thus all terms $b_H+b_V$ are covered, yielding $\Delta_H+\Delta_V\le0$. The exact statements are **Board.rim_budget** in **RimPay.lean** and **Board.four_joint_nonpos** in **ComponentDirection.lean**.

If $K$ contains no four-cycle, choose any matching edge there. Suppose it is horizontal. For any horizontal $PP$ edge in $K$, the two sites immediately above it cannot both be occupied: they would see at least two occupied neighbors each and form a four-cycle. The same applies below. Both endpoints must have at least one vertical occupied neighbor by degree three, so each has exactly one. Neither endpoint can lie on a horizontal boundary. The same argument for a vertical $PP$ edge would force exactly one horizontal occupied neighbor, so a site cannot have incident $PP$ edges on both axes. Connectedness propagates the initial horizontal direction through $K$. At every site the vertical contribution is now nonpositive. If the first edge was vertical, transpose. This is **Board.no_four_alternative** in **NoFour.lean**. In the formal argument only nonpositivity, not an exact segment classification, is needed.

This distance-and-injection proof replaces the Euler-style square count proposed in the earlier **component-budget-local-proof.md**, §3. It does not rely on that uncompiled argument.

## Static review of adjacent modules

The following checks concern the composition of statements and the definition of the target, not a second compilation.

* **BoardTransfer.lean.** The coordinate map is injective, preserves and reflects unit adjacency, and maps the finite occupied set onto its lifted mass. The endpoint degree is transported by a bijection of filtered sets. The pullback of a competing perfect matching uses its values only on endpoints, where those values are again endpoints in the image. No uniqueness is required of values away from that support. The transposed board interchanges width with height and uses the conjugate matching.
* **SideCount.lean, Cancellation.lean, SignedCorner.lean, QuotaSum.lean.** The two orientations of a vertical matched-site/singleton pair cannot overlap. The singleton has no further occupied neighbor, so the adjacent vacancy at its matched neighbor forces an empty translated pair. The signed difference of the two candidate counts is collected after cancellation only across genuine neighboring matched sites. Component closure is needed for this reversal and is supplied. The nonnegative local budget subtracts a masked score, not a blanket penalty for the exterior.
* **RequestUnit.lean, CornerConflict.lean, RequestPayment.lean.** For each fixed sign, a double request is handled by a vertical transfer. The collision argument obtains an actual interior receiver with positive budget and no direct demand of that sign. Such a receiver already has two horizontal occupied neighbors, so it cannot receive two vertical transfers. The finite sum of incoming and outgoing transfers agrees. Signs are estimated separately; no simultaneous assignment across both signs is assumed. The proof uses an inequality from request existence to total demand, so a uniqueness assumption on a source's request is unnecessary.
* **Assembly.lean, PortClose.lean, AllGrids.lean.** One-row and one-column cases are tried before the parity split, including $1\times1$. If neither dimension is one and both are odd, both are at least three. Otherwise the even-side branch applies. The odd branch applies the quota to the reachable set and its transpose, with the same actual board and no extraneous independence or separation assumption. Reachability is closed under each step to a matched site.
* **Solution.lean.** The bridge has both directions and unfolds the two feasible sets and periodic bound. Resolving the two decision procedures for the same filter by subsingleton elimination does not change the predicate or the finite set. The final declaration uses the full fixed proposition for all independently positive $m,n$.

No scope mismatch or additional assumption was identified in these interfaces. This review did not independently derive the even-side combinatorics or audit each earlier reduction.

## Reproducibility

The local Lean environment was Lean 4.35.0, Mathlib revision 56a005855ea17e0b0958f73ec801ae140b0a1679. The external check for **Board.dichotomy** reported only propext, Classical.choice and Quot.sound. The target SHA-256 is e1c6c2f5d3389c2c6247017d73e8f87d4b70384e41d6688553b6e41f36d997d8. The source-only screen is separate from Lean and official verification. It checks the helper import closure, restricted words and project size, and predicts the project digest for byte comparisons. It is stricter than the official text rule on hash signs and unused modules. Run it outside the proof tree:

```sh
python3 preflight.py lean/proofs/proposition lean/targets/proposition/Target.lean
```

Neither this review nor the Python script belongs in the Lean-only submission.

Sources: [fixed target](https://github.com/lean4human/L4H-20261211-184607-F467-SahbiRectangularGridSubQuorumConjecture/blob/a3a50c998c2228e5d111b0f025d580d6375966de/lean/targets/proposition/Target.lean), [project 001 candidate](https://github.com/huyueyang095-lab/-AI-Mathematical-Research/blob/7773d1453035d5825304bb7219b18386708f3eb5/proofs/001-subquorum-grids/odd-odd-component-port-proof.md), [pinned verifier source](https://github.com/the-omega-institute/mathesis/blob/d1b183641e0034958572fd9d11ea0f424bd7d938/api/crates/verifier/src/lib.rs). The core-distance and boundary-injection arguments above were developed in this formalization pass.
