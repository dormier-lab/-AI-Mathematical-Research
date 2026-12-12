# Separate the three-bars: a stronger stability and boundary certificate

**Status: AI-REVIEWED, not formally verified.** The coordinator reviewed the local finite-boundary argument, the weighted placement reduction, and the budget summation; the exact checker replay matched the complete original log byte for byte. No periodicity, phase restriction, fixed
interior or assumption of global asymptotic optimality is used. This is
a finite combinatorial proof with a small exact enumeration; the
[standalone checker](split_stability.py) and [output](split_stability.log)
are part of the proof. No priority claim is made.

Let $D$ be an exact-distance-three dominating set of an $m\times n$
grid rectangle $R$. Write $M=|D|$, $G=23M-2mn$. In the graph on $D$
with edges at **ordinary** distance one, take each straight component
of exactly three or exactly four points as a group. Every other point
is its own group (even if it belongs to a large component). Write
$N_3,N_4$ for the bar counts and $S=M-3N_3-4N_4$ for the remaining
number of points.

**Claims.** If $B$ counts all exterior incidences as below, then
\[
 G-B\ \ge\ S+N_3 . \tag{1}
\]
For $m,n\ge24$,
\[
 1572G\ \ge\ 3462(m+n)+1588. \tag{2}
\]
In particular $E_n=23\gamma_{=3}(G_n)-2n^2$ satisfies
\[
 E_n\ \ge\ \left\lceil(1731n+397)/393\right\rceil,\qquad
 \liminf E_n/n\ \ge\ 577/131 .
\]
This does not settle the conjectured coefficient 20.

## 1. Why split off the three-bars?

