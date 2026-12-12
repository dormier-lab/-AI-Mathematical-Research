# Even-by-even grids: signal-routing upper bound

**Status: AI-REVIEWED.** Two independent AI reviewers checked the local transitions, boundary cases, termination and joint capacity accounting. No human or Lean verification is claimed. This proof applies only to both dimensions even and concerns the coloring number, **not** unrestricted $\Omega$.

## 1. Statement and normalization

Let $G=P_m\square P_n$ where $m,n$ are positive even integers. Write $T$ for singleton representatives, $P=V(M)$ for the endpoints of a matching $M$ disjoint from $T$, $A=T\cup P$ for occupied sites, and $B=V(G)\setminus A$ for blanks. Assume
$
  \deg_A(t)\le 1\quad(t\in T),\qquad \deg_A(p)\le 3\quad(p\in P).
$
Here degrees count occupied *open* neighbors. The bound is
$
  |T|+|M|\le mn/2.
$

For clarity, these are the exact constraints needed for the coloring problem. In a partial sub-quorum coloring a colored site with $a$ same-color and $b$ differently colored neighbors must have $b\le a+1$. From each color with a monochromatic edge keep the endpoints of just one such edge, and from each remaining color keep one vertex. The latter vertices originally have no same-color neighbor, so satisfy the first bound. A retained edge endpoint had at most two differently colored neighbors: if $b\ge3$ then $a\ge 2$ and $a+b\ge 5$, impossible in a grid. Only its one same-color mate survives, giving the second bound. The objective counts colors. Conversely, use a distinct color for each singleton or matching edge. Taking an independent checkerboard color class as the singleton set attains $mn/2$, and a dissociation set (induced degree at most one) always admits distinct colors. Thus the bound implies $\psi_{\rm sq}=\beta_2=mn/2$ here.

If some $p\in P$ has $\deg_A(p)\le2$, remove its matching edge, blank its mate, and make $p$ a singleton. Its occupied degree drops by one; all other constraints persist and the objective is unchanged. Repeat until
$
   \deg_A(p)=3\quad(p\in P). \tag{1}
$
No condition of uniqueness on $M$ will be required. Regard positions outside the rectangle as unoccupied when examining the four compass directions, but never count them as blanks of a tile. In particular every $P$ has exactly one unoccupied compass direction. Any occupied site with two occupied neighbors is necessarily in $P$.

## 2. Tiles, positive units and signals

Tile the rectangle by consecutive pairs of rows and consecutive pairs of columns, starting at its top and left edges. In a tile $Q$ put
$
  t=|T\cap Q|,\quad p=|P\cap Q|,\quad b=|B\cap Q|,\quad d(Q)=t-b.
$
We need $\sum_Q d(Q)\le0$, since this is $2(|T|+|M|)-mn$. Three singletons in a tile are impossible, and two adjacent singletons force the other two corners blank. If two singletons are diagonal, at most one other corner can be occupied. With only one singleton the tile has at least one blank. Hence positive tiles have exactly two diagonal singletons, one $P$ and one blank, with $d=1$.

A **signal** is a directed matching edge $x\to y$ crossing between tiles with these properties:

1. Both neighbors of $x$ inside its tile are occupied. Its other exterior neighbor (the one distinct from $y$) is therefore unoccupied by (1).
2. The companion of $y$ on the receiving side, i.e. the other corner of its tile on the side crossed, is blank.
3. Put $a$ immediately behind $x$, opposite $y$, and let $e$ be the direction from $x$ to its other exterior neighbor. The edge from $a$ in direction $e$ does **not** belong to $M$ (a missing edge also qualifies).

Every positive tile starts one signal: its sole $P$ site $x$ is matched outward, its two internal neighbors are singletons, and the one on the crossed side forces the receiving companion blank. The third condition holds because $a$ is a singleton.

A signal has a unique local frame, possibly after rotating or reflecting the picture: it arrives from the left in the lower-left corner $y$ of a tile:
    
    ·   ·   |   B   u
    a   x   |   y   z
    --------+--------
    c   h   |   l   r
    f   g   |   s   w

