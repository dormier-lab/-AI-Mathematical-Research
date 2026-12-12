# Odd-by-odd grids: component ports and noncrossing paths

**Status: AI-REVIEWED candidate.** Two independent AI reviewers checked the ladder and boundary cases, signed port quotas, routing, and planar disjointness. Claude later completed an independent logical review of all sections; the full odd-dimensional Lean proof remains pending. No human verification is claimed. This research record is not a public claim of resolution or priority. The argument concerns the original coloring number, not the unrestricted representative relaxation $\Omega$.

## 1. Statement and normalization

Let $G=P_m\square P_n$ be the full rectangular grid, with grid sites $(j,i)$ for $1\le j\le n$, $1\le i\le m$ (column first). Write $T$ for singleton representatives, $P=V(M)$ for the endpoints of a matching disjoint from $T$, $A=T\cup P$ for occupied sites, and $B=V(G)\setminus A$ for blanks. In a partial sub-quorum coloring, if a colored site has $a$ same-color and $b$ differently colored open neighbors, then $b\le a+1$. From each color having a monochromatic edge keep the endpoints of one such edge; for each other color keep one singleton. Singletons have occupied degree at most one. A retained edge endpoint had at most two differently colored neighbors, since $b\ge3$ would imply $a\ge2$ and $a+b>4$. Only one same-color neighbor survives. Thus for $k$ original colors
$
  k=|T|+|M|,\qquad \deg_A(t)\le1\ (t\in T),\quad \deg_A(p)\le3\ (p\in P).
$
Conversely, distinct colors for each singleton and edge satisfy the coloring constraints.

For this fixed objective choose such a pair with $|M|$ minimal. Every $p\in P$ has occupied degree exactly three: otherwise blank its mate and promote $p$ to a singleton, dropping its occupied degree by one and not increasing any other occupied degree. Also $G[P]$ has no $M$-alternating cycle. Indeed on such a cycle delete its matching edges, blank every other site, and promote all remaining sites of the cycle to singletons. Each promoted site loses at least its two neighbors on the cycle; all other constraints persist and the objective is unchanged, contradicting minimality. By taking the symmetric difference with any other perfect matching, this says that $M$ is the unique perfect matching of $G[P]$.

Write
$
  d(U)=|U\cap T|-|U\cap B|,\quad D=d(V(G))=2k-mn,
$
and write $R_i,C_j$ for row and column values of $d$. The boundary inequality for **this normalized pair** is
$
    2D\le R_1+R_m \quad\text{or}\quad 2D\le C_1+C_n. \tag{1}
$
The following proof uses the actual grid for counting blanks. Only in speaking of a **vacant direction** do we also include a missing grid neighbor. Every $P$ has exactly one vacant direction among the four compass directions. Any occupied site with at least two occupied neighbors is necessarily $P$.

## 2. Components of $G[P]$

Call a unit square full if its four sites are in $P$. The maximal edge-connected sets of full squares are **ladders**, each a $2\times L$ or $L\times2$ array of sites for $L\ge2$. Here and below $L$ counts sites along the long axis, not squares.

To see this, one square cannot have neighboring full squares across two perpendicular sides: the shared corner would have four occupied neighbors. Thus a chain of adjacent full squares can continue only straight. Distinct maximal ladders are vertex-disjoint, since two squares meeting only at a corner also force degree four there. A $2\times2$ ladder is a single isolated full square; use either orientation for identifying its ends and long sides. In Section 4.2 we take it to be vertical. The sign $x_p$ is determined solely by the actual vacant compass direction on the grid, so this orientation convention does not change $x_p$. At every corner of a ladder there are two neighbors in the ladder, and exactly one of the two remaining directions is occupied. Every noncorner ladder site already has three neighbors in the ladder, so has no other occupied neighbor.

If an edge of $G[P]$ belongs to no full square, its endpoints have opposite vacant directions perpendicular to that edge. Indeed on each side of the edge at least one of the two parallel neighboring positions is unoccupied, as otherwise both would have two occupied neighbors and would be $P$. The endpoints have only two vacant directions between them. This proves the assertion, including when a position is missing. In particular every nonladder $P$ has all its $P$ neighbors on the axis perpendicular to its vacancy. It has at least one such neighbor because it is matched. Away from ladders, $P$ sites therefore form straight strings with alternating vacancies. These may terminate at ladders or at axial singletons. A component with no ladder at all is an even straight segment, by the perfect matching.

