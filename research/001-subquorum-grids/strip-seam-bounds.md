# Even-by-even seam-averaging bounds

**Status: AI-REVIEWED.** Deduction from previously published exact strip bounds; the upstream strip certificates were not replayed for this deduction. A targeted public search did not locate the same bound; priority is not claimed. The unrestricted conjecture remains **OPEN**.

Let $G=P_m\square P_n$ have positive even dimensions, and let $(T,M)$ be a feasible representative pair as in Lemma 2.4 of [Ma, Sahbi and Zhang](https://arxiv.org/html/2609.25128v4#S7). Set $q=|T|+|M|-mn/2$, and $B(h)=h-2\lfloor h/3\rfloor$. Then
$
10q\le |M_{\mathrm{even}}|,\qquad
20q\le |M|+5\bigl(B(m)+B(n)\bigr),
$
where $M_{\mathrm{even}}$ counts matching edges crossing a row or column seam immediately after an even index. In particular
$
|T|+\tfrac9{10}|M|\le mn/2,\qquad
|T|+\tfrac{19}{20}|M|\le mn/2+\tfrac14\bigl(B(m)+B(n)\bigr).
$
The first replaces the coefficient $5/6$ in the [upstream documented mixed-orientation bound](https://github.com/the-omega-institute/subquorum-colorings/blob/48728b42d39ab3de5de251c61da5a404ec418a69/docs/GRID_RESULTS.md) by $9/10$. The second has a boundary correction and is not uniformly stronger.

**Proof.** For each even residue $0,2,4,6,8$ modulo 10, cut after every internal column with that residue. All strips have even width at most 10, since both terminal indices 0 and $n$ are even. Delete the matching edges crossing these seams and drop their endpoints from the support; all other representatives restrict to feasible pairs. Each strip has $\Omega$ at most half its area by Theorems 7.3–7.4 and $F$ for even dimensions. Thus $q$ is at most the number of crossing matching edges in this phase. Sum five phases and repeat on rows. The seam-edge sets are disjoint, and their union captures exactly $M_{\mathrm{even}}$.

Next use all ten residues on each axis. A nonempty odd phase on columns yields two odd-width terminal strips and otherwise even-width strips. Each odd-width strip has bound $F(m,w)=mw/2+B(m)/2$ by Theorem 7.1's formula and the known $\Omega$ strip bounds. For width 1 the representative coloring is automatically valid since the maximum degree is two; [Theorem 6.1](https://arxiv.org/html/2609.25128v4#S6) gives $\Omega(P_m)=\lceil2m/3\rceil$. Phases with no cuts have no penalty and only occur when $n\le10$. Thus the five odd column phases cost at most $5B(m)$ in total. The same row argument costs at most $5B(n)$. Now every matching edge is counted in exactly one phase on one axis. This proves the second inequality.

**Actual colorings.** If an optimal sub-quorum coloring exceeds $mn/2$ by $q>0$, it has at least $10q$ color classes of exactly two vertices, including at least $5q$ crossing the chosen even seams of each orientation. In each phase choose representatives afresh from its connected optimal classes. The crossing edges in one phase form a matching, so every connected class on three or more vertices has a noncrossing edge to represent it. Thus only two-vertex classes can be lost. Sum the losses exactly as for representative pairs. This is a necessary condition, not a proof of the conjecture.

## Improvement after the width-12 certificate

Replace 10 by 12 in the phase construction, using all even strips through width 12 and, for the odd phases, the already known odd strips through width 11. Six even phases on each axis give $12q\le |M_{\mathrm{even}}|$, hence coefficient $11/12$ without a boundary correction. All twelve phases on both axes give $24q\le |M|+6(B(m)+B(n))$, hence coefficient $23/24$ with the same boundary correction. The actual-coloring argument now requires at least $12q$ two-vertex classes. See the [width-12 certificate](../../proofs/001-subquorum-grids/strip-widths-12-13.md).

## Improvement after the width-16 certificate

The same construction with modulus 16 gives eight even phases per axis. In the first inequality replace $10q$ by $16q$, so the no-boundary coefficient is $15/16$. In the second replace $20q$ by $32q$ and the coefficient $5$ in the boundary term by $8$, giving $31/32$ with the same boundary correction. An optimal coloring with excess $q>0$ needs at least $16q$ two-vertex classes. Dependencies: [widths 12 and 13](../../proofs/001-subquorum-grids/strip-widths-12-13.md), [widths 14–16](../../proofs/001-subquorum-grids/strip-widths-14-16.md), and published smaller widths.

## Improvement after the width-18 certificate

Modulus 18 gives a no-boundary coefficient $17/18$ and coefficient $35/36$ with the same boundary correction. The actual-coloring corollary requires at least $18q$ two-vertex classes if the optimum exceeds $mn/2$ by $q$. This uses the [width-18 certificate](../../proofs/001-subquorum-grids/strip-width-17.md#width-18-with-the-same-verifier); the separate even-side theorem gives the stronger conclusion for the original coloring number itself.
