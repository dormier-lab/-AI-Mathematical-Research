# 001: Sub-quorum coloring of rectangular grids

**Current status: see [STATE](STATE.md) and [HANDOFF](HANDOFF.md).** The frozen Lean theorem is FORMALIZED and passed the official fork precheck. The standalone port is registered as PALOMAR-2027-01-01-000202 v1 ([Palomar v1](https://palomar-registry.org/entry.html?id=PALOMAR-2027-01-01-000202&version=1)), with independent mechanical verification. Lean4Human submission remains blocked; no human peer review, resolution announcement or priority claim. The analytic draft is separately AI-REVIEWED.

## Statement

For integers $m,n\ge 2$, let $G_{m,n}=P_m\square P_n$, where $P_m$ is the path on $m$ vertices. Work with finite simple graphs. A sub-quorum coloring assigns colors to a subset $S$ of vertices, using each of its $k$ colors. For $v\in S$, at least half the vertices in $N_G[v]\cap S$ must have the color of $v$; the closed neighborhood includes $v$. In terms of same- and different-color **open** colored-neighbor counts $a,b$, this is $b\le a+1$. The maximum possible $k$ is $\psi_{sq}(G)$. Separately, $\beta_2(G)$ is the maximum cardinality of a set inducing maximum degree at most one.

[Conjecture 7.2](https://arxiv.org/html/2609.25128v4#S7) asserts $\psi_{sq}(G_{m,n})=\beta_2(G_{m,n})=F(m,n)$, where
$
A(m,n)=\lceil m/2\rceil\lceil 2n/3\rceil+\lfloor m/2\rfloor\lfloor n/3\rfloor,
\qquad F(m,n)=\max\{A(m,n),A(n,m)\}.
$
A side length of one is outside the paper’s Conjecture 7.2 but is included in the frozen Lean4Human target. Theorem 7.1 gives $\beta_2=F$ for all positive dimensions, by complementation of a three-vertex path cover. Distinct colors on a dissociation set give $\psi_{sq}\ge\beta_2$. Both the two-dimensional upper bound and the one-dimensional cases are covered by the [exact Lean package](../../proofs/001-subquorum-grids/lean-submission/README.md).

## Verified scope of prior work

- [Ma, Sahbi and Zhang, *Sub-quorum colorings of graphs*, arXiv:2609.25128v4](https://arxiv.org/abs/2609.25128v4), Definitions 2.1–2.2, Lemmas 2.3–2.4, and Theorems 3.1, 7.1, 7.3 and 7.4. The ladder proof is analytic; widths 3–11 use exact full-vector max-plus translation certificates and finite initial readouts, giving all lengths at those widths. This archive has not yet independently replayed their certificates.
- [Jakovac and Taranenko, *On the k-path vertex cover of some graph products*, Theorem 2.1](https://doi.org/10.1016/j.disc.2012.09.010) provides the grid path-cover result underlying Theorem 7.1.
- [Upstream grid-results index (pinned)](https://github.com/the-omega-institute/subquorum-colorings/blob/48728b42d39ab3de5de251c61da5a404ec418a69/docs/GRID_RESULTS.md). The one-direction representative-matching variants give the grid formula, while the even-by-even bound for arbitrary representative matchings uses coefficient $5/6$ rather than $1$ on their size. The [corridor work](https://github.com/the-omega-institute/subquorum-colorings/pull/2) is restricted, not an unrestricted reduction. The upstream dimension-independent Lean theorem concerns **hypercubes**, not arbitrary rectangular grids.
- Searches in the primary preprint, its version history, public source repository and public research listings did not identify a complete solution of the unrestricted grid conjecture. This is a dated search outcome, not a claim that no proof exists.

## Useful upper relaxation

Let $M$ be a matching, $T\cap V(M)=\varnothing$, and every $t\in T$ have at most one neighbor in $S=T\cup V(M)$. The maximum of $|T|+|M|$ is $\Omega(G)$. Lemma 2.4 gives $\psi_{sq}(G)\le\Omega(G)$. Consequently $\Omega\le F$ would suffice, but $\Omega>F$ alone does not disprove the conjecture. In particular, a representative endpoint need not satisfy the coloring rule merely because the singleton constraints hold.

## Project results

- [Widths 12 and 13, all lengths](../../proofs/001-subquorum-grids/strip-widths-12-13.md): independently audited and replayed integer transfer certificates (`AI-REVIEWED`, not Lean formalized).
- [Even-grid straight-segment case](../../research/001-subquorum-grids/straight-segment-case.md): conditional structural upper bound when a minimum-matching optimum has no full square of matching endpoints.

- [Widths 14–16, all lengths](../../proofs/001-subquorum-grids/strip-widths-14-16.md): a normalized integer decision-diagram verifier, independently audited, rebuilt, and replayed (`AI-REVIEWED`).

- [Both dimensions even](../../proofs/001-subquorum-grids/even-even-signal-routing.md): AI-reviewed analytic proof for the original coloring number using saturated endpoints and a charging argument. This is not a bound for unrestricted $\Omega$.

- [Exactly one side even](../../proofs/001-subquorum-grids/one-even-dimension.md): independently AI-reviewed extension by blocking signals from entering a removed true boundary and bounding its triples. The two even-side arguments and the later odd-by-odd argument constitute the full analytic candidate.

- [Width 17, all lengths](../../proofs/001-subquorum-grids/strip-width-17.md): independently audited and replayed compact decision-diagram certificate. This finite-width verification is separate from the all-dimensions analytic candidate.

- [Width 18](../../proofs/001-subquorum-grids/strip-width-17.md#width-18-with-the-same-verifier) now has a replayed certificate even for the unrestricted representative relaxation. [Square-free matched support](../../proofs/001-subquorum-grids/odd-odd-squarefree.md) gives a conditional analytic result for double-odd rectangles.

- [Complete candidate](../../proofs/001-subquorum-grids/full-candidate.md): analytic arguments for all parities, including the [component-port proof for the double-odd case](../../proofs/001-subquorum-grids/odd-odd-component-port-proof.md), independently AI-reviewed. No human verification is claimed. The exact formal proof is archived separately and uses [documented proof changes](../../proofs/001-subquorum-grids/lean-submission/PROOF-CHANGES.md). See the [independent Claude review](../../verification/001-subquorum-grids/claude-independent-review.md) for the distinction between logical review and computational tests. Historical search statements above refer to results outside this project, not to this candidate.
\n