### 2.1. External matching at ladder corners

An external match of a ladder is a matching edge from one of its corners to a site outside the ladder. No other ladder site can have an external match. There are an even number of externally matched corners. After removing them the remaining ladder must have a unique perfect matching: its actual internal matching is perfect, and any alternative would extend to a second perfect matching of $G[P]$.

There cannot be zero external matches, since an intact ladder of length at least two has two tilings already by flipping the matching on a square in the all-rung tiling. If two externally matched corners are on the same end, removal leaves an intact ladder of length $L-1$, so $L=2$. If all four are externally matched, removal leaves an intact ladder of length $L-2$, so $L=2$ or $3$ (the empty remainder is allowed). In the remaining case there is one external match at each end. The externally matched corners must have opposite checkerboard colors, by balance of the internally matched remainder. In particular they lie on the same long side if and only if $L$ is even. Consequently a ladder of length at least three has at least one external match at **each** end, and either one at each end or both at each end.

### 2.2. The outer boundary

Every boundary $P$ lies on a ladder. Corners of the grid cannot be $P$. If a boundary $P$ had its matching edge in no full square, its vacant direction out of the grid would force that edge parallel to the boundary by the non-square edge rule. Its mate would then have the same vacant direction, a contradiction.

If a ladder corner on the grid boundary has an occupied neighbor beyond the ladder **along the boundary**, that neighbor must be a singleton. Otherwise these two adjacent boundary $P$ sites both have their inward neighbors occupied by degree three, so the two inward sites are $P$ as well. This gives another full square sharing the inward edge at the ladder corner, contrary to maximality.

A single isolated full square cannot touch the boundary. If its top side did, its two top corners would extend outward along the top boundary, so both extensions are singletons by the preceding observation. The two bottom corners cannot then extend horizontally (they would meet those singletons, which already see their top corners). They must both extend downward, giving another full square, a contradiction. Rotation covers the other sides.

For $L\ge3$, no short end of a ladder can lie along the grid boundary. In that case the two corners of that end must both extend along the boundary, to singletons; neither could be matched externally, contrary to Section 2.1. If a long side lies on the boundary, its two corners must likewise extend along the boundary to singletons. The two opposite corners must then be externally matched, one at each end. They lie on the same long side, so $L$ is even and $L\ge4$. Both long sides cannot be on the boundary, since then no corner could be matched externally. A boundary ladder therefore contributes exactly $L$ boundary sites, and in all cases the number of boundary sites of a ladder is at most $2(L-2)$.

## 3. Two directional excesses on a component

Let $K$ be a component of $G[P]$. Use the letter H for a horizontal path system using **vertical** pairs of grid sites, and V for the transposed system. Let
$
 \Delta_H(K)=\#\{\text{vertical }PT\text{ incidences at }K\}
              -\#\{\text{vertical }PB\text{ incidences at }K\},
$
where a vertical incidence is an actual edge of the grid with one endpoint in $K$ and the other in $T$ or $B$ as indicated. Define $\Delta_V$ with horizontal incidences. Either order of the labels is allowed.

**Claim 1.** At most one of $\Delta_H(K),\Delta_V(K)$ is positive.

Indeed, with $p=|K|$, $e=|E(G[K])|$ and $b_\partial$ the number of sites of $K$ on the grid boundary, the total number of $PT$ incidences is $3p-2e$, and that of $PB$ incidences is $p-b_\partial$. Thus
$
   \Delta_H+\Delta_V=2p-2e+b_\partial. \tag{2}
$
If $K$ contains $a\ge1$ ladders of lengths $L_i$, it has cycle rank at least $\sum_i(L_i-1)$: each ladder has $2L_i$ sites and $3L_i-2$ edges, and their cycle spaces are independent by vertex-disjointness. Equivalently, a spanning tree must omit at least $L_i-1$ of each ladder's edges. By Section 2.2, $b_\partial\le\sum_i2(L_i-2)$. Equation (2) is therefore at most $2-2a\le0$. If $K$ contains no ladder, its even straight segment has singleton extensions at both axial ends and exactly one singleton and one blank transversely at every site. Neither transverse neighbor is missing by Section 2.2. Its two excesses are $2,0$ in some order. This proves Claim 1.