Here the rows and columns are aligned in pairs; letters denote positions except the blank marked B. The matching edge is $xy$, $a$ is occupied, $h$ is unoccupied, and $ac\notin M$. The bottom two tiles are required to exist only in the turning case below.

## 3. Routing a signal

Follow this deterministic rule in the upper-right receiving tile.

* **Straight.** If $u\in T$, $z\in P$ and $z$ is matched to the right, continue with that directed matching edge. Its receiving companion is blank because $u$ already sees $z$. Its internal neighbors $u,y$ are occupied. Its rear neighbor $y$ is matched to $x$, so the third condition holds.
* **Turn.** If $u\in T\cup P$, $z\in P$ and $z$ is matched down to $r$, apply the rule below.
* **Direct stop (N).** In every other case, charge one unit to this receiving tile.

To see which nonnegative tiles could receive a direct stop, note that the corner marked B is fixed and $y\in P$. If $u$ or $z$ is a singleton, both cannot be singletons (they are adjacent and $z$ sees $y$). If $z\in T$ then $u$ must be blank. If $u\in T$ and $z$ is blank, there are likewise two blanks. Thus the only nonnegative receiving case is $u\in T,z\in P$ with $d=0$; then $z$ cannot be matched to $u$ or $y$, so either Straight or Turn applies. In particular an N charge never lands on a nonnegative tile.

For a **Turn**, $r\in P$ and $l$ is occupied by (1) at $y$, whose blank neighbor is above. In fact $l\in P$ because it sees $y,r$. Its neighbors $y,r$ are already matched and $h$ is unoccupied, so $l$ must be matched down to $s$. This proves that the lower row pair exists. The left column pair already exists because it contains $a,x$. Hence the two lower tiles are genuine full tiles even at the boundary of the grid. Now:

* **Lower stop (D).** If $w$ is blank, charge the lower-right tile one unit and stop.
* Otherwise $w\in P$ because it sees $r,s$. If $g$ is blank, **side stop (A)**: charge the lower-left tile one unit, marked at its blank corner $h$, and stop.
* Otherwise $g$ is occupied. Then the neighbor below $s$ is unoccupied by (1) since $s$ sees $l,w,g$. The neighbor to the right of $r$ is also unoccupied since $r$ sees $z,l,w$. The matching partner of $w$ can only be to the right or below because $r,s$ are already matched. Continue with this outward matching edge from $w$. In either direction the receiving companion is one of the two just-proved unoccupied sites; the presence of the matching edge and the aligned full tiling put that companion inside the grid. Both internal neighbors $s,r$ of $w$ are occupied, and whichever is its rear neighbor is already matched upward, to $l$ or $z$ respectively. Thus the third signal condition also holds.

## 4. No merging and finite termination

Each directed signal has at most one successor and at most one predecessor in these rules. For the latter, inspect the tile of the source of a potential successor.

* A starting signal has exactly one $P$ there; a Straight successor has two, and a Turn successor has four. Thus no starting signal has a predecessor.
* For a Straight successor, the other $P$ in the source tile is the previous receiving endpoint $y$. Its matched incoming edge uniquely fixes the predecessor.
* For a Turn successor the source is $w$ in a full $P$ tile. Its two internal neighbors have different matching roles: $s$ is matched inside the tile to the diagonally opposite corner $l$, and $r$ is matched outside the tile to $z$. Consequently $r,s,l$ and the orientation of the displayed frame are uniquely determined. The old $y$ is one step beyond $l$ in the direction from $w$ to $r$, and the matching partner of $y$ determines the old signal. No other predecessor is possible.

Since the set of directed matching edges is finite, a path from a start must terminate: a first repetition would either return to the start or give two distinct predecessors of the repeated signal. Two different starting paths cannot meet, by tracing unique predecessors backward. This assertion concerns the signals, not the tiles. In particular each directed signal contributes to at most one stop, but we must still bound different stops on the same tile.

