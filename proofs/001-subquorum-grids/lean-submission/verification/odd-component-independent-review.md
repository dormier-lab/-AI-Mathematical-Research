# Odd-grid review: signed strings, quotas and a local replacement

**Status: AI-REVIEWED (specified component arguments only).** This is an independent mathematical audit of the two texts below, followed by a new local replacement for the quota argument. The reviewer also implemented the boundary and collision lemmas of the replacement, so those new lemmas are not being presented as independently reviewed by their own author. The local Lean checks at the end do not, on their own, certify the full registered target. No human review, official acceptance or priority claim is implied.

**Date:** 2026-12-12. **Scope:** Sections 2–4 of the [odd-by-odd candidate](https://github.com/huyueyang095-lab/-AI-Mathematical-Research/blob/7773d1453035d5825304bb7219b18386708f3eb5/proofs/001-subquorum-grids/odd-odd-component-port-proof.md) and Sections 1–5 of the [local replacement draft](https://github.com/huyueyang095-lab/-AI-Mathematical-Research/blob/f6c5a23d13d3b2e72a78ca9b6d2acc01df9c3e9d/research/001-subquorum-grids/component-budget-local-proof.md). I found no mathematical counterexample or missing case in those sections under the hypotheses stated there. The arguments below are for arbitrary finite rectangles in scope, not extrapolations from a finite search.

## 1. What must actually be proved

Let $O$ be the occupied sites, $P$ the matched sites of occupied degree three, and $T=O\setminus P$ the singletons of occupied degree at most one. A component $K$ consists of sites reachable from a fixed point of $P$ by unit steps in $P$. In the original candidate the matching on $P$ is unique and restricts to a perfect matching of $K$. Two opposite matched sides of a unit square are impossible: replacing both by the perpendicular pair produces a second perfect matching with the same matched sites.

In the Lean interface, `coord (i,j) = (j,i)` in zero-based integer coordinates. The set `pairs w h` lists the lower ends of **actual** vertical pairs, and `incidence` adds the tally of the site opposite each endpoint in $K$. Thus `excess` is exactly $\Delta_H=\#PT-\#PB$ using vertical pairs; $B$ means a real blank. A missing neighbor counts only when discussing a vacancy, never as a $PB$ incidence. A vertical $PT$ pair contributes to `candidates ... (-1)` precisely if the $P$ site has a left vacancy. Indeed, the $T$ site has no occupied neighbor other than the $P$ site, so its left neighbor is also absent or unoccupied. The converse follows directly from `EmptyPair`. The two vertical pairs at one $P$ site, when both exist, have different lower ends. The same observations apply on the right and after transposition.

Write $x_p=1,-1,0$ for a left, right, or vertical vacancy, $d_v(p)$ for the number of vertical $P$ neighbors, and $b_H(p)$ for the indicator of the top or bottom row. If $x_p\ne0$, both vertical neighbors exist and are occupied, so $2-d_v(p)$ are in $T$. If $x_p=0$, exactly one vertical direction is occupied; the vacant direction contributes a real blank except on a horizontal boundary. Consequently
$$
J=N_L-N_R=\sum_{p\in K}x_p(2-d_v(p)),\qquad
\Delta_H=N_L+N_R-Q,\quad
Q=\sum_{p\in K}(\mathbf1_{x_p=0}d_v(p)-b_H(p)).
$$
The two required inequalities are equivalent to $-Q\le J\le Q$. At a horizontal boundary a $P$ site has an inward $P$ neighbor (see §4 below), so every summand of $Q$ is nonnegative.

## 2. Formula (5) checked without enumeration

A $PP$ edge on no full $P$ square has opposite perpendicular vacancies. On each side at least one of the parallel neighboring sites is vacant: if both were occupied, each would have two occupied neighbors and hence be in $P$. These two sides use the only two vacancies. In particular, away from full squares all $PP$ edges at a given site are collinear. Each such site has at least one $P$ neighbor by the matching. Full squares sharing a site must share an edge there; two diagonally opposite ones would require four occupied neighbors. An edge-connected group runs straight because adjoining squares on perpendicular sides of one square also force degree four.

Nonzero $x_p$ away from a ladder forces all $PP$ edges there to be vertical. Taking the maximal vertical string is unambiguous: every intermediate off-ladder site has exactly one continuation in the forward direction, to a singleton or another $P$ site; it cannot lead outside the board because the vacancy is horizontal. The row coordinate changes strictly until a terminal is reached. A string ending in singletons on both sides is a whole component and cannot occur in a component with a ladder. At a ladder a non-square vertical edge can meet only a corner, as noncorners are saturated inside. Such a corner has just one occupied exterior direction, so a string is neither duplicated nor missed when counted as an unoriented object.

* **One corner and a singleton.** Denote the corner by $p$ and let $q$ count intermediate off-ladder $P$ sites. Only the last $P$ site has exactly one vertical $P$ neighbor; every earlier one, including the corner when $q>0$, has two. Its sign is $(-1)^q x_p$ by alternating vacancies. Of the $q$ sites, exactly $\epsilon_p$ are matched to the starting corner, and none to the terminal singleton. The other $q-\epsilon_p$ are paired internally. Thus $(-1)^q=(-1)^{\epsilon_p}$. For $q=0$ the terminal $P$ is the corner and $\epsilon_p=0$.
* **Two corners.** The $q$ intermediate sites and both corners have two vertical $P$ neighbors, so the original contribution is zero. For $q\ge1$, exactly $q-\epsilon_p-\epsilon_{p'}$ intermediate sites are paired internally. The endpoint signs differ by $(-1)^{q+1}$ because the connecting path has $q+1$ edges. Hence the proposed endpoint sum is
  $$
  x_p\big((-1)^{\epsilon_p}+(-1)^{q+1+\epsilon_{p'}}\big)=0.
  $$
  When $q=0$ do **not** count $q-\epsilon_p-\epsilon_{p'}$ sites: this would be negative if the direct edge were matched. Instead both indicators are equal, and the signs are opposite.
* **No ladder.** The component is a straight segment. A finite perfect matching gives even length, so a vertical segment has opposite signs at its ends; all its intermediate terms vanish. A horizontal segment has $x=0$ throughout. A one-site segment is impossible.

These cases give $J=\sum_{p\text{ corner}} x_p(-1)^{\epsilon_p}$ exactly. This also follows directly by subtracting
$$
\sum_{pq\in E_0}(2\mathbf1_{pq\in M}-1)(x_p+x_q)=0,
$$
where $E_0$ contains each vertical non-square $PP$ edge once. Collecting both ends leaves $x_p(2-d_{v,\square}(p)-2m_0(p))$, with the square degree counting each edge **once**, even if two squares contain it. For $x_p\ne0$ this is zero off the ladders (the match is a non-square vertical edge), zero at a shared site (both vertical edges lie on squares), and $x_p(1-2\epsilon_p)$ at a corner. The Lean proof uses this cancellation rather than maximal strings.

## 3. Ladder payments and the exceptional 2 by 3 case

For the original argument, a ladder's unmatched-by-exterior sites inherit a unique perfect matching: any alternative could replace its internal part while leaving all outside edges fixed. An intact $2\times r$ strip with $r\ge2$ has at least two matchings by exchanging a pair in the all-rung matching. With no exterior matches the whole ladder would be such a strip. Two exterior matches at one end and none at the other leave length $L-1$; four exterior matches leave length $L-2$. Therefore for $L\ge3$ either there is one exterior match at each end or $L=3$ and all four corners match outward. No condition on a length-zero remainder has been used.

* For a vertical ladder, including an isolated square, at most one corner per end has a horizontal vacancy: two such corners would both extend vertically and form an additional full square. No end may lie along a horizontal boundary: §4 would extend the boundary run and hence add a lateral full square, inconsistent with the chosen maximal ladder. If there are $r$ corners with nonzero $x$, then $r\le2$, so $|J|\le r\le4-r=Q$.
* For a horizontal ladder, $L\ge3$, let $k_l,k_r$ count the zero-$x$ corners at either end. Neither exceeds one, since two horizontal extensions would form a further square. All $2(L-2)$ interior-column sites have a vertical vacancy and a vertical $P$ neighbor. Hence the budget is $2(L-2)+k_l+k_r-b_H$. Either $b_H=0$ or $b_H=L$ with $L\ge4$ by §4: an extension of the boundary run would extend the ladder, and height at least three precludes both rows lying on the boundary. This gives $Q\ge k_l+k_r$. With one exterior match at each end, a pair with no zero-$x$ corner cancels at that end; if one corner has $x=0$, the absolute cost is one. With all four corners matched outward the **signed sum over both ends** is $-(2-k_l)+(2-k_r)=k_l-k_r$, bounded in absolute value by $k_l+k_r$. A purported bound by $k_e$ at each end separately would be unjustified in the four-exterior-match case.

The local draft obtains the same last case without assuming global uniqueness inside every substrip. If both same-sign vacancies at an end have equal exterior indicators, parity of the two endpoint sites forces zero or two matches into column two. Two are forbidden. Column two must use its rung; otherwise it would send two matches into column three. If column three is interior, it cannot use a rung next to this one, nor two outgoing matches. Thus $L=3$, and both outer columns must match externally. The cancellation above then applies once to the whole patch.

## 4. Boundary length and the directional alternative

A boundary $P$ site has all three in-grid neighbors occupied. It is not a grid corner. If neither adjacent boundary site were in $P$, both would be singletons. Their inward neighbors would both be vacant. The original site would be forced to match inward, but that mate would then have two vacancies. Thus there is a neighboring boundary $P$. The inward neighbors of an adjacent pair are themselves adjacent and occupied, hence both $P$. This supplies the inward neighbor used in §1.

At either tip of a maximal boundary run, its extension along the boundary is a singleton. The corresponding position in row two is therefore vacant. A length-two run must match along the boundary or use two forbidden parallel inward edges. The former prevents a matching edge between the two row-two sites, so both must match farther inward, again forbidden. For length three, the middle of row two already has three occupied neighbors. If the boundary middle matches inward, the two tips must also match inward, giving a flip. If the boundary middle matches to the left, the right tip must match inward. The row-two middle can then only match left, a flip. Reflection treats the last possibility. These proofs do not assume there are additional rows available. Every such run has length at least four.

For a component containing a square, the draft's estimate $e\ge p-1+F$ is valid: delete the upper side of every full square, using successively lower detours until the horizontal side is retained. The deleted edges are distinct; a vertical side is never removed. For side lengths at least three, the $L-1$ squares counted by a boundary run of length $L$ cannot be counted on another boundary. Adjacent boundaries would require a $P$ at a grid corner; opposite boundaries would require a dimension of two. It follows that $2F-b\ge2$ when $F>0$. Hence $\Delta_H+\Delta_V=2p-2e+b\le0$. A square-free segment was treated in §2: the transverse singleton and blank cancel at every vertex.

The Lean route instead takes as core the union of full squares. Its vertices have at least two neighbors in the core. Each degree-three core vertex can pay one boundary site. A run's non-tips pay themselves; its tips use the inward neighbors of the adjacent non-tips. The length bound prevents the two tips from using the same site. Opposite boundaries cannot share such a payer: it would have two vertical and two horizontal occupied neighbors. A horizontal and a vertical payment cannot share one either, by the same degree restriction. Outside the core, each site chooses an edge toward a strictly smaller distance from the core. These are distinct from each other and from internal core edges. Counting both endpoints gives $2e\ge2p+b$, as required.

## 5. A local way to pay signed corners, used in Lean

Fix one target sign $s\in\{1,-1\}$. Each corner with contribution $s$ sends one request to its horizontal inside neighbor $v$ on its square. Its horizontal vacancy ensures both vertical neighbors are occupied. At $v$ the square's other row supplies a vertical $P$ neighbor; the opposite direction must be vacant because the corner is on only one square. Thus $v$ has both horizontal neighbors occupied and lies on a nonboundary row, so its budget is one. There can be at most two such requests at $v$.

If there are two, both squares use the same second row since $v$ has exactly one occupied vertical neighbor. Orient the horizontal axis so the requester on the left matches internally and the one on the right externally. This is possible because their horizontal vacancy signs are opposite but their requested sign is the same. Write the patch as
~~~
a   v   b
A   V   B
~~~
The middle sites have no vertical continuation beyond the two rows. If $a$ matched $A$, then $v$ could match only $V$, causing a flip. Thus $av$ is matched. The pair $VA$ would flip with $av$, forcing $VB$. Hence $A$ matches outside. If $A$ matches vertically outward, another row exists beyond $V$. If it matches horizontally outward, its mate has a vacancy toward the first row (the horizontal vacancy of $a$); degree three forces that mate to have a neighbor in the row beyond $V$. In either case $V$ is not on a horizontal boundary. Its budget is one.

No same-sign request enters $V$. The only potential sources are $A$ and $B$. The former would have to match $a$ or $V$, and both are already matched. The latter would have to match vertically outward, whereas $B$ matches $V$. Transfer one of the two requests from $v$ to $V$. Two transfers cannot land at the same $V$: it already has two horizontal occupied neighbors, leaving at most one vertical $P$ neighbor. This proves an injection of the requests for **each fixed sign** into units of budget. The two signs are bounded separately; no simultaneous injection of their union is asserted.

Equivalently, writing $q(v)=\mathbf1_{x_v=0} d_v(v)-b_H(v)$, if $c(v)$ is the number of horizontal requests at $v$ and $F(v,u)$ indicates a double request at $v$ and a vertical $P$ neighbor $u$, then
$$
c(v)+\sum_{u\sim_v v} F(u,v)
\le q(v)+\sum_{u\sim_v v} F(v,u).
$$
All transfers remain in the component. Summing cancels them, so $sJ\le\sum_v c(v)\le Q$. Applying the argument to both signs proves both quotas. The transposed argument is identical.

## 6. Local Lean evidence and limits

The reviewer implemented `NearMate`, `LocalPatch`, `BoundaryRun`, `CornerRequest`, `RequestUnit` and `CornerConflict`. Other project contributors implemented the board, cancellation, summation, core and routing modules. The accompanying external driver `CheckOddReview.lean` imports the checked modules; `odd-review-check.log` records the Lean version, source digests for the six modules, theorem statements, and axiom checks. All nine inspected declarations, including `Board.signed_identity`, `Board.conflict`, `Board.quota` and `Board.dichotomy`, reported only `propext`, `Classical.choice` and `Quot.sound`. This was a local Lean 4.35.0 check using built dependencies, not an official precheck, independent full rebuild, or audit of the registered goal. The Lean board assumes uniqueness of the perfect matching. The mathematical arguments in §§4–5 use the resulting no-flip condition, not an assertion that the converse holds.
