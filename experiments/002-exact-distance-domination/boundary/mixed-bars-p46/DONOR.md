# Local donor certificates and the unconditional coefficient 313/30

**Status: AI-REVIEWED, not formally verified.** This is a finite
computer-assisted inequality on rectangles and a consequence for
periodic half-planes, not a proof of the conjectured sharp coefficient
20. Neither a standard interior nor a bar partition is assumed on
finite rectangles.

The donor proof and original checker were developed by a GPT-6.3 Astra subagent (persistent reasoning). A separate GPT-6.3 Astra subagent independently [audited the proof](../../../../verification/002-exact-distance-domination/REVIEW-DONOR.md) and wrote a [second checker](../../../../verification/002-exact-distance-domination/check-donor.cpp). It closed 141,593 uncompressed keys; projecting those keys reproduced 99,454 compressed keys, peak room 3,871 and terminal deficit 1,802. The coordinator replayed both implementations and the local obstruction and independently matched the two room sums.

Keep the accounting, notation and dependencies of
[EC-LIFT.md](EC-LIFT.md), including the EC, BR and ST transfers.
Use the paid right margin of [EC-RIGHT-MARGIN.md](../../../../verification/002-exact-distance-domination/EC-RIGHT-MARGIN.md). The new
estimates below **replace**, not add to, EC-LIFT's numerical gains.

For an arbitrary exact-distance-three dominating set of $M$ centers
in an $m\times n$ rectangle with $m,n\ge24$, set $G=23M-2mn$,
$F_\ell=(286\ell-13814)_+/5$. Then
$$
      48G\ge136(m+n)-391/4+2F_m+2F_n. \tag{1}
$$
In particular
$$
 E_n\ge \frac{313}{30}n-\frac{222979}{960},\qquad
 \liminf_{n\to\infty} E_n/n\ge\frac{313}{30}.
$$
For any finite-width half-plane repair with standard tail and
tangent period $p=46m$ the side price satisfies
$$
           K-4wm\ \ge\ \left\lceil\frac{313}{60}m\right\rceil .
$$
Thus the period-46 price is at least six at arbitrary depth for
either orientation, with no limitation on exceptional centers.

## 1. Enumerating possible payments, not assuming the unseen absent

Take the ordinary connected components that are straight three-
or four-runs as groups, and give every remaining selected center
its own singleton group. Work on one physical edge using depth $x$
and tangent $y$. For a subfamily $A$ of the eligible edge groups
defined below, use exactly EC-LIFT's raw overlap count $H_P(A)$,
reserve $g_0(P)$, base price $r_P$ and repeated-site weights.
In particular the raw count charges exterior sites as well as
hits by at least two **individual centers**. Keep $L_P(A)=H_P(A)$
for bars. Only the retention estimate for singleton groups changes.

Let $P$ consist of one center $z$ and write $H=H_P(A)$. For any
set $X$ of hypothetical additional centers let $h(X)$ be this
center's raw count after adjoining $X$ to the centers of $A$.
Adjoin by set union. Thus $h(\varnothing)=H$ and a site already
counted in $H$ never enters twice. Form a list of possible lower
bounds on the retained credit under the different payment scenarios:

1. Include $H$ (no payment).
2. For every inward-allowed diagonal position $d$ of $z$, include
   $\max(6,h(\{d\}))-1$. For every two **different positions**
   $d,d'$ include $\max(8,h(\{d,d'\}))-2$. Here inward-allowed
   means simply that the depth is nonnegative, so at positive
   depth all four diagonals are allowed.