## 5. Joint accounting for N, D and A

Write $Q$ for a tile receiving charges. Each N uses a distinct incoming matching edge with a blank companion on its entry side. A D tile has exactly three $P$ corners, the matching edge $ls$ internal, and just one crossing matching edge, $zr$, whose companion $l$ inside the tile is occupied. No N can therefore coexist with D, and D can occur at most once: $r$ and the direction toward $z$ determine the displayed lower-right tile frame, and hence $y$ and its matching partner $x$.

For an A charge, the marked corner $h$ is blank, as is $g$ one step farther into $Q$ from the entry side. Its companion $c$ along the entry side faces an occupied $a$ outside $Q$, with $ac\notin M$. The following three facts will be used.

1. At most one A can mark a given blank corner $h$. For a fixed side, $x$ just outside $h$ and the direction along this side outward past $h$ uniquely determine the old signal $x\to y$. If A arrived from both sides at that corner, the two distinct $x$ sites would both have to be matched to the same diagonally exterior $y$, impossible.
2. If $c$ is a singleton with an occupied neighbor inside $Q$, this A is impossible because it would also see $a$.
3. If $c\in P$, this A excludes any N entering $c$ across that same side, by $ac\notin M$.

We bound the total charge on each tile by $\max(0,b-t)$, classifying by its number of blanks:

* **Zero blanks.** No type of charge is possible.
* **One blank.** No A is possible. Only the three-$P$ case can bear a charge, because N stops require a negative tile. D was handled above. For N, only the two corners neighboring the blank could receive an incoming signal with that companion. If both do, use the displayed frame with these two positions $y,u$. The corner $z$ must be matched either down or right, as $y,u$ are already matched. Down forces the $y$ signal to Turn; right forces the $u$ signal to Turn by reflection across the diagonal through the blank and $z$. Thus at most one N stops. This is within the unit capacity.
* **Two diagonal blanks.** No A is possible. There is at most one N per $P$ corner, giving at most $p=2-t$.
* **Two adjacent blanks.** Each A must enter on a side containing one blank and one occupied corner: its two blanks $h,g$ are successive in the inward normal direction. The two occupied corners are adjacent, so by fact 2 only a $P$ corner can be the companion $c$. Each such $P$ has only one entry side with a blank companion for N, and fact 3 excludes simultaneous use of that side for A. Thus there are at most $p=2-t$ charges.
* **Three blanks.** If the sole occupied corner is $P$, an N there excludes the A at its companion blank by fact 3: each blank adjacent to this $P$ can receive A only across the side containing this $P$, since the continuing blank $g$ must be its other neighbor. There is at most one N, so the total is at most three. If the sole occupied corner is a singleton, there is no N. At most one of the two adjacent blanks can receive A because otherwise the singleton sees occupied exterior neighbors on two different sides. Even including an A on the diagonal blank, the sum is at most two.
* **Four blanks.** There are at most four A charges and nothing else.

This gives the claimed capacity in every case. Each positive unit terminates exactly once and every charge fits a negative capacity, so $\sum_Q d(Q)\le0$, as required.

## Context and limitations

The coloring problem, the original representative method and the conjecture are from [Ma, Sahbi and Zhang, *Sub-quorum colorings of graphs*, version 4, Sections 2 and 7](https://arxiv.org/html/2609.25128v4). The fixed square tiling and the observation about the forced blank at a saturated attachment follow [Zhang and Ma, *Mixed-direction matching absorption on rectangular grids*, Part A](https://github.com/the-omega-institute/subquorum-colorings/blob/48728b42d39ab3de5de251c61da5a404ec418a69/docs/GRID_ABSORPTION_PROOF.md). The argument above uses the strengthened representative constraint, not their unrestricted feasible-pair hypothesis. It supplies no bound for odd dimensions without a new boundary argument. It does not depend on a computation, the uniqueness of a perfect matching, or the absence of long runs of full squares.

