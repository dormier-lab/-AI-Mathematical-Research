# A five-row lifted transfer for an unconditional coefficient of 10

**Status: AI-REVIEWED, not formally verified.** This is a finite
computer-assisted inequality on rectangles, not a proof of the proposed
sharp coefficient 20. No periodicity, standard bulk, bar partition
hypothesis, or bound on the number of exceptional centers is assumed.

Use the accounting of the project notes [edge_charge.md](../edge_charge.md) (EC),
[boundary_reserve.md](../boundary_reserve.md) (BR), and [split_stability.md](../split_stability.md) (ST).
The new part is a finite-interval variant of [LIFT](LIFT.md), applied
to the full EC surplus, with a diagonal refinement of the retention
bound used in [six_step.md](../six_step.md). None of the numerical gains in those
later edge-window estimates is added to the new estimate.

Let $D_0$ be any self-or-exact-distance-three dominating set of an
$m\times n$ rectangle, with $m,n\ge28$, and put $G=23|D_0|-2mn$.
Write $F_\ell=(52\ell-3650)_+$. Then
$$
     48G\ge136(m+n)-391/4+2F_m+2F_n. \tag{1}
$$
In particular
$$
      E_n\ge10n-\frac{19597}{64},\qquad
      \liminf_{n\to\infty} E_n/n\ge10 .
$$
The constants in the additive error have not been optimized.

## 1. The global budget and local bills

An ordinary edge has length one. As in EC, take each *whole*
ordinary connected component of selected centers that is a straight
run of length three or four as a group. Every other selected center
forms its own singleton group. Write
$T=\{(0,0)\}\cup\{(u,v):|u|+|v|=3\}$ and
$C_P=\bigcup_{z\in P}(z+T)$ for a group's footprint. Let $m_g$
count groups covering a site, $B_P$ count exterior incidences of
individual centers of $P$ with multiplicity, and $g_0(P)$ denote EC's
reserve. For the EC weight $f$, put
$$
 r_P=184|P|+40(B_P+g_0(P))-\sum_{z\in C_P\cap R}f(z),
$$
where $R$ denotes the rectangle. Let $u_P$ be the excess over
$3|P|+g_0(P)$ of credits retained by $P$ after EC's payments and
claims. EC (2) gives the nonnegative budget
$$
 \sum_P(r_P+40u_P)+\sum_{z\in R}(m_g(z)-1)f(z)
 \ \le\ 48G-136(m+n)+391/4 . \tag{2}
$$
Inequality is sufficient: some triple-site credits may be unclaimed.

On a side of length $\ell$ take inward depth $x$ and tangent $y$,
both starting at zero. Use the central columns $24\le y\le\ell-25$.
Let $U$ consist of the full groups having a hit in one of these
columns at a depth $0,\ldots,4$. A bar anchor has the smallest
depth and tangent in its group, and a singleton is its own anchor.
Every group of $U$ has anchor depth $d\le7$, all its centers at
depths at most 10, and all its nonnegative footprint depths at most
13. Its footprint's tangent span is at most nine, so even the
off-interval hits are at least 15 from each adjacent side. The
opposite edge is at depth at least 14 from any of these hits.
Therefore all calculations use exactly the straight edge:
$$
 (f_0,\ldots,f_{13})=(152,0,0,0,0,0,32,25,10,9,16,16,16,16).
$$
The reserves are $1+\mathbf1_{d\le2}+\mathbf1_{d=0}$ for singletons;
$\max(1,10-3d)$ and $\max(1,8-5d)$ for parallel and normal
three-bars respectively; and the number of exterior sites covered
by exactly one member of the group for four-bars.

For a subfamily $A\subseteq U$ let $\mu_A(z)$ count its **groups**
covering $z$. For $P\in A$ put $H_P(A)$ equal to the sum over its
centers of their numbers of footprint sites that are exterior or
covered by at least two **individual centers** of $A$. This is a
lower bound on their raw full credits. For a bar set $L_P(A)=H_P(A)$:
the transfers do not take credits from bars. For a singleton write
$H=H_P(A)$. The basic lower bound on retained credit is
$$
       L_P(A)=\max\{H-2,\min(H-1,6)\}.
