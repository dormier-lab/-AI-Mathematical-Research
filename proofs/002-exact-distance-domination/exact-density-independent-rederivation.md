**Status: AI-REVIEWED independent rederivation of a prior result.** [Talia, Diderot OA:a8559922, 26 November 2026](https://projectdiderot.com/papers/a8559922-da64-455a-a817-3430172cea89), item 8 and its embedded proof, precedes this work and already proves both conclusions. This record makes no priority, human-verification or formalization claim.

# Exact-distance three domination: a component proof

## Statement and source

Use the Manhattan metric $d$ on $\mathbb Z^2$. A set $D$ dominates at exact distance three if every point outside $D$ is at distance **exactly** three from at least one member of $D$. The members of $D$ need no other witness. Write $\gamma_{=3}(G_n)$ for the minimum size of such a set in the induced square $G_n=[n]^2$.

**Theorem (prior result, rederived).** Every finite $m\times n$ grid needs at least $\lceil 2mn/23\rceil$ members. Furthermore,
$$
\lim_{n\to\infty}\frac{\gamma_{=3}(G_n)}{n^2}=\frac{2}{23}.
$$

[Das, Das and Sadhukhan, *Exact-Distance Domination in Grid Graphs*, arXiv:2607.29648v2](https://arxiv.org/html/2607.29648v2) give the problem in §5, the overlap-counting method in §3 and the matching upper construction in §4. Talia's proof sharpens their credit argument. Independently of the prior text, we rederived a version grouping components, and reproduce the $k=3$ upper construction below. The lower-bound argument groups selected vertices by **ordinary** grid adjacency, not by distance three.

## 1. Accounting in a periodic set

Start with a doubly periodic dominating set $D\subseteq\mathbb Z^2$ with horizontal and vertical integer periods. We work on the infinite lattice throughout the local arguments. Use a rectangle $F$ of representatives of the periods, enlarging the periods by integer multiples if desired. Set $N=|F|$ and $M=|D\cap F|$. For $u\in D$, put
$$
T(u)=\{u\}\cup\{x:d(x,u)=3\},\qquad
m(x)=|\{u\in D:x\in T(u)\}|,
$$
$$
O(u)=\{x\in T(u):m(x)\ge2\},\qquad h(u)=|O(u)|.
$$
Each $T(u)$ has 13 points and $m(x)\ge1$. Counting incidences by displacements modulo the periods gives
$$
H:=\sum_{u\in D\cap F}h(u)
=\sum_{\substack{x\in F\\m(x)\ge2}}m(x)
\le 2\sum_{x\in F}(m(x)-1)
=2(13M-N).
$$
Here $m\le2(m-1)$ for integers $m\ge2$; a point covered three times need not be counted as three separate pairs. We will prove $H\ge 3M$. Combined with this display it gives $23M\ge2N$.

Think of $h(u)$ as the initial credit of $u$. A selected point is **light** if $h(u)\le2$. Outside a small family of straight components, every light point can get its deficit $3-h(u)$ from ordinary selected neighbors. For the straight components we pool credit, and handle one remaining deficit using two isolated points.

## 2. A local table and its consequences

Write $e_1=(1,0)$ and $e_2=(0,1)$. For distinct selected points $0,z$ define
$$
I(z)=T(0)\cap T(z),\qquad
A(z)=\{p\in\{\pm e_1,\pm e_2\}:d(p,z)=3\}.
$$
Every point in $I(z)$ belongs to $O(0)$. A nonselected ordinary neighbor of $0$ needs a witness $z$ with $d(0,z)=2$ or $4$, by parity and the triangle inequality. These are all the orbits of such $z$ under signed coordinate permutations:

| $z$ | $I(z)$ | $A(z)$ |
|:---|:---|:---|
| $(2,0)$ | $(1,\pm2)$ | $-e_1,\ \pm e_2$ |
| $(1,1)$ | $(-2,1),\,(-1,2),\,(0,3),\,(1,-2),\,(2,-1),\,(3,0)$ | $-e_1,\ -e_2$ |
| $(4,0)$ | $(2,\pm1)$ | $e_1$ |
| $(3,1)$ | $(1,2),\,(2,-1)$ | $e_1,\ e_2$ |
| $(2,2)$ | $(-1,2),\,(0,3),\,(2,-1),\,(3,0)$ | $e_1,\ e_2$ |

To check $I(z)$, test the four axial points $(\pm3,0),(0,\pm3)$ and the eight points $(\pm1,\pm2),(\pm2,\pm1)$ against $d(p,z)=3$. For $A(z)$, an ordinary step from $0$ must increase the distance to $z$ if $d(0,z)=2$, and decrease it if $d(0,z)=4$. Whenever $I(z)$ consists of two points, their vector sum is $z$. Thus different displacements cannot give the same two-point set.

Two more facts will be used. For $d(0,z)=3$, $I(z)=\{0,z\}$ by parity. For $d(0,z)=6$, $I(z)$ contains an axial point: after symmetry write $z=(a,b)$ with $a\ge b\ge0$, $a+b=6$, so $a\ge3$ and $(3,0)\in I(z)$.

A light point is **bent** if two of its selected ordinary neighbors are in perpendicular directions. The table gives the following dichotomy.

* If there is no selected $z$ at distance 2 or 4, every ordinary neighbor must be selected. This always occurs when $h(0)\le1$.
* Otherwise, for a light point there is exactly one such $z$: its $I(z)$ has size two and must equal $O(0)$, so its vector sum determines $z$. The $(4,0)$ and $(3,1)$ rows force respectively three selected ordinary neighbors, or the two perpendicular neighbors $-e_1,-e_2$. The remaining possibility for a light point that is not bent is $z=(2,0)$, up to symmetry. The neighbor $e_1$ must then be selected.

In this last case let $c=0$, $v=e_1$, $w=2e_1$. We have
$$
h(c)=2,\quad O(c)=\{(1,2),(1,-2)\},\quad
\{q\in D:d(c,q)\in\{2,3,4,6\}\}=\{w\}. \tag{1}
$$
Indeed, the uniqueness argument excludes other points at distance 2 or 4. A point at distance 3 would put $c$ in $O(c)$, and one at distance 6 would put an axial point there.

Consider the components of $D$ for edges of length **one**. Since $c$ is not bent, its only possible further neighbor is $t=-e_1$. The lateral neighbors of $v$ and $t$ are excluded by distance 2 from $c$, the forward and lateral neighbors of $w$ by distance 3, and the point beyond $t$ by distance 2. Thus the entire component is either $c,v,w$ or $t,c,v,w$, a straight bar of length three or four. In what follows we single out precisely the components containing a non-bent light point. This convention never splits a component even if several of its points fit the description.

## 3. Straight components

**Four points.** The pairs $c,w$ and $t,v$ each force two points of overlap per member. The pair $t,w$, at distance three, contributes $t,w$ to both endpoint overlap sets. These are disjoint from the previous overlaps (in the coordinates above the previous ones have second coordinate $\pm2$). Thus the endpoints have at least four credits each and the middle two at least two each, for a total of at least 12.

**Three points.** Here $h(c)=2$ and $h(w)\ge2$. The middle $v$ has $h(v)\ge3$: it is not bent, and if it were light, (1) applied to $v$ would force a selected point two steps from $v$ in a direction of a selected neighbor, extending the bar.

Suppose $h(w)\le3$. There is no selected point $z$ at distance 3 from $w$. Otherwise $w,z$ would both be in $O(w)$, in addition to the two points in $T(c)\cap T(w)$: neither of these two is $w$, and neither can be $z$ because (1) forbids a selected point at distance 3 from $c$. This would give $h(w)\ge4$.

Recenter at $v=(0,0)$ so $c=(-1,0)$ and $w=(1,0)$. The two unselected points $(0,\pm1)$ need witnesses at distance 2 or 4 from $v$. All points at distance 2 from $v$ are at distance 3 from at least one endpoint. So is every point at distance 4 whose first coordinate is nonzero. Both endpoints forbid such witnesses. Hence the two points
$$
y_+=(0,4),\qquad y_-=(0,-4)
$$
are selected, one for each of the two needs. Together they give $h(v)\ge4$ by the $(4,0)$ row after symmetry.

It follows that the component total is at least 9 if $h(w)\ge4$ or if $h(w)=3$. When $h(w)=2$, the only possible shortfall is
$$
h(c)=h(w)=2,\qquad h(v)=4. \tag{2}
$$
Call these three-point components **deficient**. Each needs just one credit.

## 4. Two isolated donors for each deficient component

Keep the coordinates of §3. In (2) both endpoints satisfy the exclusion in (1), with the other endpoint as their unique exception. The four forced points in $O(v)$ exhaust it:
$$
O(v)=\{(\pm1,\pm2)\}.
$$
Consequently there is no selected point at distance 6 from $v$, since that would produce an axial overlap. The exclusions from the endpoints used in §3 now show that among the points of even coordinate sum in the radius-six ball about $v$, the only selected points are $v,y_+,y_-$. This follows by considering distances $0,2,4,6$ in turn.

Take $y=y_+$. Its four neighbors $(0,3),(0,5),(\pm1,4)$ are forbidden by (1) at the endpoints: each is at distance 4 or 6 from an endpoint. So $y$ forms a singleton component. Its right and left neighbors $y\pm e_1$ need selected witnesses $z_\pm$ of even coordinate sum, each within distance 4 of $y$. None of $v,y_+,y_-$ is such a witness. Therefore
$$
8\le d(v,z_\pm)\le d(v,y)+d(y,z_\pm)\le8.
$$
Equality forces $d(y,z_\pm)=4$ and no downward step from $y$ toward $z_\pm$. Since the corresponding lateral step from $y$ reduces the distance to its witness by one,
$$
z_\pm-y=(\pm i_\pm,4-i_\pm),\qquad 1\le i_\pm\le4.
$$

Relative to $y$, its overlap with $v$ consists of $(\pm1,-2)$. The overlaps from the right witness, in order $i_+=1,2,3,4$, are as follows; reflect in the vertical axis for the left witness.

| $z_+-y$ | $I(z_+-y)$ |
|:---|:---|
| $(1,3)$ | $(-1,2),\ (2,1)$ |
| $(2,2)$ | $(-1,2),\ (0,3),\ (2,-1),\ (3,0)$ |
| $(3,1)$ | $(1,2),\ (2,-1)$ |
| $(4,0)$ | $(2,\pm1)$ |

None of these sets or their reflections meets $(\pm1,-2)$. The union of the two witness sets contains at least three points: if both have size two, equality of the sets would give the same vector sum, though the first coordinates of the two displacements have opposite signs. Thus $h(y)\ge2+3=5$. Reflection in the horizontal axis proves the same facts for $y_-$.

Transfer $1/2$ credit from each of $y_+,y_-$ to the deficient component. A fixed donor can serve at most four such components, because their middle points must be among its four axial displacements of length four, and each middle point belongs to a unique component. Thus every such donor retains at least $5-4/2=3$. These donors are singletons and have no ordinary selected neighbors.

## 5. All remaining components and the global count

Every remaining light vertex is bent. If $b$ is bent, each selected ordinary neighbor $p$ of $b$ has another selected neighbor of $b$ perpendicular to its direction. These two neighbors differ by a signed permutation of $(1,1)$, so $h(p)\ge6$ by the table. Divide $3-h(b)$ equally among the selected neighbors as requests. If $h(b)\le1$, there are four neighbors and each request is at most $3/4$. If $h(b)=2$, there are at least two neighbors and each request is at most $1/2$. A donor receives at most four requests, gives at most three credits and retains at least three. No such donor belongs to a bar counted in §3, since a request follows an ordinary adjacency edge inside its component. Nor can it be a singleton donor from §4.

After these transfers, split the pooled credit uniformly within each of the bars in §3. Every selected point now has at least three credits. The operations are translation-equivariant, involve bounded displacements and conserve credit per period: for any displacement, the sum sent over one period equals the sum received, by shifting representatives. In particular this argument does not assume all ordinary components are finite. We have proved $H\ge3M$, hence $M/N\ge2/23$.

## 6. Finite, infinite and periodic bounds

Any dominating set in a finite $m\times n$ rectangle can be repeated in translated disjoint copies of that rectangle throughout $\mathbb Z^2$. A witness in the original rectangle remains at the same Manhattan distance inside its own translated copy. The resulting periodic lattice set has density exactly $|D|/(mn)$. Section 5 therefore proves the finite lower bound for all $m,n\ge1$, even for small side lengths. We did not identify finite-grid distances with distances in a small torus.

For an arbitrary, possibly nonperiodic, dominating set of $\mathbb Z^2$, restrict to any square of side $n$ and add all sites in the inner boundary strip of width three. This gives a finite dominating set: a vertex outside the strip cannot have lost a distance-three witness. The strip has size $n^2-\max(n-6,0)^2=O(n)$. Thus the lower density along growing squares is at least $2/23$, uniformly in their position.

For completeness, here is the $k=3$ instance of the construction of Das, Das and Sadhukhan, §4. Let $B=\{(0,j):0\le j\le3\}$, $C=\bigcup_{u\in B} T(u)$ and $\phi(x,y)=x+7y\bmod 46$. The row of $C$ at height $y$ consists of the integers $x$ with $|x|\le r_y$ as below. This follows by taking $x=\pm(3-|y-j|)$ whenever $|y-j|\le3$ and including the four selected points.

| $y$ | $r_y$ | residues in the row |
|---:|---:|:---|
| $-3$ | 0 | 25 |
| $-2$ | 1 | 31–33 |
| $-1$ | 2 | 37–41 |
| 0 | 3 | 43–45, 0–3 |
| 1 | 3 | 4–10 |
| 2 | 3 | 11–17 |
| 3 | 3 | 18–24 |
| 4 | 2 | 26–30 |
| 5 | 1 | 34–36 |
| 6 | 0 | 42 |

These are all 46 residues. Every lattice point $x$ differs from a point of $C$ by a vector in $\ker\phi$. Thus $B+\ker\phi$ dominates the lattice. It occupies the four residue classes $0,7,14,21$, of density $4/46=2/23$. On restricting to $[n]^2$ the selected count is $(2/23)n^2+O(n)$ by row counting. Adding the width-three boundary strip as above proves the matching upper bound and the stated limit.

All tables here are direct evaluations of the Manhattan distance. No computational search, assumption about a bound on periods, or formal proof checker is needed for the argument.
