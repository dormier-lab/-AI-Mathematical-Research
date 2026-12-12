# A six-step context certificate for the unconditional boundary excess

**Status: AI-REVIEWED, not formally verified.** This is an exact computer-assisted
lower bound on finite rectangles. It is not a solution of the proposed
sharp coefficient 20. There is no condition on the interior, on the number
or arrangement of defects, or on periodicity.

Use the accounting of [edge_charge.md](edge_charge.md) (EC), including
its prerequisites [split_stability.md](split_stability.md) (ST) and
[boundary_reserve.md](boundary_reserve.md) (BR). We use the geometry and
the exhaustive-list method of [first_last.md](first_last.md) (FL), not
its numerical search result. All new finite computations are in
[six_step.cpp](six_step.cpp); see [the transcript](six_step.log).

For an $m\times n$ rectangle $R$, $m,n\ge24$, let $D$ be any
exact-distance-three dominating set. Write $G=23|D|-2mn$,
$T_\ell=(\ell-59)_+$ and $F_\ell=(416T_\ell-1496)_+$. Then
\[
 48G\ \ge\ 136(m+n)-391/4+\frac{2F_m+2F_n}{12}.                 \tag{1}
\]
On a square, in particular,
\[
 E_n\ \ge\ \frac{77}{9}n-\frac{35111}{192}
 \quad(n\ge24),\qquad
 \boxed{\displaystyle\liminf_{n\to\infty}\frac{E_n}{n}\ge\frac{77}{9}.}
\]
This replaces the extra term of earlier edge estimates, not adds to it.

**Idea.** A cheap window can hide an expensive witness just past its end.
First, a local rule transfers part of a repeated outer hit to a neighboring
four-bar, so that one can charge the contact even if its witness is hidden.
Second, the known groups on two low windows determine the list on every
window between them when their starts are at most twelve apart. For each
low start, use the furthest low starts within six steps on its left and
right. Their lists give a better bound for the **middle start only**. A
finite graph potential controls the mean shortfall of these middle starts.
The cost of incomplete context is paid by intervening high starts.

## 1. One common price assigned to each central column

On one physical side of length $\ell$ take tangent coordinate $j$ and
inward depth $d$. Central columns have $24\le j\le\ell-25$.
A center $p$ covers $T(p)=p+\mathcal T$, where
$\mathcal T=\{0\}\cup\{v:\|v\|_1=3\}$. An ordinary edge has length one.
Every whole ordinary connected component of selected centers that is a
straight run of exactly three or four forms a bar group. All other
selected centers form singleton groups.

For a group $P$ let $C_P=\bigcup_{p\in P}T(p)$, let $B_P$ count exterior
incidences **with** multiplicity, and let $m_g(x)$ count how many groups
cover $x$. Keep EC's reserve $g_0$, weight $f$, and
\[
 r_P=184|P|+40(B_P+g_0(P))-\sum_{x\in C_P\cap R}f(x).
\]
Write $u_P$ for the final credit of $P$ above $3|P|+g_0(P)$ under the EC
transfers. The only global budget we use is EC (2):
\[
 \sum_P(r_P+40u_P)+\sum_{x\in R}(m_g(x)-1)f(x)
 \ \le\ 48G-136(m+n)+391/4.                                   \tag{2}
\]
All summands are nonnegative. The inequality allows unclaimed triple-site
credit. No transfer or stability assumption of EC, BR or ST is modified.

Call a group *top* if its least depth is at most three. Define
$S_P=\{j:(j,0)\in C_P\}$ on the full outer line; it is nonempty exactly
for top groups. A group of least depth $4,5,6$ is called *secondary*.
Write $n_P(j)$ for the number of its centers in column $j$.

### A contact redistribution

