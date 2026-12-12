# The two component bounds without ladder decomposition

**Status: UNVERIFIED as an independent exposition.** This note describes the local argument underlying the Lean component lemmas. It is not a claim about official acceptance of the full grid conjecture.

## Statement

Take a rectangular grid of width and height at least three. Partition its occupied sites $O$ into $T$ of occupied degree at most one and $P$ of occupied degree three. Suppose $P$ has a perfect matching with no two opposite sides of a unit square matched. This last condition follows from uniqueness by flipping those two sides. Missing positions count as vacant directions, not as blank sites.

Fix a component $K$ of the induced graph on $P$. Let $H$ count vertical edges from $K$ to $T$ minus vertical edges from $K$ to blanks, and $V$ the analogous horizontal difference. Let $L,R$ count vertical $KT$ incidences whose endpoint in $K$ has a left or right vacancy, respectively.

**Claim.** $H\le0$ or $V\le0$. Also $H\le2L$ and $H\le2R$, with the analogous inequalities after transposing. No parity is required for this claim.

## 1. Boundary runs

Call a unit square full when all its sites lie in $P$. A $PP$ edge on no full square has opposite perpendicular vacancies: on each side at least one of the two neighboring positions is vacant, since otherwise both neighbors would be occupied with degree at least two, hence in $P$. This accounts for both vacancies.

Every boundary $P$ lies on a full square. Otherwise the vacancy rule applied to its matching edge forces that edge along the boundary, where its endpoints would have the same vacancy. Adjacent boundary $P$ sites always form a full square with their inward neighbors, which are occupied and adjacent.

Every maximal boundary run of $P$ sites has length at least four. A run has length at least two by the preceding paragraph. Its extensions are singletons, because grid corners cannot be in $P$ and a boundary $P$ uses all three real neighbors. Thus the sites just inward of the extensions are vacant. Length two forces the two boundary sites to match each other, since matching both inward is forbidden. Their inward neighbors then cannot match each other either, and matching both farther inward is forbidden. For length three, the middle of row two already has three occupied neighbors. If the boundary middle matches inward, the two tips must also match inward, a contradiction. If it matches left, the right tip must match inward and the middle of row two is forced left, again a contradiction. Reflection covers the other choice.

## 2. A degree count on the square core

Write $p,e,b$ for the vertex, edge and boundary-vertex counts of $K$. Its $KT$ incidence count is $3p-2e$, and it sees $p-b$ actual blank incidences. Thus $H+V=2p-2e+b$.

Let $C$ be the sites of $K$ on full squares. If $C$ is empty, the vacancy rule forces every $PP$ edge in $K$ onto the same axis, starting from any matched edge. The component avoids the boundary. Transversely each site sees a singleton and a blank, proving one excess is zero.

Otherwise each vertex of $C$ has at least two neighbors in $C$. At least $b$ distinct vertices have three. Indeed, charge each nontip of a boundary run to itself and each tip to the inward neighbor of the next site along the run. Both rows of every three consecutive run sites are in $C$, so these charged vertices have two neighbors along the run direction and a third perpendicular to it, all in $C$. Tips at the two ends of the same run use distinct sites by the length bound. Tip charges are off that pair of parallel boundaries; two different runs on the same boundary cannot share one. Sharing across opposite boundaries would require two perpendicular neighbors in addition to the two parallel ones. Sharing across adjacent boundaries would require both horizontal and both vertical neighbors. Both violate degree three.

Every vertex of $K\setminus C$ has an edge to a site one step closer to $C$ in $K$. The chosen edges are distinct, since two opposite choices would have to decrease distance both ways. None is internal to $C$. Thus
$$
2e\ge 2|C|+b+2(p-|C|)=2p+b,
$$
so $H+V\le0$.

## 3. Cancel straight-edge terms

Put $x_z=1,-1,0$ for left, right and vertical vacancies. Let $d_z$ count vertical $P$ neighbors, $b_z$ indicate a top or bottom row, and $q_z=\mathbf1_{x_z=0}d_z-b_z$. An inward $P$ neighbor exists on either of those rows, so $q_z\ge0$. If $x_z\ne0$, both vertical neighbors are occupied; otherwise one is occupied, the other vacant. Counting gives
$$
J=L-R=\sum_{z\in K}x_z(2-d_z),\qquad
H=L+R-\sum_{z\in K}q_z.
$$
For each vertical $PP$ edge $zu$ on no full square, subtract $(2\mathbf1_{zu\in M}-1)(x_z+x_u)=0$ once. If $f_z$ counts the vertical $PP$ edges at $z$ on at least one full square and $m_z$ counts the matched ones off all full squares, this gives
$$
J=\sum_{z\in K} j_z,\qquad j_z=x_z(2-f_z-2m_z).
$$
For $x_z\ne0$, a horizontal matching edge must lie on a full square by the vacancy rule. Thus $f_z=0$ forces $m_z=1$; $f_z=2$ forces $m_z=0$. Only $f_z=1$ contributes: then $z$ is on a unique full square, and $j_z=x_z$ if matched inside that square and $-x_z$ otherwise.

## 4. Pay one sign at a time

Fix $s\in\{1,-1\}$. Each $z$ with $j_z=s$ requests one unit from its square's horizontal neighbor $v$. That neighbor has a vacant vertical direction opposite the square: otherwise the occupied vertical continuation at $z$ and the one at $v$ would make another full square. It is on the same nonboundary row as $z$, with a vertical $P$ neighbor, so $q_v=1$.

At most two requests meet at $v$. If two do, their squares use the same second row because $v$ has only one occupied vertical neighbor. Their vacancy signs are opposite; orient the picture so $a$ is matched inside its square and $b$ outside:
~~~
a   v   b
A   u   B
~~~
If $aA$ were matched, $v$ would be forced to match $u$, a flip. Hence $av$ is matched. The pair $uA$ would also flip, forcing $uB$. Now $A$ matches outside. If vertically, the board extends beyond the second row. If horizontally, its mate has a vacancy toward the first row at the horizontal vacancy of $a$, so degree three again forces the board to extend beyond the second row. Therefore $q_u=1$.

Neither neighbor can request $u$ for this sign: $A$ would have to match $a$ or $u$, both occupied by their mates, and $B$ would have to match vertically outward. Transfer one excess request from $v$ to $u$. No other transfer can reach $u$, since its two horizontal neighbors are occupied and hence $v$ is its only vertical $P$ neighbor.

Thus $sJ\le\#\{z:j_z=s\}\le\sum q_z$ for each sign. These are separate bounds, not a simultaneous allocation. Substitution proves the two inequalities for $H$; transposition gives those for $V$.

## Provenance

The component and port formulation comes from the project's [odd-grid candidate](https://github.com/huyueyang095-lab/-AI-Mathematical-Research/blob/7773d1453035d5825304bb7219b18386708f3eb5/proofs/001-subquorum-grids/odd-odd-component-port-proof.md). The boundary count and edge cancellation build on the [local draft](https://github.com/huyueyang095-lab/-AI-Mathematical-Research/blob/f6c5a23d13d3b2e72a78ca9b6d2acc01df9c3e9d/research/001-subquorum-grids/component-budget-local-proof.md). The square-core argument and signed two-row transfer follow the subsequent formalization. See also [Ma, Sahbi and Zhang, §7](https://arxiv.org/html/2609.25128v4#S7) and [Zhang and Ma, row profiles](https://github.com/the-omega-institute/subquorum-colorings/blob/48728b42d39ab3de5de251c61da5a404ec418a69/docs/GRID_PROFILE_PROOF.md) for the underlying question and counting method.
