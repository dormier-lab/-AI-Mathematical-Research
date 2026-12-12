# Conditional extraction of a better periodic side from square covers

**Status: UNVERIFIED by an independent reviewer.** This is an analytic reduction, not an unconditional bound or a counterexample. It does not show that a suitable collar exists.

Write $Q_n=[0,n-1]^2\cap\mathbb Z^2$, $B$ for a fixed phase of the standard $46$-periodic bulk or one of its square symmetries, and $E(D)=23|D|-2n^2$. A point covers itself or a point at Manhattan distance exactly three. Put $r(x)=d(x,\partial Q_n)$, the depth from the closest side. The [six-layer collar](six-layer-collar.md) is $A=\{w\le r<w+6\}$.

## Repair cost and group counting

Let $u=|(B\setminus D)\cap A|$ and $v=|(D\setminus B)\cap A|$. With $w\ge3$, there is a feasible reference solution agreeing with $B$ on the core: fill the exterior three layers and retain $B$ elsewhere if $w=3$, and for larger $w$ use the same solution. After replacing the selections of $D$ on $A$ by those of $B$, any newly uncovered target was covered by one of the $v$ removed centers. There are at most $13v$ such targets. For each, insert a witness from the reference solution; if that witness were in $A$, it would already be selected, so these insertions do not change the collar. The resulting cover costs at most $|D|+u+12v$. The collar theorem then gives a cover $D'$ agreeing with $B$ on $\{r\ge w\}$ at no larger cost. In particular $g_w(n;B)\le |D|+13(u+v)$ as proposed, with the slightly stronger asymmetric estimate above.

Separately, let $L$ be the number of selected vertices off the straight four-vertex components of the ordinary adjacency graph. Use each such component as one group, and each other selected site as a singleton group. Their full-lattice footprints have cardinalities $46$ and $13$. Define $W$ as the number of covering incidences between full group footprints and sites, minus the number $n^2$ of square sites; equivalently, inside the square subtract the first covering group at each target, and count every outside incidence with group multiplicity. Therefore
\[
  2W= 2\left(46(|D|-L)/4+13L-n^2\right)=E(D)+3L .
\]
This is not the count of distinct outside points. Together with [finite stability](finite-bar-stability.md), $L\le3E(D)$, it gives $W+L=O(n)$ for optimum square covers. It does not by itself control a phase transition that touches every candidate collar.

## Quantitative periodic closure

Assume $n-2w-12\ge46$. Let $p$ be the largest multiple of 46 not exceeding $n-2w-12$. Consider the four disjoint side bands of width $w$ and tangential coordinates $w,\ldots,n-1-w$. At least one of the four contains at most a quarter of the total noncore centers of $D'$, since corner squares are not included. The core square of size $n-2w$ has at least $2(n-2w)^2/23-177$ centers of $B$: full strips of length 46 have exact count, and the remaining square has sides at most 45. Retain any $p$ consecutive tangential columns in that band with at least six columns to spare at both ends.

Identify these $p$ columns periodically along the side, keeping $B$ for depths at least $w$ in the half-plane. This is compatible with the period of $B$. In the free band fill every point of the first five and last five columns of the period, at cost at most $10w$ extra. This closes the seam:

- At tangential distance at least three from both ends of the chosen block, a target of depth at most $w+2$ keeps its witness from $D'$. Normal and tangential changes are at most three. Such a witness belongs either to the retained free columns or to the unchanged core, since the block stayed six columns away from adjacent strips and $n\ge2w+6$.
- Within two columns of either end, a target at depth below $w$ is selected in the filled seam. A target of depth $d=w,w+1,w+2$ can use a selected center in row $w-1$, with tangential displacement $3-(d-w+1)$ pointing toward the middle of the block. The center is still among the five filled columns on that end.
- At depth $w+3$ or more, the ordinary bulk witnesses suffice.

Let $K$ be the count of selected free sites per resulting period. The size estimate is
\[
 K-\frac{(4w+10)p}{46}
 \le \frac{(E(D)-20n)/4+(2w+5)(n-p)-2w^2}{23}
       +\frac{u+12v+177}{4}+10w .
\]
Indeed, the chosen band has at most
$[8wn-8w^2+E(D)]/92+(u+12v+177)/4$ centers before restricting and sealing. Also $n-p\le2w+57$.

It follows that, along any sequence with $E(D)\le(20-\varepsilon)n$ for fixed $\varepsilon>0$, if one can find a **single-phase** collar with $u+v=o(n)$ and $w=o(\sqrt n)$, then for every sufficiently large member of the sequence its construction gives a finite width and tangential period with $K<(4w+10)p/46$. The seam loss is only $O(w)$; the $O(w^2)$ term comes from comparing the square core with the four noncorner side bands. The conclusion also applies when $w$ is known to be fixed. The same proof does not replace a collar with a union of intervals in different phases: the inserted witnesses and the period closure rely on one common backing pattern.

## What a successful one-side certificate would imply

Let $\Delta=(4w+10)p/46-K>0$ for one orientation of a legal half-plane replacement, with $p$ a multiple of 46. Use that replacement on the corresponding pair of opposite sides of a square whose bulk is $B$; central inversion maps between them because $21-S=S$, where $S=\{0,7,14,21\}$. A tangential shift matches any bulk phase. Use the existing ten-per-46 repair on the other two sides. Take a common finite band width at least $w$ and at least four, leaving its extra depths at bulk values. At each corner fill an entire square of side this common width plus six; this is a bounded cost since the certificate is fixed. Away from the corner target regions, the radius-three neighborhood sees at most one affected side and the half-plane witness stays valid. In a corner target region the target itself is selected. Counting the complete periods on each side and the bounded corner contributions yields
\[
 23\gamma_{=3}(G_n)-2n^2 \le (20-46\Delta/p)n+O(1).
\]
Thus one certified orientation alone would refute a coefficient of 20. The missing step on the lower-bound route is obtaining a sufficiently shallow, sufficiently accurate common phase, or an equivalent bound that charges the transitions without imposing one.
