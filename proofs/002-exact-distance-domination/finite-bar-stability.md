**Status: AI-REVIEWED.** This note depends on the [component proof](exact-density-independent-rederivation.md) and its [stability appendix](bar-stability.md). The boundary changes were checked independently. No priority claim.

# A version of stability with a finite boundary

Let $R$ be a finite grid rectangle, $D\subseteq R$ an exact-distance-three dominating set, $N=|R|$, $M=|D|$ and $G=23M-2N$. Let $L$ count those members of $D$ not in ordinary components that are straight bars of exactly four points. For $u\in D$, take $T(u)$ as a full 13-point set in $\mathbb Z^2$. Put
$$
m(x)=|\{u\in D:x\in T(u)\}|,\qquad
B=\sum_{u\in D}|T(u)\setminus R|,\qquad
J=\sum_{x\in R}(m(x)-2)_+.
$$
Here $B$ counts incidences, not distinct exterior points. We claim
$$
L\le3(G-B). \tag{F}
$$

Use the exterior-incidence accounting of the accompanying finite-boundary argument:
$$
O^*(u)=\{x\in T(u):x\notin R\text{ or }m(x)\ge2\},\qquad h^*(u)=|O^*(u)|.
$$
Mark $u$ only if $T(u)$ contains an **interior-to-the-rectangle** site $x\in R$ of multiplicity at least three, with the sides of $R$ included in this convention. Let $b(u)$ denote this indicator. By double counting,
$$
\sum_{u\in D}(h^*(u)-3)=G-B-J,\qquad \sum_{u\in D}b(u)\le3J.
$$
Indeed, the sum of $h^*$ is $B$ plus $\sum_{x\in R:m(x)\ge2}m(x)$, and $13M-N=B+\sum_{x\in R}(m(x)-1)$. Thus the total budget $3(h^*-3)+b$ is at most $3(G-B)$. The transfers in the stability appendix apply with this budget. We detail the boundary checks below.

## Thin vertices and intersections

Depth means integer distance to a side, starting at zero. At depths $0,1,2$ a center loses at least $5,3,1$ sites of $T$, respectively, so a thin vertex ($h^*\le2$, or $h^*=3$ and unmarked) has all four ordinary neighbors in $R$. Every full intersection $T(u)\cap T(z)$ still counts towards $h^*(u)$, including its exterior sites.

For $h^*\le2$ the original light-vertex proof therefore applies. A non-bent light vertex has only the two nonaxial overlaps of (1) of the component proof; hence its depth is at least three on every side, because at depth two it would also lose an axial site.

Now let $u$ be non-bent with $h^*=3$ and unmarked. It has a witness $z$ at distance 2 or 4 for at least one unselected neighbor. Its intersection must be a two-point pair by the table in §2 of the component proof. At depth one this is impossible: the three exterior points already exhaust $O^*(u)$, and the two points in the pair cannot both be beyond that side. In fact their vector sum relative to $u$ is $z-u$; two sites beyond a depth-one side would have total outward displacement at least four, whereas $z\in R$ has outward displacement at most one. Thus $u$ has depth at least two on every side. At such depths every possible two-point pair in the table is contained in $R$, since neither coordinate displacement exceeds two. Any further distance-2 or distance-4 witness would now produce a disjoint pair, by absence of a mark, and the same is true of a distance-3 partner since its intersection is the pair of selected points themselves. This proves the uniqueness and exclusions used for non-bent thin points. In particular every special bar starts at a thin point of depth at least two everywhere.

## Three-point bars and donors

In a special three-point component the thin non-bent point is an endpoint, by the exclusion of non-bent thin middle points in the stability appendix. Its middle neighbor therefore has all four ordinary neighbors in $R$. Any forced perpendicular witnesses $y_\pm$ are genuine members of $D$. Absence of a potential neighbor outside $R$ creates no issue when excluding selected neighbors to show isolation.

For a three-point component of total $h^*\le9$, the stability appendix first forces an endpoint $c$ with $h^*(c)=2$. The other endpoint has $h^*\le3$, and the normal donors are isolated by (1) at $c$. If the total is eight, §4 of the component proof uses only the two lateral neighbors of each donor, parallel to the bar. These are in $R$: their along-bar coordinates are the endpoints' and their transverse coordinate is the donor's. The geometric proof therefore gives $h^*\ge5$ at both donors.

In §4 of the stability appendix the argument that a donor has $h^*\ge4$ uses all four of its neighbors. This argument applies unchanged if its depth is positive everywhere. If it lies on a side, already $h^*\ge5$ from the exterior sites. Moreover, such a boundary donor can serve at most one special bar: the donor's two lateral neighbors must lie in $R$, so the bar must run parallel to that side, and its middle must be four steps inward.

Finally, if a donor serves $r=2$ or $3$ bars, it has positive depth on every side. Each of the $r$ overlap pairs with the corresponding middle points lies in $R$. The pair sits halfway between two sites in $R$ in the axial direction, with a transverse offset of just one from the donor. An extra witness forced by one of the remaining ordinary neighbors contributes at least two overlaps. If $h^*<2r+2$, it must share one of those $r$ pairs' sites, which is an **in-rectangle** triple site. This is precisely where a mark was used in the budget for $r=2,3$; no mark is needed for $r=1,4$.

All other payments depend only on ordinary selected adjacency and lower bounds on full geometric intersections. They are unchanged. Summing over the finite selected set proves (F). No periodic extension is used in this argument.