Let $P$ be a four-bar at depth three in columns $x,\ldots,x+3$, with a
central hit, and let $Q$ be a three-bar at depth zero with middle column
$c=x-5$ or $c=x+8$. Say $P$ faces $Q$ at the nearer endpoint $e$.
The quantity $h^*(e)$ counts the sites of $T(e)$ that are exterior or
covered by at least two selected centers, as in ST. If $h^*(e)<6$, call
the contact deficient. In that case we move **80 price units** from a
repeated outer hit in the three columns $c-1,c,c+1$ to $P$.

To see that this is legal, translate $c$ to zero. The target $(0,1)$
must have a witness. Members of $Q$ do not cover it and any external
ordinary neighbor of the bar is unselected. The seven possibilities are
$(\pm3,1),(\pm2,2),(\pm1,3),(0,4)$. With the chosen witness and the
internal overlaps of the facing four-bar, the respective lower bounds on
the endpoint at $(5,3)$ are as follows. Reflect the table for $(-5,3)$.

| witness tangent | $-3$ | $-2$ | $-1$ | $0$ | $1$ | $2$ | $3$ |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| endpoint credit | 4 | 4 | 5 | 6 | 6 | 6 | 7 |

Thus at most one contact at $Q$ can be deficient. In that case the
witness is off the central axis and covers an outer target in
$\{-1,0,1\}$ already covered by $Q$, from a different group.
The checker recomputes the needed tests in **contacts**. Choose one such
repeated site. Different $Q$ have disjoint triples of columns. A repeated
outer site supplies at least 152 units under (2); using 80 once is safe.

Let $b_P$ count deficient contacts of $P$ and let $a_j$ indicate a site
chosen to supply such a transfer. For a central column fix the price
\[
\begin{aligned}
 p_j={}&\sum_{P:j\in S_P}\frac{r_P+40u_P+80b_P}{|S_P|}
       +152\bigl(m_g(j,0)-1\bigr)-80a_j\\
     &+\sum_{P\ {\rm secondary}}\frac{n_P(j)}{|P|}\,r_P .       \tag{3}
\end{aligned}
\]
Here $m_g(j,0)$ abbreviates $m_g((j,0))$. In particular a secondary
normal bar pays all of $r_P$ in one column, and a parallel bar divides
it equally among its columns. Secondary groups do not use their $u_P$.
This is one fixed price, not a price chosen separately for each window.

### Range and corners

For a top group charged at a central hit, all its centers are within six
tangential steps of that hit and all its footprint sites within nine;
their depths are at most nine. A secondary group charged at a central
center has center depths at most nine, footprint depths at most twelve,
and footprint columns at distance at least $24-3-3=18$ from either end.
The straight-edge weights at depths zero through eleven are
$(152,0,0,0,0,0,32,25,10,9,16,16)$, and 16 thereafter in the relevant
range. Even at width 24, depth twelve has opposite depth eleven, also
of weight 16. The charged groups are disjoint between sides: all their
centers have depths at most nine from the paying side and distance at
least 18 from the adjacent sides. Their footprints need not be disjoint.
The middle column of a donating $Q$ is at least 16 from the ends, so even
a donating site outside the central interval is at least 15 from either
end, has weight 152 and cannot be reused by an adjacent side. Such an
outside site can supply its transfer directly from (2), even though
its own price does not appear on the left below.

Consequently $p_j\ge0$ and
\[
 \sum_{\text{all central columns on all sides}}p_j
           \le48G-136(m+n)+391/4.                               \tag{4}
\]

## 2. A lower price from two outer lists

Work on a contiguous interval $I=[0,11+h]$ of central columns after
translation, $0\le h\le12$. Suppose we know the complete groups whose
outer hits meet $I$. Let $D_0$ be the union of their centers, $C$ the
union of their footprints, and $V$ the half-plane centers whose **own**
footprint meets $I\times\{0\}$. A site in $V\setminus D_0$ is absent.
So is an ordinary neighbor of a listed bar outside that bar. Other
unlisted sites are not declared absent. The checker excludes conflicts of
centers, adjacency to another group's bar, and a depth-zero run of three
singleton groups with all five other ordinary neighbors known absent, as
in FL §2.

### Forced centers and credit estimates