3. **Unless an ordinary selected neighbor of $z$ is already
   exhibited in $A$**, also consider the following. For any axial
   unit direction $e$ and a perpendicular unit direction $e'$,
   put $P_e=\{z+4e+ie':i=-1,0,1\}$. Include $h(P_e)-1$ whenever
   all its depths are nonnegative. For opposite directions with
   both triples allowed, include
   $\max(8,h(P_e\cup P_{-e}))-2$.

Let $v$ be the minimum of the list. Set
$$
 L_P(A)=\max\{v,L_{\rm old}(A)\},\qquad
 L_{\rm old}(A)=
 \begin{cases}
  \max(H-2,\min(H,7))& x(z)=0\ \text{and a neighbor is exhibited},\\
  \max(H-2,\min(H-1,6))&\text{otherwise}.
 \end{cases}
$$
The old term is the basic EC-LIFT retention estimate before its
diagonal refinement. Use the bonus $40(L_P(A)-3|P|-g_0(P))_+$.

**Validity.** The transfer rules of ST, BR and EC distinguish two
disjoint types of paying singleton.

* A donor paying a bent point has an ordinary selected neighbor,
  namely that requester, and a selected diagonal point through
  the requester's perpendicular selected neighbor. It has at
  least six raw credits and pays at most one unit per requester.
  Two requesting neighbors cannot be in perpendicular directions:
  then they are diagonally related to each other, forcing at least
  six credits at each, whereas every bent requester has at most
  five. Opposite requesting neighbors force two distinct diagonal
  sites and at least eight credits (BR). This is covered by item 2.
* The donor for a weak three-bar must be isolated in the ordinary
  selected graph, with that requesting bar exactly $P_e$ for some
  axial direction. Two requests must be opposite and force at
  least eight credits (ST, donor check). It pays at most one per
  request. This is item 3, which is suppressed only by a real
  adjacency. An isolated donor cannot also pay a bent neighbor.

All nonnegative-depth possibilities are tested, including positions
not yet exposed. For the actual donors at least one entry of the
list is a lower bound, so its minimum is safe. Every fixed entry is
nondecreasing as $A$ grows. Discovering an ordinary neighbor can
only remove entries in item 3, and never lowers the old term. Thus
the bonus is nondecreasing. This is needed even for old groups when
a new group is inserted.

## 2. Finite geometry and the priced columns

On a side of length $\ell$ demand the first five rows on the
$L=(\ell-42)_+$ columns at tangent margin 21. Skip the side if
$L=0$. Let $U$ comprise every whole group with a hit in this
demanded region. Renumber its columns as $0,\ldots,L-1$ and
**pay** for columns $0,\ldots,L+8$. No coverage is required in
the nine extra columns. For $A\subseteq U$, charge each group's
base price and current bonus at the rightmost tangent of its full
first-five-row hits. A repeated group hit at a physical site is
charged there, weighted by its ordinary EC price. Denote the
resulting bills by $c_y(A)$ as in EC-LIFT (4). These are monotone,
nonnegative, and independent of group selection order.

For clarity, the paid-margin geometry applies without any wider
dimension hypothesis. Each group's anchor depth is at most 7, its
centers have depths at most 10 and tangent margins at least
$21-6=15$, and its physical hits have depths at most 13 and tangent
margins at least $21-9=12$. The opposite depths are at least 13
at the centers and at least 10 at the hits. No corner weight
intervenes. The straight-edge weights
$(152,0,0,0,0,0,32,25,10,9,16,16,16,16)$ are valid even at
depths 10 through 13 since any intervening opposite depth there
also has weight 16. The reserves use only the paying edge.

The four group families are disjoint by the center bounds.
If the physical charged regions overlap, at each site let $m_i$
count covering groups of each paying side family (zero if the site
is not paid there). The weights agree and
$$
   \sum_i(m_i-1)_+\le(\sum_i m_i-1)_+\le m_g-1 ,
$$
since the full group multiplicity $m_g$ is at least one. Thus
EC-LIFT (2) bounds the sum of all the paid bills over the four
sides by $48G-136(m+n)+391/4$.

## 3. The lifted transfer with compressed history

Run the open-column transfer of EC-LIFT with $N=286,D=5$.
For clarity we describe the changes in the [checker](donor.cpp).
A key contains the tangent index capped at nine, the eight pending
scaled bills, and a sorted list of live groups. Each entry contains
a shape (one of 40), a relative tangent, an ordinary-neighbor flag,
and a shared-site bit mask:

* For each shape list its physical sites hit by exactly one of
  its members. Mark each such site if some other chosen group
  also hits it. Its raw credit is its initial credit (all exterior
  incidences and all incidences at internally multiple sites) plus
  the number of marked sites.
* For a singleton, hypothetical additions in §1 simply take the
  union of the current marks with the mask of the candidate
  center hits. The checker precomputes the resulting bonus for
  every mask and both neighbor flags. Diagonal positions are
  indexed separately, not identified by their masks.
* On inserting a group precomputed pair contacts detect center
  coincidences and ordinary adjacencies. As before, reject a
  coincidence and any cross-group adjacency involving a bar.
  For allowable pairs update both marks and adjacency flags by
  union. A group's other contacts cannot disappear when a new
  contact arrives. Pay the inserted group's base fee and bonus,
  and only the **increments** of the bonuses of the old groups.
  The union of occupied physical sites suffices for increasing
  the repeated-hit bill.

Retain a group exactly while its last physical hit is at relative
tangent at least $-9$. A new group hitting the current column
has anchor in $[-6,3]$ and hits only offsets $[-9,9]$. Thus a
retired group cannot touch any new footprint. Nor can its centers
meet or be adjacent to a new group's centers: its last center is
three positions before its last hit. Any marks or adjacency flags
it caused on live groups are **preserved in their entries**.
Consequently the compressed key suffices to calculate all future
increments. The group count in a working list is at most
$19\cdot8=152$ since every live group has an actual selected
anchor, with relative tangent $-15,\ldots,3$ and depth $0,\ldots,7$.
The 160-entry scratch space is sufficient. Each record uses six
bits each for shape and biased anchor, one for adjacency and at
most 46 for the mask.

All other transfer rules are unchanged. Start with empty groups,
zero pending bills and room $N-1$. Negative relative anchors are
allowed. At a hole in the least missing of the five rows take
any group covering it. Deduct new payments through the current
column from the room and update the nine pending scaled costs,
requiring the current and next nine prefix rooms nonnegative.
All selected groups are assigned at nonnegative absolute suffix
columns since they were selected as witnesses of suffix holes.
At a complete column shift, adding $N$ and deducting the first
pending bill. Larger room at an equal **full** key dominates,
and every improved label is queued. Hence exhaustion of the
queue proves an inductive upper bound on all finite paths,
as in EC-LIFT §3.

The [run](donor.log) closes at 99,454 keys, 238,479 within-column
nodes, and maximum room 3,871. There is no node limit; sanity
assertions abort on failure, never prune. At each key let $b$
be its final room and $Q_i$ its pending scaled charges, $1\le i\le8$.
The final readout, not used for pruning, gives
$$
    \max_{\rm keys}\bigl(b+1-N-\sum_{i=1}^8 Q_i\bigr)=1802.
$$
This bounds the expression on every trajectory, since the $Q_i$
are in the key.

## 4. Closing the finite interval

Following the paid right-margin argument, take the **last**
maximum $k$ of $S_t=D\sum_{y<t}c_y(U)-Nt$ for $0\le t\le L+9$.
Then $S_k\ge0$. If $k\ge L$, the scaled full bill is already
at least $NL$. Otherwise put $q=L-k\ge1$. Every nonempty prefix
after $k$ has strictly negative signed sum and hence nonnegative
integer room $Nj-1-D\sum_{y=k}^{k+j-1} c_y(A)$ for every selected
subfamily $A$ and $1\le j\le q+9$.

Following true witnesses through the remaining $q$ demanded
columns passes every test, since even the last step looks ahead
only through paid column $L+8$. At the start of the next column
the room already includes the first paid margin column:
$$
 b=N(q+1)-1-D\sum_{y=k}^{L}c_y(A),\qquad
 Q_i=Dc_{L+i}(A)\quad(1\le i\le8).
$$
No expansion in that extra column is needed. By the bound from §3,
$$
 D\sum_{y=0}^{L+8}c_y(U)
 \ \ge\ Nk+N(q+1)-1-b+\sum Q_i
 \ \ge\ NL-1802.
$$
This gives at least $(286\ell-13814)_+/5$ per side; summing
and using §2 proves (1).

## 5. Consequence for one periodic edge

Fix $p=46m$, a repair of finite width $w$ with $K$ selected
centers in the first $w$ rows, and standard tail. Each full tail
row has $4m$ centers. Choose a fixed even normal width $T$ at
least 24 with $T/2\ge w+6$. Place the repair at one edge of the
infinite strip and its half-turn at the opposite edge, using each
on its nearer half. Choose the tangential shift of the half-turn
so the two pure tails agree. Explicitly, write the standard anchors
as $(x,ax+c)$ modulo 46, with bar offsets $(i,0)$ in the normal
case or $(0,i)$ in the parallel case, $0\le i\le3$.
The half-turn $(x,y)\mapsto(T-1-x,h-y)$ preserves this full
standard pattern for
$$
 h=a(T-4)+2c \quad\text{(normal)},\qquad
 h=a(T-1)+2c+3 \quad\text{(parallel)}
 \pmod {46}.
$$
Thus the join has the intact standard configuration throughout
the required three-step neighborhood on both sides. Elsewhere
the corresponding original repair covers the targets.

Take tangent length $q p$ and fill the first and last three
tangent columns. This changes the size by at most $6T$ and
repairs every possible loss of a distance-three witness.
The price per period before that end correction is based on
$4mT+2s$ centers for $s=K-4wm$. The rectangle excess is therefore
$46qs+O(T)$. Divide (1) by $qp$ and let $q\to\infty$ at fixed $T$:
$$
      48\cdot46s/p\ge136+2\cdot286/5=1252/5 .
$$
This is the asserted side bound after integrality.

## 6. Sharpness of the local test and reproduction

A [period-15 partial family](donor_obstacle.py) consists of a
parallel four-bar at depth 2 with tangents 3 through 6, a parallel
three-bar at depth 0 with tangents 11 through 13, and singleton
centers $(4,12),(6,9),(6,12),(6,0)$. It covers the first five
rows and passes the group adjacency conditions. The [bill](donor_obstacle.log)
is 858 per period, exactly $15\cdot286/5$. Thus the rate is sharp
for this local bill and these five required rows. It first misses
$(5,y)$ for $y=0,1,8,9,12$. It is **not** a half-plane solution.

For the fixed motif there is a small add-only obstruction observed
in the coordinating review. Among these missed targets take the
three classes $0,1,8$ modulo 15 on the lifted line. Any pair is
adjacent or at distance at least seven. No center can serve the
latter pair by the triangle inequality. An adjacent pair cannot
share a distance-three witness by bipartite parity, and a
self-witness cannot serve its neighbor. Thus even a nonperiodic
add-only completion needs at least three new centers per 15
columns in the asymptotic mean. To cover **just these five classes
of holes** three suffice: repeat $(4,10),(4,14),(5,12)$ per
15 columns. They respectively reach classes $8,12$; $12,1$;
and $9,0$ (also $12$ by self). This is not a bound for
rearrangements or an improvement of (1).

Run the EC, BR and ST dependencies of EC-LIFT and then the
following in this directory (standard C++17 and Python 3).

```sh
g++ -O3 -march=native -std=c++17 -Wall -Wextra -pedantic donor.cpp -o donor
./donor > donor.replay
cmp donor.replay donor.log
python3 -I -S -B donor_obstacle.py > donor_obstacle.replay
cmp donor_obstacle.replay donor_obstacle.log
```

[The staged deeper-row certificate](DONOR-DEEP.md) strengthens the unconditional linear coefficient to 11.
