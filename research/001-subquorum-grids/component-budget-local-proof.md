# Local proof of the component inequalities for the rectangular grid

**Status: UNVERIFIED.** This is a proposed replacement for the component analysis in Sections 2–4 of the [odd-grid candidate](https://github.com/huyueyang095-lab/-AI-Mathematical-Research/blob/7773d1453035d5825304bb7219b18386708f3eb5/proofs/001-subquorum-grids/odd-odd-component-port-proof.md). It has not been independently reviewed or compiled as a Lean proof. The conditional reduction in §6 below does not verify its missing premise. No resolution or priority claim is made.

## 1. Statement

Take a full rectangular grid of width $w\ge3$ and height $h\ge3$. Both restrictions matter in the boundary count below. No parity restriction is needed in this note. Write $O=T\sqcup P$ for the occupied sites. Assume:

* Each site in $T$ has at most one occupied neighbor.
* Each site in $P$ has exactly three occupied neighbors.
* $M$ is a perfect matching of the graph induced by $P$, and **no unit square has two opposite sides in $M$**.

The last condition follows from uniqueness of the perfect matching: two opposite matched edges can be replaced by the other two. The argument here uses just the stated local condition. Missing grid neighbors are vacant directions, but only real unoccupied sites count as blanks.

Fix a component $K$ of the graph induced by $P$. A vertical edge joining $K$ to $T$ contributes $+1$ to $\Delta_H$; one joining $K$ to a blank contributes $-1$. Other edges contribute zero. Define $\Delta_V$ by transposition. Let $N_L,N_R$ count the vertical $PT$ incidences at $K$ whose $P$ site has a left or a right vacancy, respectively. If there are two such incidences at one site, count both. The $T$ site already sees the $P$ site, so the two positions one step toward that vacancy are both vacant (or outside). Thus these are precisely the vertical pairs counted by the two Lean candidate sets.

**Claim.** At least one of $\Delta_H,\Delta_V$ is nonpositive, and
$$
\Delta_H\le 2N_L,\qquad \Delta_H\le 2N_R.
$$
The transposed inequalities also hold. These are exactly the requirements of §6.

## 2. Local geometry and the boundary

Call a unit square full if all four sites lie in $P$. Each $P$ site has precisely one vacant direction. A $PP$ edge on no full square has opposite vacancies perpendicular to the edge. Indeed, on either side of the edge, the two neighboring positions cannot both be occupied: if they were, they would each have two occupied neighbors, hence would both lie in $P$. This accounts for both vacancies, one on each side.

No corner of the rectangle belongs to $P$. Every boundary $P$ site belongs to a full square: otherwise its matched edge, by the preceding rule, would be parallel to the boundary, with the mate on that boundary having the identical outward vacancy. Two neighboring $P$ sites on a boundary automatically give a full square there, since their two inward neighbors are occupied and adjacent, and therefore in $P$.

**Boundary run lemma.** Every maximal consecutive run of $P$ sites on one boundary has at least four sites.

It suffices to inspect the top edge. A run has length $L\ge2$ by the full-square property. Its two extensions along the boundary exist and are singletons: the run excludes the corners, its tips are saturated, and it is maximal. The $L$ sites immediately inward are in $P$. The two horizontal extensions of this second row are blank, since the boundary singletons already have a neighbor each. Interior sites of the second row have no inward continuation, as they already have three occupied neighbors.

* If $L=2$, the two boundary sites must match each other or both match inward. The latter is a forbidden flip. In the former case the next two sites must either match each other or both match farther inward. Either possibility also gives a flip. If one of the proposed edges is missing, that possibility is simply unavailable.
* If $L=3$, only the two tips of the second row can match outside the six sites. Their number of external matches is even, because all other matches cover two of the six sites. With two external matches the remaining graph is a three-leaf star and has no perfect matching. With none, an internal matching of the $2\times3$ rectangle has a flip: the first column either matches across its rung, leaving a $2\times2$ rectangle, or its two sites both match horizontally into the second column.

This proves the lemma on all sides.

## 3. One nonpositive direction

Let $p=|K|$, $e=|E(K)|$, $b$ the number of boundary sites of $K$, and $F$ the number of full unit squares in $K$. Counting $PT$ and real $P$-blank incidences gives
$$
\Delta_H+\Delta_V=(3p-2e)-(p-b)=2p-2e+b.
$$
We have $e\ge p-1+F$. To see this without cycle-space machinery, delete the upper horizontal side of every full square. These $F$ sides are distinct. Each deleted edge still has a detour in the remaining graph: use the other three sides, replacing a deleted lower side recursively by the same construction at a strictly lower level. No vertical edge is deleted. Connectivity is preserved, so $e-F\ge p-1$.

If $F>0$ then $2F-b\ge2$. For $b=0$ this is immediate. Otherwise take all runs on all sides belonging to $K$. Their total length is $b$. Each run of length $L$ accounts for $L-1$ distinct full squares. No square is counted twice: two adjacent boundary sides would force a grid corner in $P$, and two opposite boundary sides would require a dimension of two. By the run lemma each run contributes at least $2(L-1)-L\ge2$ to this lower bound on $2F-b$. Consequently $\Delta_H+\Delta_V\le0$.

If $F=0$, the non-square edge rule and the matching imply that $K$ is a straight segment: at each vertex all $P$ neighbors lie on a common axis, which propagates along the component. Its length is even by the matching. It is disjoint from the boundary. Both ends have singleton extensions along the axis. At each site the two transverse positions are a singleton and a real blank, with vacancies alternating along the segment. The two excesses are therefore $2$ and $0$ in some order. For the direction of excess $2$ there is exactly one end incidence of each sign, so the quota inequalities hold too.

## 4. Cancel the non-square edges without following strings

Write $x_p=1$ for a left vacancy, $-1$ for a right vacancy, and $0$ for a vertical vacancy at site $p$. Let $d_v(p)$ count its vertical $P$ neighbors and let $b_H(p)$ indicate the top or bottom row. Put
$$
q_p=\mathbf1_{x_p=0}\,d_v(p)-b_H(p),\qquad Q=\sum_{p\in K}q_p.
$$
All $q_p$ are nonnegative: a site on either horizontal boundary has an inward $P$ neighbor by §2. When $x_p\ne0$, both vertical neighbors are occupied; when $x_p=0$, one is occupied and one vacant, with a missing position counted only via $b_H(p)$. Hence
$$
J:=N_L-N_R=\sum_{p\in K} x_p(2-d_v(p)),\qquad
\Delta_H=N_L+N_R-Q.
$$
It suffices to show $|J|\le Q$.

Let $E_0$ consist of the vertical $PP$ edges of $K$ not on any full square. Let $m_e$ indicate membership in $M$, let $d_{v,\square}(p)$ count vertical $PP$ edges at $p$ on at least one full square (each edge just once), and let $m_0(p)$ count incident matched edges from $E_0$. By §2, $x_p+x_q=0$ for $pq\in E_0$. Subtracting zero and collecting endpoint contributions gives
$$
\begin{aligned}
J&=\sum_{p\in K} x_p(2-d_v(p))
   -\sum_{pq\in E_0}(2m_{pq}-1)(x_p+x_q)\\
 &=\sum_{p\in K}x_p\bigl(2-d_{v,\square}(p)-2m_0(p)\bigr).
\end{aligned}
$$
This avoids a decomposition into connecting strings, including its endpoint and parity cases.

A site belongs to at most two full squares. If two, they must share an edge there: diagonally opposite squares force four occupied neighbors. A full square cannot have neighboring full squares across perpendicular sides, for the same degree reason. The edge-connected groups of squares therefore run straight, and are vertex-disjoint.

A site on no full square contributes zero to the last sum: if $x_p\ne0$, its matching edge must be a non-square vertical edge. A site shared by two squares contributes zero as well: either $x_p=0$ or $d_{v,\square}(p)=2$. For a site on exactly one full square, called a corner below, the contribution is
$$
j_p=x_p(1-2\epsilon_p),
$$
where $\epsilon_p$ indicates that it matches outside its square group. Indeed, for nonzero $x_p$ the only occupied outside direction is vertical, and this edge, if matched, belongs to $E_0$. Thus $J$ is the sum of these corner values.

## 5. Pay each corner contribution locally

**Squares without a lateral full neighbor.** This includes isolated squares and every square in a vertical group. Inspect the two rows separately. A row shared with a further square has no corners. At an unshared row, both sites are corners, and at most one has nonzero $x$: otherwise both would extend vertically, generating another full square there. If exactly one has nonzero $x$, the row cannot be on a horizontal boundary. The other corner has $x=0$ and a vertical $P$ neighbor, giving $q=1$. This covers the absolute contribution of the row. Shared rows are never charged.

**Horizontal groups.** Each such group has two rows and $L\ge3$ columns of sites. Each interior column consists of two sites with vertical vacancies, since both already have their horizontal neighbors and the other site of that column. At either end at most one corner has $x=0$, since two horizontal extensions would form a further full square.

If the group touches the top or bottom row, that side is a maximal boundary run, so $L\ge4$. Each end has a boundary corner with $x=0$, and contributes in absolute value at most one. Pay it from the nonboundary site of the nearest interior column, which has $q=1$. These two interior columns are distinct. The two rows cannot both be horizontal boundaries because $h\ge3$.

Otherwise every corner with $x=0$ has $q=1$. At an end with one such corner, that unit covers the other corner. At an end with both $x$ values nonzero, the signs of $x$ are the same, so the contributions cancel if their external-match indicators differ. This leaves only the case of two nonzero $x$ values and equal external-match indicators at one end.

For that exceptional end, the number of matched horizontal edges into the second column is even, since either zero or two corners match externally and a rung uses two vertices. It cannot be two, by the no-flip condition, so it is zero. Column two is interior; it must match on its rung, since two matches to column three again give a flip. If $L\ge4$, column three is interior too; it cannot match on its rung next to a matched rung, and two matches into column four are forbidden. Thus $L=3$. Neither outer column can use its rung next to the matched middle rung. All four corners match externally.

**Count this exceptional group once, not end by end.** Write $k_L,k_R$ for the numbers of zero-$x$ corners on the two ends. All nonzero $x$ on the left are $+1$ and on the right $-1$. The sum of the four $j_p$ is $k_L-k_R$. Its absolute value is at most $k_L+k_R$, covered by the zero-$x$ corners. Treating the two ends independently in this case would miss their cancellation.

All charged sites belong to disjoint square groups, and no site is charged twice within a group. The triangle inequality now gives $|J|\le Q$. This proves both horizontal inequalities. Reflecting across the diagonal gives the vertical ones.

## 6. Lean checkpoint and remaining work

The proof above is analytic. It is intended to discharge the remaining component premise for dimensions at least three. In the project workspace the stable modules are:

| Module file under the Sahbi directory | Verified local role |
| --- | --- |
| Crossing.lean | Two transverse unit-step lattice connections meet; repeated sites and boundary contacts are allowed. |
| PortGeometry.lean | Opposite port traversals on separated bridge supports are incompatible after doubling coordinates. |
| PortCut.lean | Select a whole side of each packet by reachability from the left exterior. In the absence of a traversal the selected ports inject into blank pairs. |
| Incidences.lean | Components as reachable sets, transpose, and the exact sum of vertical pair weights. |
| PacketAssembly.lean | Construct all packets from actual pairs. The theorem **board_alternative** assumes only the singleton, support and component conditions stated in its type. |
| LiftGrid.lean | Zero-based map from the fixed grid type into integer pairs, preserving edges, singleton restrictions, rows, columns and total weight. Requires Sahbi.Local. |
| OddReduction.lean | The theorem **Sahbi.Crossing.odd_goal_of_budgets** derives the odd-dimensional goal conditionally on **ComponentLaw**. Requires Sahbi.Closing as well as LiftGrid and PacketAssembly. |

The outstanding formal statement is **ComponentLaw S** under the hypotheses **controlled Adj S** and **uniquePerfect Adj S M**. For each endpoint $u$, its set $K$ is the points reachable from its lifted coordinate by paths through lifted endpoints. **LocalBudgets** contains the alternative of §3 and the two pairs of quota inequalities. The proof should use the existing path cases when one dimension is one. The dimension-two cases need no extension of this note. For $m,n$ both odd and at least three, first derive the no-flip property from the matching, then formalize §§2–5. The even-dimension routing proof is a separate task.

For local replay, use Lean 4.35.0 and the registered Mathlib revision 56a005855ea17e0b0958f73ec801ae140b0a1679. The checking drivers are named Check followed by the module basename and the .lean extension, and must stay outside the proof modules. The locally compiled modules prove conditional theorems only. No official proof receipt has been obtained.

## Sources

The problem and the original periodic construction are from [Sahbi, version 1, pp. 5 and 8](https://arxiv.org/pdf/2609.25128v1#page=5); see also [Ma, Sahbi and Zhang, version 4, §7](https://arxiv.org/html/2609.25128v4#S7). The incidence method builds on [Zhang and Ma, Uniform grid bounds from row profiles](https://github.com/the-omega-institute/subquorum-colorings/blob/48728b42d39ab3de5de251c61da5a404ec418a69/docs/GRID_PROFILE_PROOF.md) and the project candidate linked at the top. The cancellation over non-square edges, the boundary-run count, and the local no-flip case analysis are proposed simplifications for this formalization.
