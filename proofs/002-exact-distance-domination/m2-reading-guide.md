# Reading guide for a master's student

**Scope.** This is a guide to the exact-density proof already obtained by [Talia, item 8](https://projectdiderot.com/papers/a8559922-da64-455a-a817-3430172cea89) and our independently written component proof. It does not claim novelty or machine verification.

## Why this is a covering problem

Write $T(u)=\{u\}\cup\{v:\|u-v\|_1=3\}$. This set has thirteen sites, not the size of the full distance-three ball. The origin appears because a selected vertex need not be dominated by a different one. Every site is in at least one $T(u)$.

On a period cell of area $N$, with $M$ selected sites, the total number of incidences is $13M$. The incidence excess is $E=13M-N$. Give a center one unit of credit for each of its sites that is multiply covered. If a site is covered $c\ge2$ times, it contributes $c$ credits across all centers and $c-1$ excess incidences. Thus the credit sum $H$ satisfies $H\le2E$. Our target is $H\ge3M$; combining them yields $23M\ge2N$.

## Why low credit forces structure

A center with at most two credits cannot have an arbitrary pattern of nearby selected sites. If an ordinary neighbor is not selected, its exact-distance-three witness is at distance two or four from the center by the triangle inequality and checkerboard parity. Each such witness creates at least two overlaps. Testing the five displacement types up to symmetry shows that the only way to have low credit without a perpendicular pair of selected neighbors is to lie on a straight bar of length three or four. The local calculation works on lattice points, even when the period itself is short.

## Why the charging closes

A bent low-credit center borrows from its ordinary selected neighbors. Each such donor sees overlapping footprints from two selected sites diagonally separated, which gives it enough credit to pay all its local requests. A straight bar of length four already averages three credits. A straight bar of length three can fall short by one, but then exact coverage forces two selected points four steps away along its perpendicular line. These points are isolated among the ordinary adjacency components. Their extra witnesses create at least five credits each, so they can afford half-unit donations, even if four deficient bars request from the same donor. These three roles are disjoint, which is why the accounting adds globally.

## Where the limit comes from

Replicate a finite rectangle into infinitely many translated copies. An exact witness inside each original copy stays exact, and summing the inequality over a period gives a finite lower bound. Conversely the explicit four selected classes modulo 46 give density $2/23$ on the lattice. Adding every vertex in a width-three boundary collar on a finite square changes only $O(n)$ vertices and preserves all required witnesses. Therefore finite and periodic claims are connected by proofs, not by extrapolating numerical experiments.