We adapt the [component proof](../../../proofs/002-exact-distance-domination/exact-density-independent-rederivation.md)
of the known bulk inequality, the [bar-stability argument](../../../proofs/002-exact-distance-domination/bar-stability.md)
and [its boundary version](../../../proofs/002-exact-distance-domination/finite-bar-stability.md).
See also [Talia, item 8](https://projectdiderot.com/papers/a8559922-da64-455a-a817-3430172cea89)
for the prior bulk result and [Das, Das and Sadhukhan, §3](https://arxiv.org/html/2607.29648v2#S3)
for overlap accounting. The old stability bound reads $G-B\ge S/3+N_3$.
We save the factor three on the $S$ term by spending each required
triple-coverage credit on just one low center, not provisionally
splitting it among three beneficiaries. Two local facts justify this:
the other two centers in the relevant triple are already well paid,
and the isolated donors needed by three-bars can pay without using any
of the triple-coverage budget.

Let $T=\{0\}\cup\{z:\|z\|_1=3\}$, $T(u)=u+T$,
$\mu(x)=|\{u\in D:x\in T(u)\}|$ on the whole lattice, and
\[
 B=\sum_{u\in D}|T(u)\setminus R|,\quad
 J=\sum_{x\in R}(\mu(x)-2)_+,\quad
 h^*(u)=|\{x\in T(u):x\notin R\text{ or }\mu(x)\ge2\}|.
\]
Counting by target as in [the boundary identity](boundary_lower.md),
\[
 G-B=\sum_{u\in D}(h^*(u)-3)+J. \tag{3}
\]
Our credit targets, starting from $h^*$ with the extra $J$ available,
are **four** per singleton group, **ten** per three-bar, **twelve**
per four-bar. Their sum is $3M+S+N_3$, as required by (1).

For the checks below, if $A\subseteq D$ and $u\in A$, then
\[
 h_A(u)=\left|T(u)\cap\bigcup_{z\in A\setminus\{u\}}T(z)\right|
 \le h^*(u).
\]
Thus testing necessary conditions against a partial set of centers,
without adding any exterior penalty, can only admit extra cases. We
only require witnesses for ordinary neighbors that actually belong
to $R$. At depths 0, 1, 2 from a side the footprint has respectively
5, 3, 1 exterior sites beyond that side. In particular any center
with $h^*\le3$ has all four ordinary neighbors in $R$.

## 2. A low non-bent center can often claim a whole triple

Call a center bent if two perpendicular ordinary neighbors are
selected. A two-step chain from $u$ means $u+e,u+2e\in D$ for some
ordinary unit step $e$.

If a non-bent $u$ with $h^*(u)\le3$ starts such a chain, it lies in
a straight three- or four-point component and cannot be the middle
of a three-bar. Indeed take $u=0,e=(1,0)$. The overlap forced by
$2e$ is $(1,\pm2)$. No other selected site at distance two is
possible: another axial pair gives two disjoint extra overlaps, a
diagonal gives six. A point $z$ at distance three forces both $0,z$
as overlaps, so requires $z=(1,\pm2)$. This excludes all extensions
from $2e$; distance two excludes the lateral neighbors of $e$ or
$-e$ and the extension beyond $-e$. Non-bentness excludes the
lateral neighbors of $0$. Only $-e$ itself remains optional.

Suppose instead $u$ is non-bent, $h^*(u)\le3$, and it starts **no**
two-step chain. We prove that $h^*(u)=3$ and there is a site in $R$
covered by precisely three centers, of which $u$ alone has
$h^*\le3$.

Recenter at $u=0$. Let $E$ be the four unit steps, $Z$ the 24 sites
of norm two or four, and $W=D\cap Z$. The ordinary neighbors
$E\setminus\bigcup_{z\in W}T(z)$ must be selected: by parity and
the triangle inequality only witnesses in $W$ can cover them if
they are unselected. Put $I(z)=T\cap T(z)$. The union of $I(z)$
over $W$ has size at most three. The check **low** tests all subsets
of $Z$ of sizes zero through three. No subset of size three passes
the union test, excluding every larger subset as well. Discarding
cases where the forced neighbors are bent or start a two-step
chain, the surviving pairs up to signed coordinate permutations are
\[
 \{(-3,-1),(-2,0)\},\qquad \{(-3,-1),(-1,3)\}.
\]
In both cases $I(z_1)\cup I(z_2)$ consists of three nonaxial
sites, each coordinate of absolute value at most two, and
$I(z_1)\cap I(z_2)$ consists of one site. The respective lower bounds
on $(h^*(z_1),h^*(z_2))$ are $(7,7)$ and $(4,4)$, already using only
these three centers.

The union exhausts the credit of $u$. Any side of depth at most
two would add an exterior axial site, so the common site is inside
$R$. A further center covering it would have distance two, three,
four or six from $u$ (the only distances for intersecting distinct
footprints). Distances two and four have been exhausted. Distance
three would add $u$ as an overlap; distance six would add an axial
site, as one coordinate displacement is at least three. Thus the
common site has multiplicity exactly three, and can pay one unit
of $J$ to $u$. No other such low center can claim it. This argument
applies both to singleton groups and to three-bar middles.

## 3. Paying for the bars

A four-bar has at least 12 credits: the two pairs at distance two
supply two per member, and the endpoints at distance three each get
two further overlaps. In a three-bar each endpoint has at least two,
and the middle has at least three by Section 2. If the total is at
least ten nothing else is required. If it is at most nine and neither
endpoint has credit two, all three credits equal three; the middle
uses the unit of $J$ from Section 2.

It remains to consider a three-bar of total at most nine with one
endpoint of credit two. Center it at $0$ with endpoints $(0,\pm1)$.
The middle's two lateral neighbors $(\pm1,0)$ are in $R$, since
the low endpoint has depth at least two and the middle is one step
away. The neighbors are not selected. The check **triple** chooses
one witness for each from $Z$, allowing repeats and excluding
ordinary neighbors of this entire component. All $8\cdot8$ pairs
are tested; the partial endpoint minimum must be two and the partial
total at most nine. The only possible witnesses are $(\pm4,0)$.
They force four middle credits and total at least eight.
We call the two witnesses donors and request **one** credit from
each. This suffices even for total eight.

Here are the complete donor checks. Move one donor to $0$, the bar
middle to $(4,0)$, and the other donor to $(8,0)$. Let $P$ denote
this vertical bar and $A=P\cup\{0,(8,0)\}$. The check **donor**
uses the following tests.

* Adding any one unit neighbor of $0$ raises the partial credit
  of **either possible** low endpoint above two. Hence the donor
  is isolated. A second requesting bar with middle $(0,\pm4)$
  and horizontal orientation forces the first bar's partial total
  above nine. Thus there are at most two requests, and two must
  be opposite. A donor on a physical side has $h^*\ge5$ and can
  serve at most one: the bar's endpoints force the donor's two
  lateral neighbors to lie in $R$, leaving only the inward normal
  for a requesting middle.
* Otherwise all ordinary neighbors of the donor exist. The neighbor
  $(1,0)$ is covered by the middle. Each other neighbor, not itself
  selected, needs a witness $z\in Z\setminus\{(4,0)\}$. Retain
  $z$ only when $h_{A\cup\{z\}}$ has endpoint minimum two on $P$
  and total at most nine on $P$. The **twelve** surviving displacements
  are
  \[
    (-4,0),\ (-3,\pm1),\ (-2,0),\ (-2,\pm2),\
    (-1,\pm1),\ (-1,\pm3),\ (0,\pm4).
  \]
  Choosing one such witness per remaining neighbor, even allowing
  repeats or mutually inconsistent choices, yields donor credit
  at least **five** in all 252 triples of choices.
* In case of opposite requests, a witness for either lateral neighbor
  must pass the test for both bars; the two bar middles do not cover
  those neighbors. Intersecting the list with its reflection leaves
  only $(0,\pm4)$, both required. Together with $(\pm4,0)$ these
  give donor credit at least **eight**.

Consequently every donor retains at least four, pays all its requests,
and consumes no $J$ credit. For the finite boundary these are one-way
necessary tests using $h_A\le h^*$, including when a footprint of
$A$ extends outside $R$. No exterior witness is created.

## 4. Paying for the remaining singleton groups

The non-bent cases with $h^*\le3$ were handled in Section 2. Any
remaining bent point with $h^*\le3$ asks its selected ordinary
neighbors for equal shares of $4-h^*$. Each request is at most one:
for $h^*\le1$ all four neighbors must be selected (any witness
in $Z$ gives at least two overlaps), otherwise it has at least
two selected neighbors. Each such neighbor has $h^*\ge6$, since
another selected neighbor of the bent point lies diagonally from
it. Each serves at most two requesters: perpendicular requesters
would themselves be diagonal, forcing credits at least six. Thus
each retains at least four. These transfers stay in the same
non-straight component, so cannot touch any bar or any isolated
donor. All other singleton groups already have at least four.
This proves (1).

## 5. The side and corner weights

Use the [four-bar certificate](four_bar_weights.md) strategy with
the new groups and the stronger accounting. Let $C_P$ be the union
of full footprints in group $P$, and
$B_P=\sum_{u\in P}|T(u)\setminus R|$. Our nonnegative integer weights
$f$ will satisfy
\[
 \sum_{x\in C_P\cap R} f(x)
 \ \le\ 6026 |P|+1310\bigl(B_P+\mathbf1_{\{|P|\ne4\}}\bigr).
 \tag{4}
\]
The footprint sizes for a single point, a three-bar and a four-bar
are 13, 37, 46. The three-bar excess beyond $11.5|P|$ is $2.5$,
so in base units 524 we allow $2.5\cdot524=1310$ per non-four
group. The singleton gets this same allowance even though its
unweighted excess is only $1.5$.

For a site at the nearer vertical and horizontal side depths $i,j$,
if $i,j<12$ use the corresponding entry of the symmetric matrix
**CORNER** in the checker (indices start at zero). Otherwise use
the vector
\[
 (4323,0,0,0,0,0,1622,364,310,352,524,524)
\]
at index $\min(i,j)$ if below 12 and weight 524 beyond it. The
vector has excess 1731 over $12\cdot524$, and the matrix sums to
117397. Summing the four disjoint corner squares, the side strips
and the interior gives
\[
 \sum_{x\in R}f(x)=524mn+3462(m+n)+1588.
\]

For reproducibility **side** checks every group and active depth
against the free half-plane; **rectangle** checks (4) including all
corners. By symmetry use horizontal groups of lengths $s=1,3,4$.
In a given coordinate let $a,b$ be the distances from the two
extremes of the group to the corresponding sides, and $\ell$
its number of occupied coordinates in that axis ($s$ or 1). The
dimension is $a+\ell+b$. A side at distance at least 15 affects
neither weights nor truncations, since the footprint extends three
steps. Independently cap the distances at 15 and order $a\le b$
by reflection. Every possible pair now satisfies
$0\le a\le b\le15$ with $b=15$ or $a+\ell+b\ge24$.
The capped values are **local depth labels**, not a demand that
the shortened dimensions be at least 24. The minimum depth is
unchanged when it is below 12, and all values at least 12 agree
for weighting, so the substitution preserves every weight and
exterior incidence. The checker uses all pairs independently in
the two axes, totaling $784+1008+1148=2940$ placements.

Finally, by coverage, (4) and (1),
\[
 \sum_{x\in R}f(x)
 \le6026M+1310(B+S+N_3)
 \le524mn+1572G .
\]
This proves (2). The vector and corner table were found by numerical
linear programming. No numerical solver result is needed: all input
and verification steps use exact integers in **split_stability.py**.
Run the checker with Python 3 and no arguments.