## 4. The left/right quota

For $p\in K$, put $x_p=+1$ for a left vacancy, $-1$ for a right vacancy, and $0$ for a vertical vacancy. Let $d_v(p)$ count its vertical neighbors in $P$. Let $N_L,N_R$ count vertical $PT$ incidences at sites having respectively a left or a right vacancy. Both incidences are counted if there are two. We claim
$
   \Delta_H(K)\le 2\min(N_L,N_R). \tag{3}
$
By transposition the corresponding upward/downward quota holds for $\Delta_V$.

Write $b_H$ for the number of sites of $K$ on the very top or bottom row of the grid. At $x_p\ne0$, both vertical neighbors are occupied, so $2-d_v(p)$ are singletons. At $x_p=0$, exactly one vertical direction is occupied, giving $1-d_v(p)$ singletons; the vacant direction gives a real blank except on the top or bottom boundary. Therefore
$
 \begin{split}
   N_L-N_R&=\sum_{p\in K}x_p(2-d_v(p)),\\
   \Delta_H&=N_L+N_R-\left(\sum_{p\in K:\,x_p=0}d_v(p)-b_H\right).
 \end{split} \tag{4}
$
It remains to show that the absolute value of the first sum is at most the parenthesized expression in the second line.

### 4.1. Transporting signs to ladder corners

For a ladder corner $p$ let $\epsilon_p=1$ if externally matched, and $0$ otherwise. We show
$
  N_L-N_R=\sum_{\text{ladder corners }p\text{ in }K}x_p(-1)^{\epsilon_p}. \tag{5}
$
If $K$ is a straight vertical component, its two endpoint contributions cancel by even length. If horizontal, every $x_p$ is zero. Thus assume $K$ contains a ladder.

A noncorner site in a vertical ladder has $d_v=2$ and one in a horizontal ladder has $x_p=0$. A ladder corner with $x_p\ne0$ has exactly one neighbor vertically inside the ladder and extends vertically out of it. Follow the latter direction. Every subsequent $P$ edge not belonging to a full square is straight with alternating horizontal vacancies as long as it is off the ladders. It either reaches an axial singleton after $q\ge0$ nonladder sites, or reaches another ladder corner after $q\ge0$ nonladder sites. Any ladder site reached is a corner with $x\ne0$ by the non-square edge rule. Conversely every nonladder $P$ with $x\ne0$ is on such a vertical string: it has a $P$ neighbor by the matching, all its $P$ neighbors are vertical, and this component contains a ladder. Horizontal strings contribute zero.

