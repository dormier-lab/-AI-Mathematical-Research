**Status: AI-REVIEWED.** The finite boundary adaptation, weight table and summation were independently audited. No priority claim or assertion of finite optimality.

# A positive linear boundary cost

For the finite (not toroidal) $m\times n$ rectangle $R$, let $D$ be
exact-distance-three dominating, $M=|D|$, and $N=mn$. If
$m,n\ge14$, then
$
23M-2N\ \ge\ (m+n)/2+18. \tag{1}
$$
In particular $\gamma_{=3}(G_n)\ge\lceil(2n^2+n+18)/23\rceil$ for $n\ge14$.
Together with the sparse boundary repairs this gives
$\gamma_{=3}(G_n)=(2/23)n^2+\Theta(n)$.

The starting point is the overlap count of
[Das, Das and Sadhukhan, §3](https://arxiv.org/html/2607.29648v2#S3),
strengthened by the [accompanying component proof](../../../proofs/002-exact-distance-domination/exact-density-independent-rederivation.md). The issue here is that
periodic repetition erases information about the free boundary. We keep
track of coverage that would have landed outside the rectangle and use a
second, signed weighting on the sites.

## 1. Keeping the outside incidences

Keep $T(u)=\{u\}\cup\{x:\|x-u\|_1=3\}$ as a **full** 13-point set in
$\mathbb Z^2$. Write $\mu(x)=|\{u\in D:x\in T(u)\}|$,
$$
 B=\sum_{u\in D}|T(u)\setminus R|,\qquad
 J=\sum_{x\in R}(\mu(x)-2)_+.
$$
Count every outside incidence in the credit of its sender:
$$
 O^*(u)=\{x\in T(u): x\notin R\text{ or }\mu(x)\ge2\},\quad
 h^*(u)=|O^*(u)|,\quad H^*=\sum_{u\in D}h^*(u).
$$
Since $13M-N=B+\sum_{x\in R}(\mu(x)-1)$ and $\mu(x)\ge1$ on $R$,
$$
 23M-2N=(H^*-3M)+B+J. \tag{2}
$$

We justify $H^*\ge3M$ by applying the component proof, §§2–5, with
$O^*,h^*$ in place of $O,h$. Here are all changes needed to handle the
finite boundary.

* Every geometric intersection $T(u)\cap T(v)$ for distinct selected
  points lies in $O^*(u)$, even when outside. All intersection tables,
  credit inequalities and exclusions deduced from them still apply.
* A light point ($h^*\le2$) has distance at least two from every side:
  five points of its footprint lie beyond a side at depth zero, and
  three at depth one. All four of its ordinary neighbours therefore
  exist. If the light point is not bent, equation (1) of §2 of the
  component proof gives precisely two **nonaxial** overlaps, so it
  has depth at least three on every side (depth two loses an axial
  point). Thus the ordinary component analysis and its forced three-
  or four-point bars are valid.
* The middle $v$ of any special three-point bar is adjacent to its
  non-bent light endpoint and has depth at least two everywhere.
  In particular both perpendicular neighbours of $v$ used in §3 exist.
  When the proof forces $y_\pm=v\pm4e$ in the perpendicular direction
  $e$, these are actual witnesses in $D$, hence in $R$.
* For either donor $y_\pm$, the two lateral neighbours parallel to
  the bar are inside the rectangle: they have the along-bar coordinates
  of the endpoints and the transverse coordinate of the donor. These
  are exactly the neighbours whose witnesses are required in §4.
  The isolation argument simply excludes any candidate neighbour
  that is selected; an absent neighbour presents no difficulty.
* Transfers now sum over the finite selected set, so conservation
  requires no periodicity.

These checks cover each invocation of domination in the local argument.
Consequently (2) gives $23M-2N\ge B+J$.

## 2. A signed boundary weight

The motivation for the weights is one-dimensional. Far from corners
consider the outermost line and the line at depth three. A centre at
depth $0,1,2,3$ covers respectively $3,2,2,1$ points of the outer line
and $1,2,2,3$ of the second line. Thus three times the first count
minus the second is $8,4,4,0$, bounded by four times the number
$5,3,1,0$ of lost incidences. The negative weight lets overlap beyond
multiplicity two pay for unusually crowded boundary patterns.

For an interior site let $i,j$ denote its distances to the nearer
vertical and nearer horizontal sides, respectively, starting at zero.
Give every point outside $R$ weight $w=-4$. For points in $R$ use
the following rule:

- If $0\le i,j\le3$, use the entry in row $i$, column $j$ of
$$
\begin{pmatrix}
13&5&0&0\\
5&3&1&0\\
0&1&0&0\\
0&0&0&-1
\end{pmatrix}.
$$
- Otherwise give weight $3$ when $\min(i,j)=0$, weight $-1$ when
  $\min(i,j)=3$, and zero otherwise.

For every $u\in R$,
$$
 \sum_{x\in T(u)}w(x)\le0. \tag{3}
$$
For transparency here is the complete table of the **negative** of
that sum, with both depth indices ordered as $0,1,\ldots,6,\ge7$:
$$
\begin{pmatrix}
17&20&15&2&9&15&15&12\\
20&21&0&0&8&10&8&8\\
15&0&0&0&1&0&0&0\\
2&0&0&1&0&0&0&0\\
9&8&1&0&2&3&3&2\\
15&10&0&0&3&4&3&2\\
15&8&0&0&3&3&2&1\\
12&8&0&0&2&2&1&0
\end{pmatrix}.
$$
To reproduce a table entry in the inward quadrant, use the weight
rule above with negative coordinates assigned $-4$, and add the
weights at $(i,j)$, $(i\pm3,j)$, $(i,j\pm3)$,
$(i\pm1,j\pm2)$ and $(i\pm2,j\pm1)$ (independent signs), then negate.
The table is exhaustive because a site of depth at most six has
opposite depth at least seven, so no opposite side can affect the
weight at any of its 13 tested positions. At depth at least seven,
both sides are irrelevant along that axis. In particular a single
representative depth seven suffices.

## 3. Summing

Summing (3) over selected centres gives
$\sum_{x\in R}\mu(x)w(x)\le4B$. For nonnegative weights use
$\mu\ge1$; for the only negative interior weight, $-1$, use
$\mu\le2+(\mu-2)_+$. Thus
$$
4(B+J)\ge 4B+J\ge
\sum_{x\in R}\bigl(w(x)+\min(w(x),0)\bigr).
$$
Each $4\times4$ corner contributes $28-2=26$. Outside the corners
each side of length $s$ contributes $(s-8)(3-2)=s-8$. The total is
$4\cdot26+2(m-8)+2(n-8)=2(m+n)+72$. Combining this with (2) proves (1).

The small signed table was found using a linear/integer programming
search. Its proof is the explicit finite sum (3), not a solver bound.
The accompanying standard-library script `boundary_lower.py`
recomputes the table directly in a $16\times16$ rectangle.

