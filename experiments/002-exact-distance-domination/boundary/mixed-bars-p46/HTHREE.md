# The sharp H price with three exceptional centers

**Status: AI-REVIEWED, not formally verified.** This is a restricted
computer-assisted result. It does not assert the unrestricted
period-46 bound.

Use the terminology of [MIXED.md](MIXED.md). Let the half-plane
have tangent period 46 and a pure H tail, with bars perpendicular to
the side, at some arbitrary finite depth. Suppose the selected centers
admit a periodic partition into straight four-bars of either orientation
and **exactly three** singleton groups. Then
$$
                         \min(K-4w)=13.
$$
This completes the three-exception case together with [THREE.md](THREE.md).
The two additional ideas are a shift of the whole infinite tail after
a local pattern is detected, and exact branching on the remaining
integer deficit of a price bound that is not quite strong enough alone.

## 1. Enlarge the search space before choosing a canonical witness

Normalize the H tail to standard anchors $(x,-7x\bmod46)$ using a
translation and, if necessary, a reflection of the tangent coordinate.
Allow **multisets** of bars and singleton groups with repeated centers.
Each group has one incidence per site of its own actual footprint;
different groups each contribute an incidence, including identical copies.
Require full coverage, exactly three singleton groups per period,
and exactly the normalized pure H pattern sufficiently far in.
We count **center occurrences** with multiplicity in this relaxation,
not the cardinality of their union. A genuine partition gives exactly
its original cost. The original pure center tail is also a pure
bar tail in any such finite-exception partition, as in [MIXED.md](MIXED.md):
sufficiently deep standard centers only form isolated four-runs.

For a far cut $N$, write $N+b$ for the number of bars anchored at
depths less than $N$. The center excess $s$ before this cut and
the global group waste $W$ satisfy
$$
 s=4b+3-6=4b-3,\qquad
 W=46b+39-69=46b-30,\qquad 2W=23s+9 .
$$
Indeed, the sum of the forward offsets of the four H centers is 6;
the signed sum for their 46-site footprint is 69 by symmetry about
$3/2$. Exactly one H starts per depth near the cut, so these are the
two net fluxes to subtract when passing from anchor counts to actual
counts below $N$. Negative depths are included as waste, and positive
depths far inside have multiplicity one. For a genuine repair the
excess is $K-4w$, since extending its selected-center cut into the
pure tail adds exactly four centers per row.

If a cheaper multiset with $s<10$ exists, choose one minimizing its
deepest missing standard H anchor depth $d$, using $d=-1$ if none is
missing. We minimize **over all such multisets**, not merely over
partitions of a fixed center set. In particular $b\le3$, $W\le108$.
Then let $I$ count singleton occurrences of depths 0 through 11.
The bounds from [THREE.md, §1](THREE.md) still hold: repeated
ordinary actions may be taken just once (redundant actions have
nonnegative bills), a marked occurrence and an ordinary occurrence
at the same position are permitted, and a same-depth pair at
tangential gap **zero** is handled exactly as for gaps 1 through 3,
by a single V bar of bill 46 versus two actual bills of 13.
These relaxations are for the front estimate only.

|$I$|front waste at least|remaining budget at most|cutoff $w_*$|$g$|permitted local singletons|
|---|---:|---:|---:|---:|---:|
|0 or 1|82|26|25|16|3|
|2|59|49|53|38|1|
|3|40|68|65|50|0|

We will prove $d<w_*$ in each row. This is a bound on the missing
**anchors** of the canonical witness. Extra groups at greater depths
are allowed, and $w_*$ is not assumed to be a bound on the original
center repair width.

## 2. A phase-changing tail replacement

Suppose $d\ge w_*$. Recenter the missing anchor at $(0,0)$; relative
depth $x$ means physical depth $d+x$. Set apart **one** standard H
copy at each relative depth $i\ge1$. Additional copies are not set
apart. All these standard anchors have tangent $-7i\pmod{46}$ after
recentering.

Choose an integer $8\le k\le g+6$ and a phase $h\pmod{46}$.
Outside the set-apart copies, suppose we can find $k+1$ bar
occurrences, each of which satisfies at least one of the conditions

* its relative anchor depth is $x\ge9-k$, in either orientation; or
* it is an H bar with $-k\le x<0$ and tangent $h-7x\pmod{46}$.

Delete exactly those $k+1$ occurrences and the one set-apart copy
per depth $i\ge1$. Install exactly one new H bar at every relative
depth $i\ge-k$ with tangent $h-7i\pmod{46}$. Leave all other group
occurrences untouched, including any duplicates. The installation
is in the physical half-plane since
$d-k\ge w_*-g-6\ge3$ in all cases.

**Coverage everywhere.** The new tail covers every target at relative
depth $x\ge6-k$: a complete H tiling covers it, and an omitted anchor
of depth less than $-k$ reaches at most $5-k$. Any deleted bar of
the first kind reaches no shallower than $6-k$, and the old set-apart
tail reaches no shallower than $-2\ge6-k$. Every deleted bar of the
second kind is restored at exactly its old position, so shallower
targets also retain coverage. This argument includes all sites
outside the local test window.

**Price and normalization.** For a sufficiently far physical cut $N$,
the deleted anchors below the cut number
$(k+1)+(N-d-1)=N-d+k$, exactly the number put back below it.
The center and footprint fluxes near the cut are unchanged, since
both tails have one H anchor per depth. Thus $b$ and $s$ are
unchanged. All three singleton occurrences are retained. Translate
the entire configuration tangentially by $-h$ to return to the
normalized phase. Every standard anchor from physical depth $d-k$
on is now present, strictly improving the deepest missing depth.
This is impossible by minimality.

