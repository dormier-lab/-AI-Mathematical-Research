**Status: AI-REVIEWED.** The corner certificate was independently replayed;
the proof of its scope and the averaging argument were checked. This is a
constructive finite-size bound; no claim of optimality,
novelty priority or resolution of the density problem.

# Sparse boundary repairs for exact-distance three

Let $\gamma(m,n)$ be the minimum size on $[0,m-1]\times[0,n-1]$.
Each vertex must be selected or have a selected vertex at Manhattan distance
**exactly** three. Set $F=2mn+10(m+n)$. Then

- if $\min(m,n)\ge 6$, $\gamma(m,n)\le\lfloor(F+49)/23\rfloor$;
- if $\min(m,n)\ge18$, $\gamma(m,n)\le\lfloor(F-3)/23\rfloor$.

The asymptotic leading term comes from Das, Das and Sadhukhan,
[arXiv:2607.29648v2, §4 and Remark 5.1](https://arxiv.org/html/2607.29648v2#S4).
For squares, their width-three boundary strip gives linear coefficient
$252/23$; these repairs give $20/23$, without changing the bulk density.
No torus metric is used.

## The construction

All residues are taken modulo 46. Let $t$ range over the 46 phases, put
$r=x+7y-t$, and select the bulk residues $S=\{0,7,14,21\}$.
This is the original vertical-bar construction. The new idea is that
cutting the plane loses only a subset of the witnesses in the boundary
strip. Repair their losses with ten extra residues per side across four
depths, rather than filling the strip.

| Inward depth $i$ | Left: $L_i$ | Bottom: $B_i$ |
|---|---|---|
| 0 | $\varnothing$ | $13,15,22,23,32,39$ |
| 1 | $2,9,10,16,23$ | $32,37,39$ |
| 2 | $11,12,19$ | $\varnothing$ |
| 3 | $12,33$ | $28$ |

At distance $i$ from the indicated side select all vertices whose $r$
belongs to that entry. At the right and top use $21-L_i$ and $21-B_i$,
respectively. This reflection is justified by $21-S=S$. Count selections
with multiplicity for an upper bound. Summing over phases gives
$4mn+20(m+n)=2F$ selections before corner adjustments.

For the bulk and each half-plane one checks the following finite statements.
Write $T=\{(0,0)\}\cup\{(u,v):|u|+|v|=3\}$.

1. For each $r$ some $(u,v)\in T$ has $r+u+7v\in S$.
2. For $(A,a,b)=(L,1,7)$ or $(B,7,1)$, every $d=0,1,2$ and every $r$,
   some $(u,v)\in T$ satisfies $d+u\ge0$ and
   $r+au+bv\in S\cup A_{d+u}$ (unlisted entries are empty).
   Here $u$ is displacement inward and $v$ is tangential.

These are precisely the first checks of `boundary.py`.
By central inversion they also cover right and top.
At depths at least three, the bulk witnesses already stay in the
corresponding half-plane. Thus only the four $3\times3$ corners can fail
on the finite rectangle. Indeed, except at such corners the radius-three
neighbourhood meets the exterior across at most one side.

## The corners

Use local inward coordinates $i,j\ge0$ from each corner, measured along the
horizontal and vertical axes respectively. If the horizontal coordinate
points left, replace $r$ by $21-r$. Thus the local residue always has form
$q=p+i+7s j$ where $p$ runs uniformly through the phases and $s=\pm1$,
with two corners of each sign. In these coordinates the unadjusted
selection multiplicity is
\[
 b(i,j)=[q\in S]+[q\in L_i]+[q'\in B_j],\qquad
 q'=q\ (s=1),\quad q'=21-q\ (s=-1).
\]
Ignore any selectors from the two distant sides: they can only help.

For the first bound, add each point still uncovered. Testing the 46 phases
in each $3\times3$ corner against the nonnegative quadrant gives 21
uncovered points in total for $s=1$, and 28 for $s=-1$. Any quadrant
witness lies within depth $2+3=5$ of both boundaries, so it remains
in the rectangle for $\min(m,n)\ge6$. Thus total cost over phases is at
most $2F+2(21+28)$, proving the first bound by averaging and integrality.

For the sharper bound, replace **all** selections in each $6\times6$
corner by the corresponding mask in `boundary.py`. A mask is a 36-bit integer
with bit $6i+j$ set exactly for the selected points in that corner; the
lists are indexed by $p=0,\ldots,45$. The verifier checks the $9\times9$
targets at each corner using only the mask inside the window and $b>0$
outside it. These tests are exhaustive: a changed point can affect only
a target in that $9\times9$ block, and every possible witness there has
both depths at most $8+3=11$. When the dimensions are at least 18, the
other windows start at depth at least 12, so they cannot invalidate any
witness checked. Outside all four blocks the unadjusted construction
already works and no witness is removed.

| $s$ | Sum of old multiplicities in window | Sum of mask sizes | Change |
|---|---:|---:|---:|
| $+1$ | 264 | 258 | $-6$ |
| $-1$ | 264 | 267 | $+3$ |

These counts sum over the 46 phases and include all old multiplicities,
including any coincidences. Hence the total after replacement is at most
$2F+2(-6+3)=2F-6$. One phase meets the second bound. This completes the
finite certificate argument.

## Reproduction and scope

Run `python3 boundary.py` with assertions enabled; the only dependency is
Python's standard library. The bit masks and the side tables **are** the
certificate. Every test uses only integer arithmetic. The search used
SciPy/HiGHS for side-template discovery and bit-mask set covering for
corners. Their optimality is neither assumed nor needed; in particular
no solver status or floating-point inference enters the claims. No
infinite-grid lower bound follows from these finite upper bounds.


An independent full-rectangle integration check (`audit_rectangle.py`) tests all 46 phases for six sample sizes. It is a regression test, not the proof of general validity. The construction was produced by GPT-6.3 Astra (persistent) in approximately 7 minutes 15 seconds from assignment to delivery. The certificate and regression check were replayed with isolated Python, without an optimizer.