The centers
\[
 F=\{(j,4):1\le j\le10+h,\ (j,1)\notin C\}
\]
are forced and secondary. Here is the full visibility rule also used
below. When a target $(j,y)$, $y=1,2,3$, has margin at least $y$ on
both sides of $I$, any witness of depth at most three has an individual
outer hit in $I$. The maximum distance from $j$ to a nearest such hit,
by target depth (rows) and witness depth $0,1,2,3$ (columns), is
\[
 \begin{pmatrix}1&2&1&1\\1&0&2&2\\0&1&1&3\end{pmatrix}.
\]
The only entry exceeding $y$ is the depth-one self-witness; its hits
at $j\pm2$ cannot both lie outside an interval of length at least 12
containing $j$. For any witness deeper than three the tangential
displacement is at most $y-1$. If it is in a top group, that group is
normal and contains a depth-three center in its column, so is listed.
At $y=1$ the only remaining possibility is $(j,4)$. Reject the list if
such a forced center is adjacent to a listed bar.

Use $A=D_0\cup F$. For each listed group compute the raw partial total
$H_P$ of overlaps, counting each member $p$ separately:
\[
 h_A(p)=|T(p)\cap(\{d<0\}\cup\bigcup_{z\in A\setminus\{p\}}T(z))|,
 \qquad H_P=\sum_{p\in P}h_A(p).
\]
Use the single-witness strengthening of FL §3. For each ordinary neighbor
of a member of $P$ in the rectangle still uncovered by $A$, try each of
its thirteen possible witnesses, excluding negative depths,
$V\setminus D_0$, and ordinary neighbors of listed bars. A listed bar
member cannot witness a currently uncovered target either. Take the
minimum recomputed total among these choices, rejecting if none exists.
Take the **maximum**, not sum, of these lower bounds and $H_P$; call
the result $H'_P$. The tested ordinary neighbors are physical sites:
listed centers have depth at most six and tangential displacement at most
six from a central column. Each witness is at most four steps from the
center.