## 3. Exhausting the local window

The [integer wall checker](hthree_wall.cpp) uses the windows in the
table from §1 and the same missing-anchor recursion as in
[ONE.md, §2](ONE.md). Charge only footprints in relative depths
$[-g,15]$. These start at physical depth at least 9 and so do not
double-count the front. When $I=2,3$ they start at least at depth
15; every one of the $I$ front singleton footprints ends by depth
14. Thus the local bounds on singleton occurrences are valid.

Start with the union of the set-apart H footprints through relative
anchor 18; the next one starts affecting targets only at depth 16.
Require coverage of all sites in $[-g,6]$, taking the deepest
uncovered target and then the largest tangent in that row. Every
candidate witness has anchor in $[-g-6,9]$ and reaches at most 15.
Use both orientations and the allowed number of true singleton
groups. The missing H is excluded, and duplicates of the fixed
deeper H bars can never witness an uncovered target. For every
step charge the number of incidences already covered, on the whole
charged window. This never exceeds the global available waste for
a subfamily of a feasible witness. A repeated copy of a selected
group is unnecessary to cover any remaining target.

As in [TWO.md, §2](TWO.md), never take an H at $(1,0)$ with a
singleton at $(0,0)$, nor an H at $(-1,0)$ with a singleton at
$(3,0)$. These pairs can be regrouped on the same center occurrences
into the missing H and a singleton without removing any deeper
standard anchor. Finally, discard a completed branch whenever §2
applies to the bars actually chosen in that branch. The code counts
all bars of the first kind, then takes the maximum phase frequency
among second-kind bars not counted already. If the total reaches
$k+1$ one may simply take any $k+1$ of those occurrences; the
unchosen ones do not affect the replacement. No property of
unseen groups is required.

All three windows exclude a canonical witness with $d\ge w_*$;
see the [wall log](hthree_wall.log). Hence all standard anchors
of physical depth at least $w_*$ are present.

## 4. Closing the finite case when the dual alone fails

Set apart one standard H at each physical depth at least $w_*$.
There are at most $w_*+3$ other bars and exactly $I$ front and
$3-I$ deeper singletons. Give targets the nonnegative integer weights
in [hthree_prices.txt](hthree_prices.txt), zero outside the listed
depths $0,\ldots,w_*+5$. Every set-apart footprint has weight zero.
Write $A$ for the total target weight, and $B,C,D$ for the maximum
weight of a bar, a front singleton and a deeper singleton, respectively.
All placements through anchor depth $w_*+8$ are checked; none
beyond can meet positive weight. The available deficit is
$$
 R=(w_*+3)B+IC+(3-I)D-A .
$$

|$I$|$A$|$B$|$C$|$D$|$R$|
|---|---:|---:|---:|---:|---:|
|0|30,485,583|1,048,570|537,734|345,772|−88,307|
|1|30,449,522|1,048,570|364,879|350,339|−24,005|
|2|59,479,421|1,048,570|332,287|371,735|276,808|
|3|72,057,083|1,048,574|324,287|944,166|218,810|

Negative $R$ immediately rules out coverage. For positive $R$ we
use integrality. For any partial list of groups, charge the sum of
their individual caps minus the weight of the **union** of their
footprints. On adding a group $G$ this increases by
$$
 \operatorname{cap}(G)-\operatorname{wt}(G)
 +\operatorname{wt}(G\cap U),
$$
where $U$ is the earlier union. This is nonnegative, and if a
completion is possible the charge cannot exceed $R$: a complete
list covers all weight and has at most the stated stocks.

The [integer checker](hthree_fixed.cpp) only requires coverage of
all targets in the first **six** depths, which none of the set-apart
groups reach. Pick the first uncovered site in row-major order,
branch on every group hitting it subject to the stocks and residual
budget, and use the whole price table for the charge, not just
the first six depths. Both searches fail, with respectively
10,384,454 and 4,946,712 nodes. Thus even the necessary six-row
condition cannot hold. See the [terminal log](hthree_fixed.log).
No inference from floating-point optimality is involved.

## 5. Attainment and reproduction

Since $s=4b-3$, ruling out $s<10$ forces $s\ge13$. The H two-exception
witness of [TABLE.md](TABLE.md) has the unused site $(0,2)$.
Add that singleton to get $w=4,K=29,s=13$. The
[direct checker](three_witness.py) verifies both three-exception
witnesses with disjoint centers, the true offsets and the actual
tail; [output](three_witness.log).

In addition to the earlier linked front estimates:

```sh
g++ -O3 -march=native -std=c++17 -Wall -Wextra -pedantic hthree_wall.cpp -o hthree_wall
./hthree_wall > wall.replay
cmp wall.replay hthree_wall.log
g++ -O3 -std=c++17 -Wall -Wextra -pedantic hthree_fixed.cpp -o hthree_fixed
./hthree_fixed < hthree_prices.txt > fixed.replay
cmp fixed.replay hthree_fixed.log
python -I -S -B three_witness.py > witnesses.replay
cmp witnesses.replay three_witness.log
```

[Optional price discovery](hthree_dual.py) and its
[numerical log](hthree_discovery.log) are separate from verification.

See also the [separate proof audit and exact replay](HTHREE-REVIEW.md).

A [second independent review](../../../../verification/002-exact-distance-domination/REVIEW-HTHREE.md) separately implements the terminal search and the periodic tail geometry of the phase replacement.
