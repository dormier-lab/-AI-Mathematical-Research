# A local proof of the two side quotas

**Status: UNVERIFIED exposition; the stated local quota theorem has a Lean proof.**
This is a replacement for §4 of the [odd-by-odd component-port candidate](odd-odd-component-port-proof.md), not a verification of the full target or a priority claim. It proves (3) and the signed cancellation behind (5) without classifying maximal ladders or enumerating long strings. The Lean source is the chain ending at `Sahbi.Crossing.Board.quota`. The final theorem requires only the normalized board and a subset of its matched sites closed under adjacency to matched sites. In particular no parity or lower bound on dimensions is needed for this step.

## 1. Loads and the real boundary

Use the normalization of §1 of the candidate. A site is occupied if in $O=P\sqcup T$. Each $P$ site has exactly three occupied neighbours, each $T$ site has at most one, and $M$ is the unique perfect matching on $P$. Thus any occupied site with two occupied neighbours is in $P$. In particular no square has two opposite sides both in $M$, since exchanging the two pairs would give another matching. Let $K\subseteq P$ be closed under taking adjacent $P$ sites. For example, take one component of the induced graph on $P$.

Missing neighbours outside the board are unoccupied, but **not** blanks for scoring. Put $s=1$ on $T$, $s=-1$ on actual blanks, and $s=0$ on $P$ or outside the board. Write $p^+,p^-$ for the two vertical neighbours of $p$ in the ambient integer lattice. Then

$$
\Delta_H(K)=\sum_{p\in K}\left(s(p^+)+s(p^-)\right).
$$

For $p\in K$, let $x_p=1$ when the left neighbour is unoccupied, $-1$ when the right one is unoccupied, and $0$ otherwise. Let $l_p,r_p$ count the vertical $T$ neighbours if the respective side is vacant, and be zero otherwise. The sums of $l_p,r_p$ are precisely $N_L,N_R$ in §4. In terms of the port construction, each such $PT$ pair has an unoccupied parallel pair on the indicated side because its $T$ already sees $p$. Conversely the parallel-pair condition includes vacancy on the $P$ side. The two orientations of a vertical $PT$ pair are disjoint, and the $P$ endpoint is unique. This is the counting bijection in `Board.candidate_count`.

Define
$$
q_p=l_p+r_p-s(p^+)-s(p^-),\qquad Q=\sum_{p\in K} q_p.
$$
Hence $\Delta_H=N_L+N_R-Q$. The following properties are useful.

* If $x_p\ne0$, both vertical neighbours are occupied and $q_p=0$.
* Otherwise exactly one vertical neighbour is occupied. When the vacancy is a real blank, $q_p$ is $1$ if the other vertical neighbour is in $P$, and $0$ if in $T$.
* When the vacancy lies outside the board, the inward neighbour is in $P$. Indeed a vertical match proves this directly. For a horizontal match, the mate has the same exterior vacancy and hence also an occupied inward neighbour. The two inward neighbours are adjacent and each sees a matched site, so both belong to $P$. Thus $q_p=0$ in this case too.

In particular $q_p\ge0$. Every $P$ site in an interior row with both horizontal neighbours occupied and a vertical $P$ neighbour has $q_p=1$. Call such a site a **unit site**. These assertions are `Board.inward_endpoint`, `Board.budget_nonneg`, `Board.budget_unit`, and `Board.excess_budget`.

## 2. Cancellation on bare edges

Call a vertical $PP$ edge *bare* if it belongs to no full $P$ square. This is equivalent to saying that on neither side are both parallel neighbours occupied: a fully occupied square is automatically a $P$ square. The two endpoints of a bare edge each have exactly one vacancy, and each side must contain at least one of the vacancies. Thus the endpoints have opposite horizontal vacancies.

For an oriented vertical edge $pu$, define
$$
 f(p,u)=
 \begin{cases}
  x_p & pu\text{ bare and }M(p)=u,\\
  -x_p& pu\text{ bare and }M(p)\ne u,\\
  0&\text{otherwise.}
 \end{cases}
$$
This is antisymmetric because the signs at the two ends of a bare edge are opposite and the matching is an involution. Since $K$ is closed under $P$ adjacency, no nonzero term leaves $K$. With $[E]$ the indicator of a statement, set
$$
 j(p)=\sum_{u\in\{p^+,p^-\}}\bigl(x_p[u\notin P]-f(p,u)\bigr).
$$
Writing $d_v(p)$ for the number of vertical $P$ neighbours, summing over $K$ gives

$$
 \sum_{p\in K} j(p)
 =\sum_{p\in K} x_p(2-d_v(p))
 =\sum_{p\in K}(l_p-r_p)=N_L-N_R.
$$

This is `Board.load_identity`. It includes bare edges with no intermediate string sites and edges of components having no square at all.

To identify the surviving terms, take $x_p=d\ne0$ and let $v$ be the occupied horizontal neighbour of $p$, at horizontal displacement $d$. For each vertical displacement $t=\pm1$ write $p_t,v_t$ for the translates of $p,v$ by $t$ rows.