$$
Indeed, the ST/BR/EC donors pay at most two, and two payments require
at least eight raw credits. At depth zero, **only if an ordinary
selected neighbor is already in $A$**, use instead
$$
       L_P^0(A)=\max\{H-2,\min(H,7)\}.
$$
The known neighbor rules out an isolated donor. A nonisolated
boundary donor paying a bent neighbor has at least nine credits
before payment (EC, depth-zero lemma). With no payment it retains
at least $H$.

**Diagonal improvement.** In this same known-neighbor case let
$H_\Delta(A)$ be the minimum raw credit of the singleton over
adjoining the center at either of the two inward diagonal sites
$(1,y-1),(1,y+1)$, with the original singleton at $(0,y)$.
Use set union, so an already present diagonal is not counted twice.
Then strengthen the last expression to
$$
      L_P(A)=\max\{ L_P^0(A),\min(H,H_\Delta(A)-2)\}. \tag{3}
$$
If the point makes any payment, its requester is bent. The
requester has an ordinary selected neighbor perpendicular to its
step to this donor. Such a neighbor is diagonally displaced from
the donor and cannot be outside the rectangle. Thus at least one
of the two tested diagonals really is selected, and at most two
units are paid. Otherwise at least $H$ is retained. The test
considers **both** possible diagonals regardless of what has been
exposed; it does not infer nonselection from missing information.

Every $L_P$ above is nondecreasing under enlarging $A$:
$H$ and each diagonally augmented raw count are nondecreasing, and
switching to the known-neighbor formula cannot lower the estimate.
Define
$$
   v_P(A)=\bigl(L_P(A)-3|P|-g_0(P)\bigr)_+\le u_P .
$$

Assign each group to the greatest tangent $\ell_P$ of any of its
hits in the first five rows, taking its **entire** footprint before
truncating the tangent interval. In a central column use the bill
$$
 c_y(A)=\sum_{P\in A:\ell_P=y}(r_P+40v_P(A))+
             \sum_{x=0}^{13} f_x(\mu_A(x,y)-1)_+ . \tag{4}
$$
These are nonnegative integers, order independent and monotone in
$A$. An assigned column outside the central interval need not be
charged. Every target of a central column in the
first five rows has a witness in $U$.

The four side sums of $c_y(U)$ together are at most (2).
Indeed centers of groups used on a side are at depth at most 10
and at least 15 from adjacent sides. The charged target regions are
at depth at most 13, with tangent margins at least 24. Hence
neither group allowances nor repeated-hit allowances can be
counted by two sides. The raw credit comparisons are individual
lower bounds after the same global EC transfers, not new transfers.

## 2. A finite suffix, not a periodic cut

Write $L=(\ell-48)_+$ for the number of central columns. Renumber
the full bills on that interval as $c_0,\ldots,c_{L-1}$.
Work with integers $N,D>0$, aiming for $N/D$ per column.
Take the **last** maximum of
$$
 S_t=D\sum_{y=0}^{t-1} c_y-Nt,\qquad 0\le t\le L,
$$
at $t=k$. In particular $S_k\ge S_0=0$. Reindex the suffix of
length $q=L-k$ from zero. Every nonempty prefix of the suffix has
strictly negative signed sum and hence for every subfamily $A$
$$
 b_j(A)=N(j+1)-1-D\sum_{y=0}^{j}c_{k+y}(A)\ge0
                     \quad(0\le j<q). \tag{5}
$$
The suffix deficit $Nq-D\sum_{y=k}^{L-1}c_y=S_k-S_L$ is at
least the deficit of the entire interval, $-S_L$. Subfamily bills
retain the original geometry after shifting tangents by $k$;
no group is split at the cut.