* For a string ending at a singleton, the only nonzero contribution from that corner and its string to the first sum in (4) is at the final $P$ site (the corner itself when $q=0$), with sign $(-1)^q x_p$. The matching covers the $q$ nonladder sites internally except for a possible match to the initial corner, so $q\equiv\epsilon_p\pmod2$.
* For a string joining corners $p,p'$, every site on it, including both corners, has $d_v=2$. The two terms in (5) cancel: $x_{p'}=(-1)^{q+1}x_p$ and $q\equiv\epsilon_p+\epsilon_{p'}\pmod2$. In the direct-edge case $q=0$, either both corners match each other or neither uses that edge, so the parity assertion still holds.

Here an external match at either corner of a string can use only its unique occupied direction outside its own ladder. These cases account for every term, proving (5). Nonladder sites with $x_p=0$ have no vertical $P$ neighbor and no boundary incidence, so the right-hand budget in (4) is also a sum of contributions from individual ladders.

### 4.2. Bounding each ladder separately

Let $U$ be a ladder. Write
$
   J(U)=\sum_{p\text{ corner of }U}x_p(-1)^{\epsilon_p},\qquad
   Q(U)=\sum_{p\in U:\,x_p=0}d_v(p)-|U\cap\{\text{top or bottom row}\}|.
$
We check $|J(U)|\le Q(U)$.

* **Vertical ladder, including an isolated square oriented vertically.** Let $k$ count corners with $x_p\ne0$. At each end at most one corner extends vertically, since otherwise the two new occupied sites would be adjacent and would give a further full square. Hence $k\le2$. Each other corner has a vertical vacancy, with exactly one vertical $P$ neighbor. By [Section 2.2](#22-the-outer-boundary), a vertical ladder of length at least three cannot have its short end on the top or bottom boundary, and an isolated square cannot touch any boundary. Hence no boundary correction enters here. Thus $|J|\le k\le4-k=Q$. This also handles a single square.
* **Horizontal ladder of length $L\ge3$.** Let $k$ count its corners with $x_p=0$. At either end at most one corner extends horizontally, so the number $k_e$ of such corners at that end is zero or one and $k=k_{\rm left}+k_{\rm right}$. Every interior-column site has a vertical vacancy, as do the $k$ specified corners. These sites have exactly one vertical $P$ neighbor apiece. Consequently $Q=2(L-2)+k-b_H(U)$. By the long-side boundary restriction of [Section 2.2](#22-the-outer-boundary), either $b_H(U)=0$, or it is $L$ with $L\ge4$. Thus $Q\ge k$.
  
  At the left end every nonzero $x_p$ is $+1$ and at the right end every nonzero $x_p$ is $-1$. If there is one external match at each end, the two nonzero signs at an end with $k_e=0$ cancel after multiplication by $(-1)^{\epsilon_p}$. An end with $k_e=1$ contributes absolute value one. Hence $|J|\le k$. If all four corners match externally, the absolute value is $|(2-k_{\rm left})-(2-k_{\rm right})|\le k$. Section 2.1 excludes any other case.

The triangle inequality in (5), followed by summing $Q(U)$, proves (3) by (4).

## 5. Building paths from the quotas

For each adjacent row pair $i,i+1$ and each column $j$ the center of the corresponding H port is $(j,i+1/2)$. Write $a_H,b'_H$ for the numbers of $TT,BB$ vertical site pairs in the entire grid. (The prime distinguishes this from the top/bottom boundary count.) The identity underlying the construction is
$
   2D-R_1-R_m=2a_H-2b'_H+\sum_K\Delta_H(K), \tag{6}
$
obtained by counting each row in the adjacent pairs containing it. We use **two copies** of each port to avoid any parity assumption on the excesses.

* A $TT$ pair sends two copies of a request to the left and two to the right. Every existing neighboring pair in those directions is $BB$, since both singletons already see one another.
* For each $K$ with $\Delta_H(K)>0$, select exactly $\Delta_H(K)$ copies of left-vacant $PT$ incidences and exactly $\Delta_H(K)$ copies of right-vacant $PT$ incidences. This is possible by (3), as each incidence has two copies. Each selected copy sends one request toward its vacancy. The neighboring pair there, if present, is $BB$: the $P$ direction is vacant and the singleton already sees $P$. Components with nonpositive $\Delta_H$ require no such choices.
* A request goes one column in its direction to the neighboring $BB$ center, or to the corresponding exterior terminal on the left or right side of $[1/2,n+1/2]\times[1/2,m+1/2]$ if that neighboring column does not exist. Each $BB$ center has two copies of a slot facing each side; requests fill distinct slots, since at most two copies can arrive from a specified neighboring center. Unused slots are slack terminals.

Let $E_H$ count exterior terminals and $S_H$ count slack terminals. The number of filled slots cancels, leaving
$
 E_H-S_H
  =4a_H-4b'_H+2\sum_K\max(\Delta_H(K),0)
  \ \ge\ 2(2D-R_1-R_m). \tag{7}
$
All $PB$ incidences were already included in (6) and the quota calculation. No $PB$ slot is silently needed in (7).

Join the left and right slots bijectively at each $TT$ or $BB$ center, including any unused slots at $BB$. Within each chosen component join its selected left requests bijectively to its selected right requests. A join of this last kind is a **bridge**: from a $PT$ midpoint travel half an edge to its site in $P$, follow any grid-edge path in $K$ to the other selected site in $P$, then travel the last half-edge to the other midpoint. Connectedness is all that is needed. The bridges of one family are allowed to share points and edges; the abstract copies and pairings specify the paths unambiguously.

These pairings decompose the requests and joins into terminal-to-terminal paths and possibly cycles. Two unused slots paired together cost two slack terminals and no request. If $E_H>S_H$, some path has both terminals exterior. It must connect left to right: starting from a left terminal one enters a left slot, leaves a right slot, and keeps moving right at each **request** step. Every bridge connects opposite slots, so this statement does not require the bridge itself to move monotonically. Starting at the right gives the reverse conclusion. The transposed construction likewise supplies a top-to-bottom V path if $2D>C_1+C_n$.

## 6. The two paths cannot coexist

By Claim 1, any component used by H bridges is disjoint from all components used by V bridges. We check the drawn polygonal paths, including their half-edges.

* **Request against request.** An internal H request meets a V request only potentially at a unit square center. Such an H request requires one column $BB$ and the other $TT$ or $PT$, while a V request requires one row $BB$ and the other $TT$ or $PT$, which is impossible. No request crosses an all-blank square. Exterior half-requests lie beyond the extreme grid lines except at their inner endpoints and cannot meet a perpendicular request, by the half-integer coordinates.
* **Request against bridge.** A horizontal request lies at half-integral row coordinate. It can meet a V bridge only on a vertical grid edge, since the V bridge's terminal half-edges are horizontal at integral rows. This vertical edge would have to be a $PP$ edge. Its midpoint has integral column coordinate, so it could only be a request endpoint, but those inner endpoints are $TT,BB,PT$ midpoints, not $PP$. Exterior terminals are outside all bridges. Transposition gives the other case.
* **Bridge against bridge.** A bridge lies on grid edges within its component together with half-edges from that component to $PT$ midpoints. Its only integer points are sites of its own component. Two bridges of different families cannot share a grid point or an edge by component disjointness. Half-edges from different components cannot share a $PT$ midpoint, which has a unique $P$ end. Distinct unit grid edges intersect only at their endpoints.

Thus the drawn H and V paths are disjoint. They lie in the enlarged rectangle, meeting its boundary only at their own exterior terminals. The crosscut consequence of the Jordan curve theorem applies to these polygonal walks even if they repeat vertices or self-intersect: one may subdivide at their intersections and erase loops to extract a simple arc. The corresponding machine-checked statement is [Sahbi.Crossing.meet](../../verification/001-subquorum-grids/lean4human-local/Modules/Sahbi/Crossing.lean), applied after doubling coordinates to make the half-edge steps integral. Its signed-crossing proof allows repeated vertices and does not assume simplicity. The forced intersection contradicts disjointness and proves (1).

## 7. Numerical consequence and scope

For a segment of $s$ consecutive sites in a row or column, $d\le g(s)=s-2\lfloor s/3\rfloor$. On a triple, $d>1$ would require a singleton with two occupied neighbors or the pattern $T,P,T$. In the latter case the central $P$ must match perpendicularly and the matching partner would have two blank neighbors parallel to the line, since each corresponding singleton already sees the central $P$. This contradicts degree three. Partitioning into triples and a remainder proves the line bound.

For both $m,n$ odd, (1) gives $2k-mn=D\le\max(g(m),g(n))$. In odd rows choose columns not divisible by three, and in even rows choose columns divisible by three. This is a dissociation set (induced degree at most one), of size $(mn+g(n))/2$; transpose for the other value. Every dissociation set permits distinct singleton colors, so these lower bounds give the conjectured equality for both odd dimensions. The one-dimensional cases follow by the same line bound and construction. Equation (1) by itself need not imply the sharp numerical statement for the other parities.

## Sources and review scope

The conjecture, representative method and periodic construction are due to [Ma, Sahbi and Zhang, *Sub-quorum colorings of graphs*, version 4, Sections 2 and 7](https://arxiv.org/html/2609.25128v4). The column accounting in (6) and the parity expression are adapted from [Zhang and Ma, *Uniform grid bounds from row profiles*, Sections 1, 6 and 8](https://github.com/the-omega-institute/subquorum-colorings/blob/48728b42d39ab3de5de251c61da5a404ec418a69/docs/GRID_PROFILE_PROOF.md). This proof uses a strengthened representative condition and minimal matching. The independent AI reports checked the local ladder budgets, boundary contacts, exact port accounting, and all cross-family geometric intersections. No computation is invoked as a proof. Human review and formalization remain outstanding.

