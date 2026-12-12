# Period 46 at all depths: arbitrary mixtures of four-bars

**Status: AI-REVIEWED, not formally verified.** This is a restricted
computer-assisted result, not a proof for arbitrary center sets. The
two integer checkers and their logs are part of the proof.

## Statement

Take normal coordinate $x\ge0$ and tangential coordinate $y$ periodic
modulo 46. A target is covered by a selected point plus one offset in
$T=\{(0,0)\}\cup\{(i,j):|i|+|j|=3\}$, using actual integer offsets
before reduction modulo 46. The selected points eventually agree with
the pattern of [Das, Das and Sadhukhan, §4](https://arxiv.org/html/2607.29648v2#S4):
$ax+by-t\bmod46\in\{0,7,14,21\}$, for $(a,b)=(1,7)$ (V tail) or
$(7,1)$ (H tail), allowing tangent reflection. For width $w$ containing
all changes, write $s=K-4w$, where $K$ counts the selected points in
$0\le x<w$ per period. Padding with pure layers preserves $s$.

**Theorem.** Suppose the centers have a periodic partition into
straight four-point runs, called bars. The bar orientations may be
mixed arbitrarily: V parallel to the boundary, H normal to it. Bar
footprints may overlap. At every finite repair depth,

* for a V tail the exact minimum is $s=12$;
* for an H tail $s\ge10$.

This eliminates a saving at period 46 in this partition class. The
hypothesis is not that every ordinary component must itself be a bar:
adjacent groups are permitted. But **every center must be in a bar**.
No result of ten for unrestricted repairs follows. For H one can also
use the simpler [checkerboard potential](../checkerboard-potential/CHECKERBOARD.md).

## 1. Waste, including the physical and deep cuts

The footprint $F(P)=P+T$ of a bar $P$ consists of 46 distinct sites;
within a bar take the union, not the sum of multiplicities. Write
$\mu(x,y)$ for the number of bars covering a site (including sites
outside the half-plane). Define
$$
 W=\sum_{x<0,y}\mu(x,y)+\sum_{x\ge0,y}(\mu(x,y)-1).
$$
All sums are per tangential period. The tail has no waste: ordinary
adjacency components there are exactly the standard bars and the
footprints tile. Indeed, relative to their anchor, the 46 footprint
sites have 46 distinct residues of $ax+by\bmod46$. See also the
residue-flux argument and [checkerboard.py](../checkerboard-potential/checkerboard.py).

Cut before depth $N$ far into that tail. Count $N+b_*$ anchors at
depths below $N$, with anchors the least-coordinate endpoints. Each
pure layer has one anchor. In the V case the net outward flux across
$N$ from anchors to their centers is zero, and from anchors to their
footprints is also zero by symmetry in $x$. In the H case these
fluxes are 6 and 69 respectively: sum the signed normal offsets of
the four centers ($0+1+2+3$), or of the 46 footprint sites (symmetric
about $3/2$). Each offset $i$ contributes $i$ net incidences across
the cut since $|i|$ adjacent anchor layers cross with the indicated
sign. The physical side contributes no correction because $W$ includes
the negative depths. Consequently,
$$
 (s,W)=(4b_*,46b_*)\quad\text{for V},\qquad
 (s,W)=(4b_*-6,46b_*-69)\quad\text{for H}.
$$
In particular **$2W=23s$**, with $s\equiv0\pmod4$ for V and
$s\equiv2\pmod4$ for H.

## 2. A nine-layer potential with free inner boundary

Write $W_{<9}$ for the part of $W$ with $x<9$, **including** negative
depths. We prove $W_{<9}\ge83$. The checker actually proves, at every
tangential period $p=46m$,
$$
 W_{<9}\ge 83p/46.
$$
This part imposes no condition on the inner layers or tail. We only
need the targets at $0\le x<9$ covered by four-bars. For this
relaxation even disjointness of centers is unnecessary.

Index a candidate by normal depth $d=0,\ldots,11$ and time $y$ on the
lifted tangent line. At each integer $y$, first scan the 12 H bars
from $(d,y)$ to $(d+3,y)$ in increasing $d$, then the 12 V bars from
$(d,y-1)$ to $(d,y+2)$ in increasing $d$. These are all bars able
to hit the nine rows. Charge a bar $46$ times its footprint size
in $x<9$. Over one period the total charge is
$46(9p+W_{<9})$. Each nonempty footprint interval in a row is
centered at $y$ for H or $y+1/2$ for V. The checker constructs the
intervals directly from $T$, verifying contiguity and the midpoint.

**Frontier.** Start by granting all tangent positions $z\le4$ free
coverage in every row. Bars of time $y<0$ cannot reach farther than
4. In row $x$ store the first hole $z=y+g_x-4$ of the covered prefix.
Initially $g_x=9$. For a candidate interval
$[y+L-4,y+R-5]$, taking it changes $g_x$ to $R$ if
$L\le g_x<R$, leaving it unchanged otherwise. A disconnected interval
to the right of the hole need not be stored. Indeed, when a later
interval first bridges to its left endpoint from a still earlier
hole, the new interval's left endpoint is no larger, and its midpoint
is no smaller. Its right endpoint is therefore at least that of the
old interval. Equivalently, if the first hole remained after a
sequence that actually covered it, the later witness filling the
previous gap would already have swallowed every ignored earlier
interval starting past that gap. This proves correctness of the
prefix update on an actual cover.

A V at depth $d<9$ cannot be skipped when $g_d=0$: no later
candidate can reach that hole at $y-4$. At the end of the column
all entries are positive and we subtract one to move to $y+1$.
During a scan the digits are in $[0,10]$; at column boundaries in
$[0,9]$. Taking a bar that advances no row can be omitted: skipping
gives the identical state at smaller cost, and a compulsory V always
advances its own row.

**Potential verification.** A label $(c,g)$ dominates $(c',g')$ if
$c\le c'$ and $g\ge g'$ coordinatewise. A larger profile preserves
any possible skip, and taking a fixed action is monotone because
its row update is $g\mapsto g$ below $L$, and $g\mapsto\max(g,R)$
at or above $L$. If the action no longer advances anything, skip it
for free. Thus deleting dominated labels is safe at every step.
The checker keeps the nondominated labels by sorting by increasing
cost, breaking ties by decreasing lexicographic profile, and testing
coordinatewise dominance by a digit trie. The order puts every
possible strict dominator first.

Let $A$ be one column of this scan, subtracting $46\cdot9+83=497$
from the cost at the end. Starting with $P_0=\{(0,(9,\ldots,9))\}$,
iterate $P\gets\operatorname{Pareto}(P\cup A(P))$. The checker
verifies closure on round 54. The resulting 3,918 labels have
costs between $-4473$ and 0, dominate the starting label, and
dominate **all 7,424** final labels of one further column (the last
membership check also uses direct coordinate comparisons).

It follows inductively that after $h$ columns, every actual covering
scan has cumulative charge minus $497h$ at least $-4473$. Indeed at
each step its profile and adjusted cost are dominated by some label
in $P$, and one more column followed by closure preserves this fact.
Take $h$ an arbitrarily large multiple of $p$ and divide out complete
periods. This gives $46(9p+W_{<9})\ge497p$ as claimed. The checker
uses bounded integer costs: even charging every choice throughout
100 rounds plus a check is below $101\cdot24\cdot46^2$; 32-bit
signed arithmetic suffices.

At $p=46$, $2W=23s$, $W\ge83$, and the congruence in Section 1
already imply the H bound. A V saving must have **$s=8$**, and then
$$
 \sum_{x\ge9,y}(\mu(x,y)-1)=92-W_{<9}\le9. \tag{1}
$$

## 3. The last missing standard V forces ten additional overlaps

By translating $y$, take the V phase to be zero. The standard bar
at normal depth $i$ has anchor $(i,-7^{-1}i\bmod46)$. Suppose one
of the standard bars at depths at least 10 is missing **from the
partition**. Choose the deepest such one, at $d$. Translate its
anchor to $(0,0)$; this preserves the standard lattice. Every
standard V at relative depths $1,2,\ldots$ is present.

Let $U$ be the 36 sites of the missing footprint at relative depths
$x\ge-1$. These sites are disjoint from deeper standard footprints.
Any substitute hitting $U$ has its anchor at depth in $[-7,6]$
because $U$ spans $[-1,3]$ and a footprint lies between $-3$ and
$+6$ from its anchor. No such substitute extends past depth 12,
so deeper standard anchors $1,\ldots,15$ suffice for all intersections.
Exclude the missing bar and all already counted deeper standard
bars. This leaves 308 possible substitute placements; truncate each
footprint $B$ to $x\ge-1$.

The [integer checker](mixed_last.py) starts with the deeper standard
footprints as the seen set. Choose the lexicographically largest
uncovered target of $U$, and branch over every substitute $B$ hitting
it. Add $|B\cap\mathrm{seen}|$ to the cost, adjoin $B$ to the seen
set and remove its targets from $U$. Prune exactly when the cost
exceeds 9. The search exhausts 13 recursive nodes and 1,183 branches
without a cover. The cost is precisely the running excess over first
coverage on this restricted set of rows. A legal completion with
cost at most 9 would admit a branch at every step: simply choose
one of its bars witnessing that target. Ignoring any additional bars,
or ignoring disjointness restrictions, only relaxes the test. The
local bound of 10 is attained in the relaxation, not asserted to
extend to a complete repair.

All counted intersections have original depth at least $d-1\ge9$.
They are **disjoint from the nine-layer charge**, contradicting (1).
Thus every standard V at depth at least 10 must be present. Extra
bars at any depth are still allowed.

## 4. Thirteen targets for twelve bars

Use the following set of targets in the original coordinates:
$$
\begin{split}
 Q=\{&(0,9),(0,23),(0,35),(1,0),(3,16),(4,29),(5,40),\\
     &(6,5),(8,21),(9,34),(10,13),(10,45),(12,27)\}.
\end{split}
$$
None is hit by the standard V bars at depths at least 10. Every
other candidate bar hits at most one. These assertions are tested
directly by [mixed_last.py](mixed_last.py): $Q$ has maximum depth
12, so normal anchors beyond 15 cannot hit it, leaving only
$16\cdot46\cdot2=1472$ placements. The targets were found via the
dual of a finite covering LP, but no LP computation is needed to
check the displayed set.

For $s=8$ the total number of anchors before a deep cut $N$ is $N+2$.
The guaranteed standard bars at $10,\ldots,N-1$ account for $N-10$
of them. This leaves just 12 bars, too few for $Q$. This excludes
$s=8$ and proves $s\ge12$ for V. To attain 12, retain all standard
V bars at nonnegative depths and translate the three bars at depths
$-3,-2,-1$ to depth zero, keeping their tangential coordinates. This is
the clamp of the earlier residue-flux argument. The checker verifies
disjointness and coverage of the first three rows; every later target
retains a pure witness. Thus the V minimum is exact.

## Reproduction and scope

Run with assertions enabled, no solver dependencies:

```sh
g++ -std=c++17 -O3 -Wall -Wextra -pedantic mixed_front.cpp -o mixed_front
./mixed_front > front.replay
cmp front.replay mixed_front.log
python -I -S -B mixed_last.py > last.replay
cmp last.replay mixed_last.log
```

The [front log](mixed_front.log) and [last-bar log](mixed_last.log)
record all terminal checks. See also the [independent replay and audit](REVIEW.md). The frontier bound scales to arbitrary
$p=46m$, giving $s\ge166m/23$ in the four-bar partition class, but
the **budget of nine** in (1) is period-specific. For example even
$s=8m$ leaves $9m$ available. Nor does $2W=23s$ hold unchanged
when singletons are allowed. These two obstructions prevent the
present argument from proving the unrestricted conjecture.