The transfer below bounds all reachable column-start rooms $b_j$
by some $B$. For $q\ge10$ it can follow true witnesses at least
to the start of $j=q-10$, since each move tests prefixes at most
nine columns ahead. The selected family is a subfamily of $U$.
Thus the actual room at $j=q-10$ is at most $B$, and the suffix
deficit through that column is at most $B+1$. The last nine
columns add at most $9N$ since their true charges are nonnegative.
For $q\le9$ the same conclusion follows without any transfer.
Consequently
$$
 D\sum_{y=0}^{L-1}c_y\ge\bigl(NL-9N-B-1\bigr)_+. \tag{6}
$$
This argument does not require extension of a finite edge to a
periodic or infinite arrangement.

## 3. Exact transition and memory radius

The [checker](ec_front.cpp) starts at column zero of the suffix with
the empty subfamily, room $N-1$, and zero pending charges.
Groups crossing the cut are allowed; all their off-cut hits are
used in computing group credit. Only the repeated-site fees at
negative absolute suffix tangents are omitted. Each group selected
to cover a hole has $\ell_P$ at or beyond the current column,
so that all its group fee and later increases are accounted for.

At each column $j$ require rows $0,\ldots,4$. Choose the least
missing depth and branch over all its possible covering groups.
There are 40 shapes at tangent zero: singleton, parallel or normal
three- or four-bar at depths $0,\ldots,7$. A shape has centered
tangent offsets in $[0,3]$ and hits in $[-3,6]$, so anchor tangents
relative to $j$ in $[-6,3]$ suffice. Only actual hits qualify.
Reject coincidences of centers and ordinary adjacencies between
different groups when either group is a bar. We do **not** insist
that a tentative family of adjacent singleton groups extend with
that classification. This only relaxes the problem.

The structural key at a column start is:

1. $\min(j,9)$;
2. the sorted list of shape identifiers and anchor tangents
   relative to $j$ for all selected groups in offsets $[-24,2]$;
3. the current scaled bills $D c_{k+j+t}(A)$ at offsets
   $t=1,\ldots,8$.

The separate label is $b_j(A)$. During a column, offset $+3$
becomes available for new anchors and $+9$ for affected sites and
fees. No preceding move has reached $+9$ at the start of this column.

**Why $-24$ suffices.** The new group may have relative anchor $-6$.
Two groups whose anchors differ by more than nine cannot intersect
in their footprints, overlap in centers, or have ordinarily adjacent
centers. Thus an old group whose credit can change has anchor at
least $-15$. Its old raw credit, known-neighbor condition and the
two diagonal tests can be computed exactly using the other groups
with anchors at least $-24$: no earlier group can touch its footprint
or contribute a neighbor. The diagonal tests add only hits in the
old singleton's own footprint for this calculation. No deeper
recursion is needed since we do not use other groups' retained
credits to compute any given group's raw credit.

**Accounting implementation.** A shape stores the union of its
physical hits, the subset hit by exactly one of its members
(`one`), its centers and their ordinary neighbors. Its initial
raw credit `h0` is the number of exterior incidences with
multiplicity plus all incidences at its internally multiple physical
sites. For an old group, add the number of its `one` sites hit
by at least two groups, using the `second` masks. For a new group
use the `first` masks of all previously occupied sites. In the
depth-zero diagonal test, add the number of still unshared `one`
sites hit by each possible diagonal, taking the smaller count.
The code's two diagonal bit masks are translates of $T$ by
$(1,\pm1)$, restricted to meaningful indices.

The new group contributes its entire $r_P+40v_P$ at $\ell_P$.
For each affected old group the routine `fee` adds **only**
$40(v_P(A\cup\{Q\})-v_P(A))$ at that old group's assigned column,
where $Q$ is the newly selected group. It computes the neighbor
condition and both possible diagonal increments before and after the
addition. No old fee is charged twice. In addition every newly
repeated physical hit contributes its $f_x$ at its own column.

Scale by $D$. All increments to the prefix through $j$ are deducted
from the current room; those in future columns update the pending
bills $q_1,\ldots,q_9$. The truncated index $\min(j,9)$ suffices for
deciding which repeated hits lie before the cut: every new hit is
at offset at least $-9$. Even if an old group's assigned column is
farther back, it is necessarily nonnegative in suffix coordinates
because the group was selected for an earlier suffix target.
Reject negative room $b'$ or any negative value of
$$
          b'+Nt-\sum_{i=1}^{t}q_i\qquad(1\le t\le9).
