# Conjecture 7.2: complete AI-reviewed candidate

**Status: AI-REVIEWED candidate.** The arguments below cover all quantifiers of the original conjecture and received separate independent AI proof reviews. This exact written route has not been human-verified or transcribed lemma-for-lemma into Lean. The equivalent frozen target is [formally verified](lean-submission/README.md) using [documented refinements](lean-submission/PROOF-CHANGES.md). This is a research manuscript under review, not a resolution announcement or a claim of priority.

For $m,n\ge2$, the proposed theorem is
$$
\psi_{sq}(P_m\square P_n)=\beta_2(P_m\square P_n)=F(m,n)
$$
with $F$ as in [Conjecture 7.2, Ma, Sahbi and Zhang](https://arxiv.org/html/2609.25128v4#S7). The definitions and lower construction are recorded in the [problem dossier](../../problems/001-subquorum-grids/README.md). Together, the following analytic proofs cover every parity:

1. [Both dimensions even](even-even-signal-routing.md): normalize representatives and route each positive tile to an available negative capacity.
2. [Exactly one dimension even](one-even-dimension.md): the even tiled core is insulated from the removed real border for routing purposes, and the border contributes at most one unit per triple plus a remainder.
3. [Both dimensions odd](odd-odd-component-port-proof.md): use uniqueness of the reduced perfect matching and straight-ladder geometry to bound directional port surpluses. Simultaneous excess in the two directions would force crossing paths that the grid embedding rules out. The line estimate gives the precise remaining boundary term.

The three proofs bound the *actual* coloring number through the exact degree-four representative model. They do not prove $\Omega=F$ in general, and do not depend on the independent strip computations. Proof obligations checked and their limitations are summarized in [Verification](../../verification/001-subquorum-grids/README.md).
