# A planar port argument when the normalized support has no full matched square

**Status: AI-REVIEWED.** The normalization, matched-port cancellation and nonintersection proof were independently reviewed. This is a conditional result for arbitrary rectangular dimensions, including both odd; no human or formal review is claimed. This note uses the same $T,P,M,A,B$ as the even-by-even note, with $\deg_A(t)\le 1$ for $t\in T$ and $\deg_A(p)=3$ for $p\in P$. The additional assumption is that no unit square has all four corners in $P$. It suffices that *some* such normalized representative realize the coloring under consideration.

Let $m,n\ge 2$. Place a grid site in column $j$ and row $i$ at $(j,i)$. Put $d(U)=|U\cap T|-|U\cap B|$, let $D=d(V)$, and denote the row and column values by $R_i,C_j$. We prove
$
  2D\le R_1+R_m\qquad\text{or}\qquad 2D\le C_1+C_n. \tag{1}
$
For both $m,n$ odd, the line bound $R_i\le g(n)$, $C_j\le g(m)$ implies the desired $D\le\max\{g(m),g(n)\}$, with $g(k)=k-2\lfloor k/3\rfloor$. For completeness, on any three consecutive sites of a line, $d>1$ requires either a singleton with two occupied neighbors or the pattern $T,P,T$. The latter forces the middle site to match perpendicularly and the matching partner to have at least two blank neighbors parallel to the line, contradicting degree three. Partitioning into triples and a remainder proves the line bound.

## 1. Straight components

Every $P$ has exactly one vacant direction among the four compass directions, counting a missing grid neighbor as vacant. Consider two adjacent sites in $P$. On either side of their common edge, the two neighboring positions parallel to this edge cannot both be occupied: if they were, each would have two occupied neighbors, hence both would belong to $P$. This would make a forbidden full square. Therefore the two vacant directions of the adjacent $P$ sites are perpendicular to their edge and opposite to each other. In particular no $P$ lies on the boundary of the grid: no corner can have degree three, and a noncorner boundary $P$ would have to be matched parallel to the boundary, to another $P$ with the *same* missing direction.

At each $P$, all its neighbors in $P$ must lie along the single axis perpendicular to its vacancy. Since $M$ covers $P$, the components of the induced graph on $P$ are straight segments of positive even order at least two. Along each such segment the vacancies alternate between sides. The opposite transverse neighbor of each site and the axial neighbor beyond each end are occupied, and by maximality and the axis condition they belong to $T$.

## 2. Horizontal ports and the accounting identity

For every pair of consecutive rows $i,i+1$, consider all column types, in either order. The contributions to $R_i+R_{i+1}$ are $+2,+1,0,0,-1,-2$ respectively for $TT,TP,TB,PP,PB,BB$.

If the $P$ in a $TP$ column belongs to a horizontal segment, its matching partner is in a neighboring column and that column is $PB$: the singleton already has a $P$ neighbor. Cancel these two column contributions; the cancellations are disjoint by matching. In fact every $PB$ is canceled. Indeed a vertical segment has only occupied axial neighbors, so such $P$ must lie on a horizontal segment. Its mate has the opposite transverse vacancy, hence a singleton on the side where this $P$ has its blank. No horizontal line is drawn for these canceled terms.

Put a horizontal port center at $(j,i+1/2)$ for each remaining type $TT$, $BB$ or $TP$.

* Each $TT$ has a request to each side, since any actual neighboring column is $BB$. Requests past the grid go to an exterior terminal on the left or right boundary of the enlarged rectangle $[1/2,n+1/2]\times[1/2,m+1/2]$.
* Every remaining $TP$ occurs at one end of a vertical segment, with the singleton as its axial neighbor. Make one request in the direction of the $P$ site's transverse vacancy. The neighboring column there is $BB$, since the singleton sees its $P$ neighbor. These requests are always internal.
* Each $BB$ has two slots, one facing each side. A request to that column occupies the slot facing the requesting center, at most one per slot. Each unused slot is a slack terminal.
* No other column type needs a port.

Let $E_H$ count exterior terminals and $S_H$ count slack terminals, over all adjacent pairs of rows. Subtracting the total $BB$ capacity from the total requests cancels precisely the filled slots, so
$
   2D-R_1-R_m=\sum_{i=1}^{m-1}(R_i+R_{i+1})=E_H-S_H. \tag{2}
$
A slack terminal is just a free end at its center, not a segment drawn into the next column.

## 3. Paths and nonintersection

Draw each internal request as the horizontal segment between the two centers and each exterior request to the corresponding boundary terminal. At every $TT$ or $BB$ join the two slots, whether filled or free. At a vertical $P$ segment in column $j$ occupying rows $r,\ldots,s$, join its two $TP$ centers by the vertical segment from $(j,r-1/2)$ to $(j,s+1/2)$. Their requests point in opposite directions, since the segment length is even and the vacancies alternate. This accounts for every $TP$ center used. Thus the abstract incidence graph consists of terminal-to-terminal paths and possibly cycles; a $BB$ with both slots unused is simply a two-slack path of zero drawn length.

If $E_H>S_H$, some path has both ends exterior. It must connect left to right: at every ordinary center the two slots are opposite, and every vertical bridge also has one left and one right request. Starting inward at the left boundary forces all horizontal steps of the path to move right; the analogous statement holds starting at the right boundary. Transpose the construction to get $2D-C_1-C_n=E_V-S_V$, and a top-to-bottom path if $E_V>S_V$.

These two kinds of crossing path cannot coexist. Their parallel pieces have disjoint supporting lines, because horizontal requests of H and horizontal bridges of V have respectively half-integral and integral row coordinates, and likewise in the other direction. Perpendicular pieces have only two types of possible intersection:

1. A horizontal H request and a vertical V request could meet at the center of a unit square. An internal H request requires one column $BB$ and the other $TT$ or $TP$, whereas an internal V request requires one row $BB$ and the other $TT$ or $TP$. These conditions are incompatible. In particular there is no request across an all-blank square. The short exterior pieces have no possible intersection: their nonterminal endpoints lie on the extreme grid lines and their other endpoints are strictly outside the coordinate range of every perpendicular request.
2. A vertical H bridge and a horizontal V bridge could meet only at an integer grid point. Every such point along the former belongs to a vertical $P$ segment, and every one along the latter to a horizontal $P$ segment. The components are disjoint.

This check includes bridge endpoints: any bridge endpoint has a half-integral coordinate and therefore cannot be a bridge-bridge intersection. Both paths lie in the enlarged rectangle, each meeting its boundary only at its endpoints. A left-to-right and a top-to-bottom continuous polygonal path in a rectangle must intersect (the crosscut consequence of the Jordan curve theorem; one can remove loops first). This contradiction proves (1).

The $TT,TP,PB,BB$ column accounting and cancellation of an internally matched $TP$ against $PB$ follow [Zhang and Ma, closed and open ladder accounting, Sections 6 and 8](https://github.com/the-omega-institute/subquorum-colorings/blob/48728b42d39ab3de5de251c61da5a404ec418a69/docs/GRID_PROFILE_PROOF.md). The normal degree constraint, transverse-vacancy bridges and the simultaneous crossing test are used here for the coloring problem in [Ma, Sahbi and Zhang, Conjecture 7.2](https://arxiv.org/html/2609.25128v4).