$$
All tests are necessary by (5); earlier separate prefixes are
forgotten. A choice fills a hole, so there are at most five choices
before the column is complete. At a complete column shift offsets
left by one, discard anchors now below $-24$, and use room
$b'+N-q_1$. This also applies if the column was already full.

**Dominance.** At identical structural keys every legal choice
sequence from the smaller room is available from the larger room,
with unchanged structural updates and unchanged difference of rooms.
The queue stores any strictly improved label, comparing full keys
(not merely hashes). When it empties every final maximum has been
expanded; its successors are bounded by the maxima at their keys.
Induction therefore bounds every finite trajectory. The exact
enumeration need not reproduce a true family's order: a true
completion always supplies one eligible witness to the next hole,
and every selected subfamily meets (5).

## 4. Runs, finite constants and an obstruction

| version | $N$ | $D$ | structural keys | within-column nodes | max room $B$ |
|---|---:|---:|---:|---:|---:|
| [baseline](ec_baseline.log), without (3) |569|11|365,190|889,878|7,494|
| [diagonal](ec_front.log), with (3) |52|1|300,765|725,125|685|

There is no node limit or period cutoff. Integer sanity assertions
abort on failure, never prune. In particular the room assertion
$0\le b\le100000$ stays far from its upper endpoint.

For the diagonal run the right side of (6) is $(52\ell-3650)_+$.
Sum over the four sides and use (2), obtaining (1). For a square
this gives $48E_n\ge480n-14600-391/4$, as claimed. The baseline
would instead give $(569\ell-39928)_+/11$ per side, or asymptotic
coefficient $439/44$.

The [period-11 obstruction](ec_obstacle.py) shows why improving
the retention formula matters. Take a normal three-bar at tangent
2 and depths 2 through 4, and the six singletons
$(0,7),(0,8),(3,6),(3,9),(6,7),(6,8)$, repeating in tangent.
These groups are compatible with all the tested adjacency rules
and cover rows 0 through 6. Their baseline bill is exactly 569 per
period; see the [arithmetic](ec_obstacle.log). Thus the baseline
local inequality cannot reach rate 52. Both outer singleton
credits are eight, and each possible diagonal adds two raw hits,
so (3) allows eight retained credits rather than seven at each,
raising this particular bill by 80. The pattern misses sites in
row 7 and is **not** a proposed half-plane construction.

## Reproduction

Run the earlier EC, BR and ST checks as well as the following in
this directory. C++17 and Python 3 suffice.

```sh
g++ -O3 -march=native -std=c++17 -Wall -Wextra -pedantic ec_front.cpp -o ec_front
./ec_front > ec_front.replay
cmp ec_front.replay ec_front.log
g++ -O3 -march=native -std=c++17 -Wall -Wextra -pedantic -DBASELINE ec_front.cpp -o ec_baseline
./ec_baseline > ec_baseline.replay
cmp ec_baseline.replay ec_baseline.log
python3 -I -S -B ec_obstacle.py > ec_obstacle.replay
cmp ec_obstacle.replay ec_obstacle.log
```

See also the [coordinator’s proof audit and exact replay](EC-LIFT-REVIEW.md) and the [independently implemented closure and review](../../../../verification/002-exact-distance-domination/REVIEW-EC-LIFT.md). [Opposite-side doubling](../../../../proofs/002-exact-distance-domination/linear-width-for-side-counterexamples.md) now gives an unrestricted surplus of at least $5m$ at each tangential period $46m$ and any finite return depth.

A [separate paid-margin refinement](../../../../verification/002-exact-distance-domination/EC-RIGHT-MARGIN.md) improves the finite error to $40519/192$ on squares and applies already for $n\ge24$. It leaves the linear coefficient unchanged.

[The donor refinement](DONOR.md) improves the unconditional slope to $313/30$ and the unrestricted period-46 surcharge to at least six.
