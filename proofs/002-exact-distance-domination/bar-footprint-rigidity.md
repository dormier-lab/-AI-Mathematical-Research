**Status: AI-REVIEWED.** A self-contained conditional rigidity theorem.
It assumes a tiling by straight four-point bars. It does not by itself
classify all optimal dominating sets.

# A rigid bar tiling

A bar consists of four consecutive points in a row or column of
$\mathbb Z^2$. The **footprint** of a bar $B$ is the union, over $b\in B$,
of $\{b\}\cup\{x:\|x-b\|_1=3\}$. By the $k=3$ case of
[Das, Das and Sadhukhan, §4.1](https://arxiv.org/html/2607.29648v2#S4.SS1),
or by listing its rows, this is precisely
$\{x:d(x,B)\le3\}$. For a vertical bar from $(0,0)$ to $(0,3)$ the row
widths from height $-3$ through height $6$ are
$1,3,5,7,7,7,7,5,3,1$. There are 46 points.

**Proposition.** Suppose a family of bars has footprints partitioning
$\mathbb Z^2$. Then, up to translation and a signed coordinate permutation,
the bars are exactly
$$
B+\lambda,\qquad
B=\{(0,j):0\le j\le3\},\qquad
\lambda\in\Lambda=\langle(7,-1),(-3,7)\rangle_{\mathbb Z}.
$$
No periodicity hypothesis is needed. This is the vertical-bar construction
of Das, Das and Sadhukhan, §4, since $\Lambda$ is the kernel of
$x+7y\bmod 46$.

**Proof.** Distinct bars have Manhattan set distance at least seven: otherwise
a point halfway along a shortest lattice path belongs to both footprints.
Conversely all lattice sites must be within distance three of a bar. Fix
one bar and use symmetry to make it $B$ as above.

**1. Straight sides force parallel neighbours.** The sites $(4,1),(4,2)$
are at distance four from $B$. Each needs some bar point $z$ within three
and hence at distance at least seven from $B$. The only possibilities
are $(7,1),(7,2)$, respectively. Indeed any shortest path from $(4,j)$
to such a $z$ must increase distance to $B$ at every step. For $j=1,2$
only motion to the right does so. These points are adjacent and therefore
in the same bar, necessarily vertical. Write its bottom as $(7,t_R)$,
where $t_R\in\{-1,0,1\}$. Similarly the left bar starts at $(-7,t_L)$.

**2. One corner forces a further vertical bar.** For the upper right,
write $t=t_R$.

- If $t=-1$, the site $(4,3)$ is missed by both $B$ and the right bar.
  A new bar point serving it has form $(4+i,6-i)$, $0\le i\le3$: all
  three steps must increase distance to $B$, hence are rightward or
  upward. Its distance to the right bar is $7-2i$, forcing $i=0$.
  The point $(4,6)$ cannot be extended left or down (too near $B$), or
  right (too near the right bar). The new bar goes upward from $(4,6)$.
- If $t\in\{0,1\}$, take $(3,4)$ instead. It is missed by both bars and
  the new point has form $(3+i,7-i)$, $0\le i\le3$. Its distance to the
  right bar is $8-2i-t$, so $i=0$. Left and down are again excluded by
  $B$. A horizontal bar starting at $(3,7)$ and extending right would
  contain $(5,7)$, within $6-t$ of the right bar. Thus the new bar goes
  upward from $(3,7)$.

Reflection gives the analogous upper-left bar. In particular these are
two distinct bars, both vertical.

**3. The two sides have opposite shifts.** The two upper bars cannot
both start at height seven: their horizontal separation would be six.
Nor can they both start at height six. In that case the site $(0,7)$
is missed by $B$ and both upper bars. A serving point must have form
$(i,10-|i|)$, $|i|\le3$. But each such point is at distance at most
five from the nearer upper bar at $x=\pm4$ and heights $6,\ldots,9$.
This is impossible. Consequently exactly one of $t_L,t_R$ equals $-1$.
Reflecting in the line $y=3/2$ gives that exactly one equals $+1$.

**4. The local rule propagates.** Reflect horizontally if necessary so
$t_R=-1$. Steps 1–3 and their reflections force six vertical neighbours
whose bottom points differ from that of $B$ by
$$
U=\{\pm(7,-1),\ \pm(-3,7),\ \pm(4,6)\}.
$$
At any vertical bar the corresponding forced set is either $U$ or its
reflection $U'$ in the vertical axis. These sets are disjoint, and each
is closed under negation. To infer consistency across a forced pair we
also need that an existing bar at a displacement from $U$ rules out the
choice $U'$. Indeed, each member of $U$ has a member of $U'$ within
Manhattan distance two: match $(7,-1)$ with $(7,1)$, $(-3,7)$ with
$(-4,6)$, $(4,6)$ with $(3,7)$ and negate these pairs. The two bars
could not coexist. Thus at every forced neighbour the rule is again $U$,
by looking back toward the previous bar. Induction now forces all bars
with bottom point in $\Lambda$.

The generating vectors have determinant $46$ and each is in the kernel
of $x+7y\bmod 46$, a surjection. This proves the claimed kernel identity.
The forced footprints are pairwise disjoint; their 46 sites represent
distinct residue classes modulo $\Lambda$ (otherwise two translates
overlap). Hence they already cover the plane, leaving no room for any
additional bar. $\square$

The proof is geometric. No exhaustive-search claim, assumption of an
a priori period bound, or identification with small-torus distances enters it.

