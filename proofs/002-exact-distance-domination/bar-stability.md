**Status: AI-REVIEWED.** The quantitative bound received independent review. No priority claim. All section references below are to the [accompanying component proof](exact-density-independent-rederivation.md) unless indicated otherwise.

# Stability of the four-point bars

**Proposition.** Let $D$ be a doubly periodic exact-distance-three dominating set of $\mathbb Z^2$. In one period of $N$ lattice sites let $M$ be the number of selected sites and $L$ the number of selected sites whose **ordinary grid component** is not a straight bar of exactly four points. Then
$$
L\le 3(23M-2N). \tag{S}
$$
In particular, at density $2/23$ the selected points form whole four-point bars, and the 46-site coverage regions of these bars tile the lattice without overlaps. This is a statement about periodic equality, not about every nonperiodic set of limiting density $2/23$.

The proof below strengthens the same overlap count as [Das, Das and Sadhukhan, §3](https://arxiv.org/html/2607.29648v2). It uses the geometry and tables of §§2–4 of the component proof. All components, incidences and transfers are taken in the infinite lattice and counted per period, as in §§1 and 5.

## 1. The two sources of slack

Use $T,m,O,h,H$ of §1. Mark a selected point $u$ if $T(u)$ contains a site of multiplicity at least three. Write $b(u)\in\{0,1\}$ for the mark indicator and put
$$
B=\sum_{\substack{x\in F\\m(x)\ge3}}(m(x)-2),\qquad G=23M-2N.
$$
Since $m\le3(m-2)$ when $m\ge3$, counting incidences with marked sites gives
$$
\sum_{u\in D\cap F} b(u)\le 3B,\qquad
G=H-3M+B.
$$
The second identity follows by subtracting $H$ from $2\sum_x(m(x)-1)$ in §1. Thus the total budget available at the selected points,
$$
a(u)=3(h(u)-3)+b(u),
$$
sums to at most $3G$. We show that this budget suffices to pay one unit for each point counted by $L$. Negative budgets are included in every component total.

## 2. A slightly broader class of light points

For this appendix only, call $u$ **thin** if $h(u)\le2$ or if $h(u)=3$ and $b(u)=0$. A thin point that is not bent still lies in a straight component of length three or four. For $h\le2$ this is §2. For $h=3$ and $b=0$, the intersections $T(u)\cap T(z)$ for other selected $z$ are pairwise disjoint; otherwise their common site has multiplicity at least three. If there is no selected $z$ at distance 2 or 4, every ordinary neighbor is selected and $u$ is bent. Otherwise there is exactly one such $z$, with a two-point intersection, by the table in §2. The only possible displacement up to symmetry for a non-bent $u$ is $(2,0)$ and the intermediate point is selected. There is no selected point at distance 3, since that would require two more overlaps. The component argument of §2 needs only the exclusions at distances 2, 3 and 4, so it applies unchanged.

Call components containing a non-bent thin point **special**. A special four-point bar has total $h$ at least 12 by §3; hence its total budget is nonnegative, and no payment is required for it. In a special three-point bar the middle point has $h\ge3$ by the same reasoning as in §3. Also, each endpoint has $h\ge2$ by the overlap of the two endpoints.

## 3. Which three-point bars need support?

A three-point bar with total $h$ at least 10 can pay all three units from its own budget. We consider only special three-point bars of total $h\le9$.

First, there must be an endpoint of $h=2$. Otherwise all three points have $h=3$. A non-bent thin member cannot be the middle point, since §2 of this appendix would require an extension of the bar. Thus some endpoint $c$ is unmarked and has $h(c)=3$. By §2 of this appendix it has no selected point at distance 3. As in §3 of the component proof, the other endpoint $w$ cannot have a selected point at distance 3 either: such a point cannot belong to $T(c)\cap T(w)$, and it would raise $h(w)$ to at least 4. The middle point $v$ then has $h(v)\ge4$ by the two forced witnesses at its perpendicular axial displacements of length four. This contradicts the total of nine.

Now set $c=(-1,0)$ with $h(c)=2$, $v=(0,0)$ and $w=(1,0)$. We claim $h(w)\le3$. The only other possibility under the budget constraint is $h(w)=4$, $h(v)=3$. A selected point at distance 3 from $w$ cannot be in $T(c)\cap T(w)$ by (1). Thus there can be at most one such point: two would add those two points and $w$ to the existing two overlaps.

Consider the witnesses for $(0,\pm1)$. No point of distance 2 from $v$ is possible: the two horizontal ones would extend the component, and each other one is at distance 3 from $c$ or is a lateral neighbor of an endpoint. A witness at distance 4 from $v$ cannot have negative first coordinate, since then it is at distance 3 from $c$. If its first coordinate is positive, it is at distance 3 from $w$. Each distance-four witness covers at most one of $(0,\pm1)$. Hence at least one witness must be axial, say $(0,4)$ by reflection. Its overlap at $v$ consists of $(\pm1,2)$. The opposite witness is one of
$$
(0,-4),\quad(1,-3),\quad(2,-2),\quad(3,-1).
$$
The $(2,-2)$ option gives four overlaps by itself. Each other option gives two overlaps disjoint from $(\pm1,2)$, by the table in §2 of the component proof. This contradicts $h(v)=3$ and proves the claim.

We are now exactly in the situation of §3 with $h(c)=2$ and $h(w)\le3$. Both $y_\pm=(0,\pm4)$ are selected. Both are isolated: each of their ordinary neighbors is at distance 4 or 6 from $c$ and is excluded by (1). The total $h$ of this bar is 8 or 9. Request three budget units from **each** of $y_\pm$ if it is 8, and $3/2$ units from each if it is 9. Indeed the initial total $3(\sum h-9)$ is then $-3$ or 0, so these requests suffice to pay three units, even ignoring marks. When the total is 8, both donors have $h\ge5$ by §4.

## 4. Paying for the requests at isolated points

We use a small observation: **if $y$ is isolated and there is a selected point at an axial displacement of length four, then $h(y)\ge4$.** Put the given point at $(0,-4)$ relative to $y$. Its overlap pair is $(\pm1,-2)$. If $h(y)\le3$, any other selected point at distance 2 or 4 must have a two-point intersection meeting this pair. By the table in §2 the only possible further displacements and their one new overlap each are
$$
(\pm2,0)\mapsto(\pm1,2),\quad
(\pm3,-1)\mapsto(\pm2,1),\quad
(\pm1,-3)\mapsto(\pm2,-1).
$$
These six new overlaps are all distinct, so at most one further displacement can occur. The given point witnesses only the lower neighbor. None of the six possible further displacements witnesses all three remaining neighbors. This contradicts isolation and proves the observation.

Now fix an isolated point $y$ that receives requests from $r$ special bars, $1\le r\le4$. Each middle point is a distinct axial displacement of length four. The $r$ pairs of overlaps at $y$ from these centers are disjoint, so $h(y)\ge2r$. If $r<4$ and $h(y)<2r+2$, then $b(y)=1$: these $r$ centers witness just $r$ of the four ordinary neighbors of $y$, so another witness at distance 2 or 4 must contribute at least two overlaps, and those cannot be disjoint from the previous $2r$.

The following cases check that $a(y)$ pays both for $y$ itself and its requests.

* $r=1$. If $h=4$ the request is at most $3/2$ by §4 of the component proof; $a\ge3$ suffices. If $h\ge5$, $a\ge6$ suffices even for a request of three.
* $r=2$. If $h=4$, both requests are at most $3/2$ and $b=1$, so $a=4$ suffices. If $h=5$, then $b=1$ and $a=7$ suffices even for two requests of three. If $h\ge6$ the budget is at least nine.
* $r=3$. If $h=6$ then $b=1$ and $a=10$ suffices; if $h\ge7$ the budget is at least twelve. The maximum demand including $y$ is ten.
* $r=4$. Here $h\ge8$, so $a\ge15$ and the demand is at most thirteen.

These donors are singletons; no ordinary neighbor can ask them for credit.

## 5. All other points

It remains to pay for points outside the special bars and outside the isolated donors of §4 of this appendix. A point with $h=3$ that is marked pays for itself with its mark. A point with $h\ge4$ can pay for itself from $3(h-3)$. Every thin point among the remaining points is bent. Ignore its mark, if present, and ask its selected ordinary neighbors in equal shares for $3(4-h)$ units. This makes its final budget at least three, more than the required one. If $h\le1$ it has four such neighbors, so it asks at most three units from each. If $h=2$ or 3 it has at least two, so again each request is at most three.

Each donor has $h\ge6$ by the diagonal pair argument of §5 of the component proof. It can have at most **two** requesters: two perpendicular requesters would themselves be diagonally opposite in a unit square, forcing $h\ge6$ for each and contradicting thinness. Thus the donor starts with at least nine units and pays out at most six. It keeps at least three. These requests neither cross ordinary components nor reach the isolated donors. This accounts for every point, and summation over a period proves (S).

At equality $G=0$, the estimate forces $L=0$. Each four-point bar has a coverage region of size 46 by §6 of the component proof. Over a period the sum of those sizes, counted by translates, is $46M/4=N$. The regions cover every point and therefore cover each point exactly once. This gives the claimed tiling.