Use the retention estimate of FL §3 for singletons,
$L(H)=\max\{H-2,\min(H-1,6)\}$. With a known selected ordinary
neighbor in $D_0$ at a depth-zero singleton, use
$L(H)=\max\{H-2,\min(H,7)\}$. This follows from EC's donor rules:
one payment costs at most one, two require at least eight credits,
and a nonisolated boundary donor needs at least nine. For bars use
$L(H)=H$. Thus
\[
 u_P+2b_P\ \ge\ \max\{0,L(H'_P)-3|P|-g_0(P)\}.
\]
For a parallel four-bar at depth three we have the additional lower bound
\[
 u_P+2b_P\ \ge\ H_P-12+\sum_e(6-h_A(e))_+,                    \tag{5}
\]
where the sum uses endpoints facing listed $Q$. Indeed, a facing endpoint
has either actual credit at least six or an incoming transfer worth two
credits. The endpoints are distinct and $g_0(P)=0$. Use the maximum of
these bounds; (5) uses the **raw** partial credit, not the strengthened
one.

For a length-12 subwindow $W$ of $I$, use these lower bounds on top
shares, the exact group repeat count, and deduct 80 once for each listed
$Q$ with a repeated site among its three center columns in $W$. Every
actual deduction inside $W$ is included, since a donating $Q$ itself
hits the site, and over-deduction is safe.

## 3. Covering the remaining targets by whole secondary groups

Within $W$ index columns locally from 0 to 11. Use targets at depths
$y=1,2,3$ with local margins at least $y-1$ **and** margins in $I$
at least $y$. This is up to $12+10+8=30$ targets. Remove targets in
$C$ (not the footprints of $F$). Every remaining target is served by
a secondary group with a witness in $W$, by the visibility rule. Include
all possible secondary group placements with at least one member in
$W$, even those straddling its ends. Their prices $r_P$, recomputed in
the checker, are:

| Minimum depth | single | parallel 3 | normal 3 | parallel 4 | normal 4 |
| ---: | ---: | ---: | ---: | ---: | ---: |
| 4 | 135 | 357 | 204 | 444 | 244 |
| 5 | 100 | 245 | 164 | 290 | 158 |
| 6 | 49 | 77 | 64 | 120 | 60 |

A placement costs $r_P$ times its fraction of members inside $W$, exactly
as in (3). For its hit mask $M_P$ and residual target mask $B$, compute
\[
 e(0)=0,\qquad
 e(B)=\min_{P:\min B\in M_P}
 \left(\frac{|P\cap(W\times\mathbb Z)|}{|P|}r_P+e(B\setminus M_P)\right).
\]
This is a set-cover relaxation: remove all hits of the group chosen for
the first uncovered target. Ignoring incompatibilities can only lower the
minimum. A group can never be needed again after all its hits are removed.

This fee is the **only** secondary contribution used in the final window
estimate. For quick rejection of a single list the checker can first
reserve 111 per forced depth-four center, because the depth-four row of
the table permits this for each such member. This preliminary bound is
never added to $e(B)$. Write $\lambda_W$ for the resulting full estimate.
We have $\lambda_W\le P_W:=\sum_{j\in W}p_j$.

## 4. Exhaustive low lists and segments

A window is low if its **actual** price $P_W<510$. The local estimate
certifies a necessary condition, not an extension test.

For $h=0$ generate all single-window lists. Use size $1,3,4$, both directions except for
size one, and least depth $0,\ldots,3$. For the unshifted hit set $S$
use all anchors $-\max S,\ldots,11-\min S$ with a nonempty translated
window hit mask. This gives 320 placements. The top reserve $g_0$ is
$1+\mathbf1_{d\le2}+\mathbf1_{d=0}$ for singletons; for parallel and
normal three-bars it is respectively $(10,7,4,1)$ and $(8,3,1,1)$ in
depth order; for four-bars it counts exterior sites of individual
multiplicity one within that group. The checker recomputes $r_P$
from the footprints, exterior incidences and straight-edge weights.

**Why full repeat prices are safe during pruning.** Before allowing a
partial list to charge 152 per excess incidence, **pre-deduct 80** from
the $r_Q$ share of every parallel depth-zero three-bar $Q$ whose middle
column lies in $[-1,12]$. These are all the triples that could fund a
transfer from a repeated site of the window, whether or not a partner
is known. The outer hits of $Q$ are the nine consecutive positions
$c-4,\ldots,c+4$ and $r_Q=184$. At least four hits are in the window
when the pre-deduction applies, so even then the base price of this
placement is at least
\[
           184\cdot4/9-80=16/9>0.
\]
Every other placement has nonnegative base price. This is precisely
**Group::base** in the checker. The pre-deduction remains valid even
if the receiving four-bar lies outside the window or has only one hit
inside. For any partial list, its sum of these base prices plus 152 times
its repeats is a nondecreasing lower bound on any completion. In
particular, no low list can have more than three excess incidences,
since $4\cdot152>510$. It has at most 15 groups.

For another monotone pruning term, **prepare** and **augment** keep one
bit per member-site incidence of each chosen group, initialized with
exterior and internal overlaps. Adding a group marks any additional
incidences covered by that group; no bit is ever erased. For this
pruning only, apply the first (weaker) singleton retention bound or
the bar bound to the partial count, take excess above $3|P|+g_0(P)$
clipped at zero, multiply by 40 and prorate over hits. This bound uses
no contact uplift, while the possible **outgoing** discounts have
already been paid in the base prices. The provisional **floor** in
the single-list evaluation likewise starts from the pre-discounted
base, not from an undiscounted count. It adds the provisional
depth-four bound and the newly computed top credit estimates, not
another copy of the incremental pruning term. The final estimator
instead starts afresh and uses §2's possible-repeat deductions and §3's
group cover fee.

The recursion is exhaustive:

1. **visit** branches on the first uncovered outer target. In a fixed
   order, try every compatible group hitting it. When continuing to
   the next option, block earlier alternatives for this target. In
   any eventual list, the earliest available member hitting this
   target can be chosen without blocking another required member.
   Nonmonotone hole tests are not used to cut partial lists.
2. On full outer coverage **append** evaluates the list and also
   tries all compatible increasing-index subsets of supplemental
   groups. They may hit only repeated targets. This continues even
   if the current full list failed the estimator. Only geometric
   conflicts and the monotone bounds cut extensions.

The checker evaluates 3,944,475 lists and keeps 10,740: respectively
8,488, 1,852, 400, 0 with zero through three excess incidences.
In particular **every actual low list is retained**.

For endpoints at separation $1\le h\le12$ match stock lists by the
set of whole groups hitting both windows, with absolute anchors, not
by just their incidences on shared columns. Shared groups can exist
even at $h=12$. Merge the left groups and the nonshared right groups
and recheck conflicts. Since the windows cover $I$ without a gap,
their union contains all groups hitting **any** window between them.
Apply §§2–3 with this full information, rejecting if either endpoint
can no longer be low. For each intermediate window $j$ its list is
obtained by restricting to groups hitting it and translating their
anchors by $-j$. It can be treated as potentially low only if it is in
the stock and $\lambda_j<510$. This does not require the other
intermediate windows to be low.

A retained **segment** is identified by its separation and the two
endpoint list IDs; at separation zero the endpoints coincide.
The two IDs determine the union uniquely. The checker records all such
segments and, for each potentially low window in them, its stock ID
and upper shortfall bound $(510-\lambda_j)_+$. There are 184,259
segments including the single-window ones.

## 5. Context graph and its transition certificate

Number the eligible windows on one side by start position. For each
actual low start $z$ let $z-A$ and $z+B$ be the furthest low starts
to the left and right at distance at most six, allowing $z$ itself.
Then $0\le A,B\le6$. Use their segment of span $A+B$ and mark its
index $A$. This is a **context**. The checker accepts any such mark
whose start is potentially low, without checking that the endpoints
really are furthest. This relaxation retains every true context.
There are 315,459 states.

For the marked start let $\delta$ be its upper shortfall bound from
the full segment. Its state reward and a gap cost are
\[
 w=\delta-15(\mathbf1_{A<6}+\mathbf1_{B<6}),\qquad
 C(d)=94d-30\min(d-1,6).                                       \tag{6}
\]
Only the marked window is charged. The others supply information.

**Short gaps.** Consider consecutive actual low starts $z,z+d$,
$1\le d\le6$, with radii $(A,B)$ and $(a,b)$ respectively. Necessarily
$d\le B,a$. The old context contains the new marked start and conversely.
If $A+d\le6$ then $a=A+d$, because the old left endpoint is still in
range and no earlier one can have newly entered range. Otherwise allow
every $a\in[d,6]$. In reverse, if $b+d\le6$ then $B=b+d$; otherwise
allow every $B\in[d,6]$.

Both segments contain the common subsegment with low endpoints
\[
                z+d-a,\qquad z+B.
\]
In the old segment its endpoints have relative indices $A+d-a,A+B$;
in the new one they have indices $0,a-d+B$. The complete outer group
lists at these two endpoints must agree, and the subsegment must itself
be retained. Accordingly **wire** constructs outgoing and incoming links
with key (gap $d$, common subsegment ID, old right radius $B$). Any outgoing
and incoming links with the same key give an allowed transition. This
may include extra transitions, but the preceding argument ensures every
true transition is present. Notice that an intermediate index used as
a low endpoint here is low in the actual configuration, so its list was
not lost in §4.

**Long gaps.** For $7\le d\le12$ require $B=a=0$ and require a retained
segment of span $d$ between the marked list IDs. For $d\ge13$ require
only $B=a=0$ and relax the cost to $C(13)\le C(d)$.

**Potential.** Starting with $V=0$, repeatedly perform the simultaneous
update
\[
 V_{\rm new}(y)=\max\{V(y),\ \max_{x\to y}(V(x)+w(x)-C(d))\}.
\]
For short gaps the maximum is factored through each key. For gaps
7 through 12 it is factored through the pair of endpoint IDs, and for
larger gaps through a single maximum. This gives exactly the graph
update without building all pairs of links. Integer units are $1/2520$:
all hit counts from one to ten, and all group sizes, divide 2520.
At iteration 29 the entire integer vector is unchanged and its maximum
is $2266992/2520=899.6$. Thus the computed vector is a certificate that
\[
  0\le V\le900,\qquad
  w(x)\le V(y)-V(x)+C(d)                                     \tag{7}
\]
on every actual transition. No extrapolation from a sample of paths or
assumption that a long side is periodic is used.

## 6. Paying for incomplete context and the finite bound

Let $T=T_\ell$ be the number of eligible starts. Write
$z_1<\cdots<z_s$ for the low ones, and $d_i=z_{i+1}-z_i$.
If $A_i<6$, the start $z_i-6$ is high or lies outside the eligible
interval. The analogous statement holds for $B_i<6$ at $z_i+6$.
In a gap containing $d_i-1$ high positions, at most
$\min(d_i-1,6)$ of these can be six steps to the left of a low
start, since they must lie in the last six positions of the gap.
The same bound holds to the right, with the first six. For each
direction a high position can account for at most one start. With
the two ends there are at most twelve more such indications: count
the six positions immediately before the first low and the six
immediately after the last low, including outside starts if necessary.
Hence
\[
 \sum_{i=1}^{s}(\mathbf1_{A_i<6}+\mathbf1_{B_i<6})
 \ \le\ 12+2\sum_{i<s}\min(d_i-1,6).
\]
For $s\ge1$, sum (7) for all but the last low start and bound the
last shortfall by 510 directly. The correction in (6) cancels the
interior gap cost:
\[
\begin{aligned}
 \sum_W(510-P_W)_+
 &\le 900+94(z_s-z_1)+510+12\cdot15\\
 &\le 94T+1496 .
\end{aligned}
\]
The bound is immediate if $s=0$. Consequently
$\sum_W P_W\ge(416T-1496)_+$. Windows are twelve columns long;
each central column is counted at most twelve times in this sum.
All prices (3) are nonnegative, so
$\sum_j p_j\ge F_\ell/12$ on this side. Summing over the four sides
and applying (4) proves (1).

## 7. Reproduction

In a directory containing **six_step.cpp** run:

~~~sh
g++ -std=c++17 -O3 -march=native -Wall -Wextra -Wpedantic \
    -D_GLIBCXX_ASSERTIONS six_step.cpp -o six_step
./six_step > replay.log
diff -u six_step.log replay.log
~~~

The C++17 checker generates all masks, groups, windows, graph links and
the potential itself. It has no input files, floating-point comparisons,
solver calls, randomness or network dependency. Checked site indexing
is injective. The target masks have at most 30 bits and the incidence
masks at most 52. The group-cover recursion can always use at most
30 singleton placements at cost at most 135 each before scaling.
The potential uses signed 64-bit arithmetic; even 60 iterations of the
largest possible reward are far below the sentinel magnitude. The
first replay of this version took about 7.6 seconds excluding compilation;
runtime is not a premise of the proof.

The coordinator independently replayed the exact C++ program and reviewed the contact, stock and transition proofs. A separate [independent implementation](../../../verification/002-exact-distance-domination/check-six-step.cpp) reverses the search ordering and uses a backward potential, obtaining the same bound. The unconditional-lower-bound worker used GPT-6.3 Astra (persistent).

Opposite-side doubling as in the [periodic strip transfer](../../../proofs/002-exact-distance-domination/linear-width-for-side-counterexamples.md) also gives $K-4wm\ge\lceil77m/18\rceil$ for every finite depth at period $46m$.

The [complete independent mathematical review](../../../verification/002-exact-distance-domination/REVIEW-SIX-STEP.md) records the reverse-direction implementation and the additional exact visibility tests.
