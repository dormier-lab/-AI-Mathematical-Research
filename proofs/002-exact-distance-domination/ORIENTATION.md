# Paying for orientation changes across a square

**Status: UNVERIFIED candidate.** This note depends on the
[periodic side reduction](segmented-side-finite-transfer.md), its
[explicit local rigidity radius](effective-side-extraction.md), and the split-three/four
stability estimate reviewed in [REVIEW-SPLIT.md](../../experiments/002-exact-distance-domination/boundary/REVIEW-SPLIT.md).
The result is a lower bound involving side infima, not a proof of
the value 20.

## Statement

Let $\sigma_a$ be the infimum of $s=(23K_0-2wp)/p$ over the periodic
side patterns of the reduction having normal coefficient of absolute
value $a\in\{1,7\}$. In local coordinates $a=1$ means four-bars
parallel to the side and $a=7$ means perpendicular. Signed coordinate
changes and phases are allowed. Set
\[
           \sigma=\min(\sigma_1,\sigma_7),\qquad
           \Delta=|\sigma_1-\sigma_7|.
\]
Both infima are at most five by the width-three constructions and
are finite below: pairing one candidate on opposite sides with cost
five on the remaining sides would otherwise violate even $E_n\ge0$.
Then
\[
 4\sigma+2\min(\Delta,1/420)
 \ \le\ \liminf E_n/n
 \ \le\ \limsup E_n/n
 \ \le\ 4\sigma+2\Delta.                                    \tag{1}
\]
In particular $\Delta\le1/420$ suffices for existence of the limit
and its equality to $2(\sigma_1+\sigma_7)$. The proof does **not**
establish that this small-anisotropy condition holds.

## 1. Defects that can be charged inside a cut

For an exact-distance-three cover $D$ of the square let $S$ denote
the count of centers not in straight ordinary components of length
three or four. Use singleton groups for these centers and single
groups for each straight three- or four-point component. A group
footprint is the **union** of its members' full footprints. Let
$\nu(x)$ count how many such group footprints contain $x$. Mark
the following set $Y$ inside the square:

1. every singleton-group center;
2. the middle of every three-bar;
3. every site with $\nu(x)\ge2$.

Let $Q=\{r\ge w\}$ have side length $N=n-2w$, $E_Q=23|D\cap Q|-2|Q|$,
and $Y_w=|Y\cap Q|$. Use $w\ge140$ with $N$ sufficiently large. On
the same straight cut intervals as the side reduction, mark a column
bad if its sup-radius-132 square meets $Y$, and let $b=b_w$ be the
number of bad columns across all four sides. Each remaining column
has the radius-60 phase agreement required in the reduction. Indeed,
within radius 128 of its cut site all targets are covered by precisely
one four-bar footprint: any singleton witness is at distance at most
three and any three-bar footprint is within four of its middle.
Thus the local proof of **EFFECTIVE.md** applies verbatim; it only
requires a unique four-bar footprint at each test site.

The key estimate, **valid for each such cut**, is
\[
                   Y_w\le 4 E_Q+O(b+1).                       \tag{2}
\]
The constants are independent of $w,n,D$. We give the bookkeeping
because the corresponding global inequality cannot simply be applied
to the restriction $D\cap Q$, which need not cover $Q$.

First, the total number of marks on the whole square is $O(E(D))$.
The split stability inequality gives $S+N_3\le E(D)$, where $N_3$
counts the three-bars. The group areas are 13, 37, 46. Their total
minus the area of the square is
$(E(D)+3S+5N_3)/2\le3E(D)$, bounding the number of overlaps.
Hence $|Y|\le4E(D)$.

**Clipping convention.** For any uniformly bounded, bounded-range
directed arc family $A(u,z)$, write its flux through the cut as
\[
       \Phi_Q(A)=\sum_{u,z} A(u,z)
          (\mathbf1_Q(u)-\mathbf1_Q(u+z)).
\]
For each family below its flux is $O(b+1)$. Indeed, on clean donor
columns the local data match a reference phase, so the cancellation
of the side reduction applies: row totals per 46 consecutive source
columns do not depend on depth, and central inversion exchanges $z$
and $-z$. Arc range is at most six, within the six-column corner trim.
When there are no such arcs in a perfect phase the cancellation is
immediate. Incomplete 46-column remainders cost only $O(1)$ per run.
This argument applies to the actual incidence arcs as well as local
transfers, without assuming that any phase extends inside $Q$.

Let $S_Q$ count singleton centers in $Q$ and $M_{3,Q}$ count sites
in $Q$ belonging to three-bars. We claim
\[
               S_Q+\tfrac13 M_{3,Q}\le E_Q+O(b+1).            \tag{3}
\]
Use the split stability proof with $h^*$ denoting overlap or exterior
incidences and $J_Q=\sum_{x\in Q}(\mu(x)-2)_+$ as in the side
reduction. Its claims of one extra unit at triple-covered sites can
be directed from the claimed site to the claimant. Each such site
is in the physical square, has multiplicity exactly three, and is
claimed at most once. Thus units received by centers in $Q$ total
at most $J_Q+O(b+1)$: the range is three, and no such claim crosses
a clean cut because perfect phases have only single and double
coverage.