* If $v_t$ is occupied, the square $p,v,v_t,p_t$ is full. The summand of $j(p)$ for $p_t$ vanishes.
* If $v_t$ is unoccupied, that summand equals $-d$ when $M(p)=p_t$ and $d$ otherwise. This follows from the bare-edge rule when $p_t\in P$; when $p_t\in T$ a match to $p_t$ is impossible and the same formula holds.

If neither $v_t$ is occupied, $v$ cannot be in $P$ because it has at most two occupied neighbours. Hence $p$ is matched vertically and the two terms cancel. If both are occupied, both terms vanish. Also $x_p=0$ trivially gives $j(p)=0$. Thus the only nonzero case has exactly one occupied $v_t$. It is a single-square corner at $p$ with a vertical extension away from that square. Here
$$
 j(p)=
 \begin{cases}
 d & M(p)=v \text{ or } M(p)=p_t,\\
 -d & M(p)=p_{-t}.
 \end{cases}
$$
These are exactly the local corner signs of (5). Indeed a horizontally vacant $p$ lies on at most the two squares examined, and belongs to just one of them precisely in this case. No global ladder decomposition is needed to use these signs. See `Board.corner_or_zero` and `Board.corner_bounds`.

## 3. Paying for one sign without conflicts

Fix a sign $\sigma\in\{1,-1\}$. Every $p$ with $j(p)=\sigma$ sends one request to $v$ as above. Its destination is a unit site: $v_t\in P$ and $v_{-t}$ is vacant, so both horizontal neighbours of $v$ are occupied. The row is interior since $p$ has two occupied vertical neighbours. Also $v\in K$ by closure.

Each unit site can receive at most two requests horizontally. Suppose two reach $v$. Orient the local horizontal axis in the direction $\sigma$ and display the two rows as

$$
\begin{matrix}
 A & V & B\\
 a & v & b.
\end{matrix}
$$

The upper direction in the display is the unique occupied vertical direction at $v$; thus both requests use the same second row. All six sites are in $P$. The sign rule implies that $a$ matches $v$ or $A$, and that $b$ matches vertically away from $B$. The site below $v$ and the site immediately left of $a$ in this display are vacant.

1. If $a$ matched $A$, the only possible mate of $v$ would be $V$. This would give two opposite matched edges on one square. Hence $av\in M$.
2. The neighbours of $V$ that are occupied are $A,B,v$ by degree three. Its mate cannot be $v$ and cannot be $A$ by the same square flip. Therefore $VB\in M$.
3. The row of $V$ is interior. Indeed $A$ cannot match $a$ or $V$. If $A$ matches above itself, the next row exists. If it matches to the left, its mate has a vacant neighbour immediately below (the site left of $a$); degree three at that mate forces its neighbour above to be occupied. Again the next row exists. Thus $V$ is a unit site, since it sees $A,B$ horizontally and $v$ vertically.
4. Neither $A$ nor $B$ can request $V$ for sign $\sigma$. A request from $A$ would require a match to $V$ or $a$, both taken. A request from $B$ would require an outward vertical match, whereas $B$ matches $V$. Here the direction of any supporting square is fixed since $V$ has only one occupied vertical neighbour.

This is the collision argument in `Board.conflict`. In particular step 3 does **not** presume that $A$ must match vertically.

Transfer one of the two requests from $v$ to $V$. There are no horizontal requests of this sign at $V$ by step 4, and two vertical transfers cannot reach the same site, as a unit site has only one occupied vertical neighbour. All transfers stay within $K$. Thus after transfers the load at every site is at most $q_p$. Equivalently, if $c_p$ is its original incoming horizontal load, and $i_p,o_p$ count incoming and outgoing transfers, then $c_p+i_p\le q_p+o_p$. Summing cancels transfers. This is `Board.paid_request`, using finite reindexing rather than an implicit injection.

Apply this argument separately to each sign. One must not add the two inequalities: the same unit may be used for opposite signs in the two different counts. Instead
$$
 \left|N_L-N_R\right|=\left|\sum_{p\in K} j(p)\right|
 \le \max_{\sigma=\pm1}\#\{p\in K:j(p)=\sigma\}\le Q.
$$
Consequently
$$
 \Delta_H(K)=N_L+N_R-Q\le N_L+N_R-|N_L-N_R|
 =2\min(N_L,N_R).
$$

This is the horizontal quota. Transposing the board proves the other orientation. The proof uses the matching throughout and rules out a square flip by uniqueness. It asserts no theorem for the unrestricted representative relaxation.

## Sources and scope of the check

The definitions, sign convention, and equation numbering refer to the project’s [odd-by-odd candidate](odd-odd-component-port-proof.md), §§1, 3–4. The local flux calculation and the fixed-sign collision argument were developed during the project's AI-assisted formalization. The accompanying Lean audit checks `Board.load_identity`, `Board.conflict`, `Board.paid_request`, and `Board.quota` under Lean 4.35.0; the reported dependencies are `propext`, `Classical.choice`, and `Quot.sound` only. This local audit is distinct from a replay of the full project or an official submission check.