Implement the remaining transfers by pooling the original credits
and any claimed units uniformly inside each three- or four-bar,
including the sender. Each isolated donor sends one third to each
member of a requesting three-bar; the total sent per such request
is one. The ordinary-neighbor payments to low bent centers are
unchanged. All payment ranges are at most five. Pure cut columns
have only the internal uniform four-bar payments. The split stability
proof guarantees at least four credits per singleton, $10/3$ per
three-bar member and three per four-bar member after pooling.
Summing only in $Q$ therefore gives
\[
    S_Q+M_{3,Q}/3
      \le \sum_{u\in D\cap Q}(h^*(u)-3)+J_Q+O(b+1)
      = E_Q+O(b+1).
\]
The last equality is the incidence-flux identity of the side
reduction before transfers. This proves (3). The number of three-bar
middles in $Q$ differs from $M_{3,Q}/3$ by $O(b+1)$, since no
three-bar crosses a clean cut.

**Group-area flux.** Give every member $u$ of a group $P$ an arc of
weight $1/|P|$ to each point of its union footprint. Range is at most
six. The amount received at $x$ is $\nu(x)$, and each member sends
13, $37/3$ or $46/4$ according to its type. Clipping yields
\[
 \sum_{x\in Q}(\nu(x)-1)
   =\tfrac12 E_Q+\tfrac32 S_Q+\tfrac56 M_{3,Q}+O(b+1)
   \le 3E_Q+O(b+1)
\]
by (3). Adding at most $E_Q+O(b+1)$ singleton centers and three-bar
middles proves (2). In particular $E_Q\ge-O(b+1)$.

## 2. A local orientation test of radius 26

Call a site deep enough in the physical domain clean for this test
if its sup-radius-26 square avoids $Y$. Every site of its concentric
radius-22 square is then in exactly one four-bar footprint. The
bar containing the original site in its footprint has an anchor
within six. The radius-16 forcing test in **EFFECTIVE.md** gives the
six parallel neighbors of that bar.

Every ordinary neighbor of the original site is also in a footprint
of the same orientation. To see the only point needing verification,
consider the vertical bar from $(0,0)$ to $(0,3)$, with the forced
neighbor type
$U=\{\pm(7,-1),\pm(-3,7),\pm(4,6)\}$. Its footprint is the ordinary
radius-three neighborhood. A site one step beyond it has distance
four to the bar. At $x=4$, levels 0 through 2 are covered by the
bar based at $(7,-1)$ and level 3 by the one based at $(4,6)$.
The opposite side follows by inversion about $(0,3/2)$. On the upper
arc $4\le y\le7$, $x=-(7-y)$ is covered by the bar based at $(-3,7)$;
$x=7-y$ for $y\le6$ is covered by the bar based at $(4,6)$, and
$y=7$ was already included. The lower arc follows by inversion, and
the other forced type by reflection. These uses of ordinary
neighborhoods are valid for **four-bar union footprints**, not
for individual centers.

It follows that any two clean sites differing by a diagonal unit
step have the same bar orientation: they have a common ordinary
neighbor, and both tests give the unique orientation of its footprint.
The common neighbor need not itself have a clean radius-26 square.

## 3. Paying for orientation conflicts between adjacent sides

Use the cut and unsplit good blocks of the side reduction, with the
defects $Y$ and radius 132. The same harmonic choice gives
$wb=O(n/\log n)$, $w^2=o(n)$. Give the cheaper relative orientation
the name "cheap", breaking a tie arbitrarily. Let $q$ count the
tangential columns of the extracted blocks with the other orientation.
As before their total length is $P_*=4n-O(w+b+1)$.

In the coordinates of $Q=[0,N-1]^2$ at each of its four corners,
join adjacent sides by the diagonal sequence
\[
        (0,t),(1,t-1),\ldots,(t,0),
 \qquad 6\le t\le\lfloor(N-1)/2\rfloor-27 ,
\]
using reflected coordinates at the other corners. There are
$2N-O(1)$ such diagonal paths. Their side endpoints are distinct,
and all but $O(b+1)$ paths have both endpoints in extracted blocks.
At most $q$ of these paths use a noncheap endpoint. If both endpoints
are cheap, the two physical orientations are perpendicular, since
the sides are adjacent. By the local test some path site must be
within sup distance 26 of a mark in $Y$.

A mark belongs to the inflated path neighborhoods of at most one
corner, since the four triangles enlarged by 26 lie in disjoint
corner squares by the upper cutoff on $t$. At that corner it can
affect at most 105 diagonal indices: $t$ differs from the sum of its
two corner coordinates by at most 52. Marks outside $Q$ within 26
of it number $O(b+1)$, since projecting to a nearest cut side
either yields a bad column or lies within bounded distance of a
corner. This proves, by (2),
\[
         2N-q\le105Y_w+O(b+1)\le420 E_Q+O(b+1).               \tag{4}
\]

The extraction argument with the actual interior retained in the
count gives
\[
 E_n\ \ge\ \sigma P_*+\Delta q+E_Q-O(w^2+w(b+1)).
\]
By (2) and (4), the interior contributes at least
$\max(0,(2n-q)/420)-O(w+b+1)$. For every $q\ge0$ one has
\[
         \Delta q+\max(0,(2n-q)/420)
               \ge2n\min(\Delta,1/420).
\]
This proves the lower half of (1). For the upper half take, for each
orientation, a side pattern within any prescribed positive tolerance
of its infimum. Use the same bulk on the square, an appropriate
tangential translation on each side, the two candidates on their
respective pairs of opposite sides, and bounded corner patches as in
the converse of the side reduction. First let $n$ tend to infinity,
then the tolerance to zero. This proves (1).

The diagonal argument also charges arbitrary differences of phases
if one uses radius 132 instead of 26, with a larger constant.
The orientation-specific argument above needs only the local parallel
neighbors and is quantitative even without estimating the energy
of a particular grain-boundary construction.

