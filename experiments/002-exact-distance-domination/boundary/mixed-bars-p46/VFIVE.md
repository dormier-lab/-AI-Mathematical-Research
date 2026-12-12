# The sharp V price with five exceptional centers

**Status: AI-REVIEWED, not formally verified.** This is a restricted
computer-assisted result, not a proof of the unrestricted side inequality.

At period 46 and arbitrary finite repair depth, suppose the selected
centers admit a periodic partition into straight four-bars of either
orientation and **exactly five** singleton groups, and the tail is V
(parallel to the side). The exact minimum of $s=K-4w$ is **13**.

Use the multiset relaxation of [HTHREE.md, §1](HTHREE.md) and
the V normalization of [VFOUR.md](VFOUR.md). Thus multiplicities
are allowed even for coincident centers, and each group bills its
own footprint once per site. The normalized pure V pattern has
one anchor $(x,13x\bmod46)$ per depth. With $N+b$ bars anchored
before a sufficiently far cut $N$, both V fluxes are zero and
$$
     s=4b+5,\qquad W=46b+65,\qquad 2W=23s+15.
$$
Assume $s<10$. Then $s\le9,b\le1,W\le111$. Among all such
multisets with five singleton occurrences and the prescribed
normalized tail choose one minimizing its deepest missing
standard V anchor depth $d$ (take $-1$ if none is missing).
Only then let $I$ count singleton occurrences of depths 0 through 11.

## 1. Splitting the waste

|$I$|front at least|remaining at most|cutoff $w_*$|$g$|permitted local singletons|
|---|---:|---:|---:|---:|---:|
|0 or 1|82|29|31|16|5|
|2|63|48|39|24|3|
|3|62|49|46|31|2|
|4|62|49|55|40|1|
|5|62|49|60|45|0|

The front counts all exterior hits plus overcoverage at depths
0 through 8. The first row uses [TWO.md, (1)](TWO.md). For
$I=2$, [VFOUR.md, §1](VFOUR.md) allows a total surcharge at most
20 on the baseline 83. Indeed if one singleton is nonspecial,
mark the other for 6 and pay 14. For two special occurrences
at gap at least 7 mark both separately for 12. At smaller gaps
use either the joint block of surcharge zero or the relaxed V
action of surcharge 20, including a coincident pair. For the last
three rows use the conserved exterior tariff of
[TARIFF14.md](TARIFF14.md), which has no singleton limit.

## 2. Canonical exclusions, including a four-singleton exchange

Assume $d\ge w_*$. Put the missing anchor at relative coordinates
$(0,0)$ and set apart one standard V occurrence at each relative
depth $x\ge1$. The physical depth is $d+x$. Take
$5\le k\le g+6$ and a common phase $h\pmod{46}$. Outside the
set-apart occurrences, call a bar eligible if its relative anchor
depth is $x\ge6-k$, or it is a V bar at $-k\le x<0$ with tangent
$13x+h\pmod{46}$. Call a singleton eligible if $x\ge6-k$.

Neither of these patterns can occur:

* $k+1$ eligible bars;
* $k$ eligible bars and four eligible singleton occurrences.

For the first, apply the V replacement of [VFOUR.md, §2](VFOUR.md).
For the second, delete exactly those $k$ bar occurrences and
four singleton occurrences as well as one set-apart occurrence
per depth $x\ge1$. Install a V bar in phase $h$ at each relative
depth from $-k$ onwards. These anchors are in the half-plane since
$d-k\ge w_*-g-6=9$. The new tail covers every target at relative
depth at least $3-k$, as any omitted anchor reaches at most
$2-k$. All deleted singleton footprints start at or beyond $3-k$,
as do the eligible bars of the first kind. The old tail reaches
no shallower than $-2\ge3-k$. Every deleted V of the second kind
is reinstated at its original position, so shallower targets are
also covered. One new copy suffices for coverage even if several
identical copies were removed.

Now split one untouched bar reaching the physical edge into its
four singleton centers. Such a bar exists: the four deleted
singletons were at physical depths at least $d+6-k\ge15$, and
the remaining singleton alone hits at most three edge sites.
An edge-reaching bar has anchor depth at most three and therefore
was neither deleted nor installed. The split preserves coverage.
Before any sufficiently far cut $N$, the number of bars removed
including this split is
$$
         k+(N-d-1)+1=N-d+k,
$$
equal to the number installed. The four removed singleton
occurrences have also been replaced by four; both V fluxes are
unchanged. Thus the original $b$ and price are preserved. Translate
the whole configuration tangentially by $-h$. Every standard
V from physical depth $d-k$ onwards is now present, contradicting
minimality. This argument uses only the listed chosen occurrences,
not any assumption about unchosen groups; $I$ need not stay fixed.

Also exclude a V shifted by one tangential unit at relative depth
zero together with a singleton filling its missing end, as in
[THREE.md, §2](THREE.md). Exclude four singleton occurrences at
the four centers of the missing V: regroup them into that V and
split an edge-reaching older bar, which again exists because the
fifth singleton cannot cover the full edge. Both regroupings
preserve coverage, total bar count and singleton count and every deeper
standard anchor.

## 3. Last-missing-anchor tests

The [wall checker](vfive_wall.cpp) uses the recursion of
[VFOUR.md, §2](VFOUR.md), covering relative depths $[-g,3]$
and charging overlaps in $[-g,15]$. These start at physical depth
at least $d-g\ge15$, so there is no double count with the front
and none of the $I$ front singletons reaches the charged rows.
The first row harmlessly allows all five. Start with the set-apart
V groups at relative anchor depths 1 through 18. Later anchors
cannot reach the charged window. Depths 4 through 15 are already
full because V groups at depths at most zero do not reach them.

Take the deepest remaining hole, breaking ties by largest tangent.
Every witness anchor is in $[-g-6,6]$, and both bar orientations
and actual singleton footprints are tested, except for the missing
V and copies of the fixed V groups that cannot witness a hole.
Every hit strictly deeper than the current hole within the charged
window is necessarily an overlap. The code precomputes this fee,
orders alternatives by fee, and charges the remaining overlaps
directly in the current and shallower rows. It never uses a search
cache. A real cover provides a branch whose total charge never
exceeds the allocated waste, as in [HTHREE.md, §3](HTHREE.md).

For the phase replacement the code counts bars at $x\ge6-k$,
the largest frequency of a common phase among other qualifying
V groups, and the number of eligible singletons divided by four
and rounded down. If their sum is at least $k+1$, one of the two
forbidden patterns is already present. The test can be applied
on a partial path: it is run at selected row completions and at
the end, with no need for the earliest possible detection.
The [wall log](vfive_wall.log) excludes $d\ge w_*$ in every row.

## 4. Integer terminal and attainment

Thus one standard V at each physical depth from $w_*$ onwards
is guaranteed. Extra groups at greater depth remain allowed.
Set these guaranteed groups apart, leaving at most $w_*+1$ bars,
$I$ front and $5-I$ deeper singletons. Apply the integer
dual-deficit argument of [HTHREE.md, §4](HTHREE.md) with
[these weights](vfive_prices.txt), supported on depths
$0,\ldots,w_*+2$. Each guaranteed footprint has zero weight.
Here $A$ is total weight and $B,C,D$ are the respective caps for
a bar, front singleton and deeper singleton. The budget is
$R=(w_*+1)B+IC+(5-I)D-A$.

|$I$|$A$|$B$|$C$|$D$|$R$|
|---|---:|---:|---:|---:|---:|
|0|34,953,745|1,048,572|411,983|312,654|163,829|
|1|34,955,498|1,048,572|343,965|316,354|208,187|
|2|43,254,751|1,048,572|335,550|320,781|321,572|
|3|50,545,852|1,048,570|330,791|331,885|393,081|
|4|59,915,332|1,048,571|326,054|350,775|459,635|
|5|65,148,798|1,048,574|322,071|594,677|424,571|

For clarity, the running charge is the sum of caps of the chosen
groups minus the weight of their footprint union. Each increment
is nonnegative, and if a completion exists its final charge is at
most $R$. The [integer checker](vfive_fixed.cpp) calculates all
caps and tries to cover just the first nine full rows, taking
holes in tangent-major order and charging all covered weight
through depth $w_*+2$. Guaranteed bars cannot meet the first nine
rows. All cases fail; see the [log](vfive_fixed.log). This excludes
$s<10$, and $s\equiv1\pmod4$ forces $s\ge13$.

For equality add the unused singleton $(0,6)$ to the V four-exception
construction of [VFOUR.md](VFOUR.md). Then $w=3,K=25$. The
[checker](vfive_witness.py) verifies disjoint centers, the true
offsets and the tail; see the [witness log](vfive_witness.log).

## Reproduction

Run the earlier referenced checks and then:

```sh
for x in wall fixed; do
  g++ -O3 -march=native -std=c++17 -Wall -Wextra -pedantic vfive_$x.cpp -o vfive_$x
done
./vfive_wall > wall.replay
cmp wall.replay vfive_wall.log
./vfive_fixed < vfive_prices.txt > fixed.replay
cmp fixed.replay vfive_fixed.log
python -I -S -B vfive_witness.py > witnesses.replay
cmp witnesses.replay vfive_witness.log
```

[Optional price-discovery script](vfive_dual.py) ·
[Numerical log](vfive_discovery.log).

See also the [separate proof audit and exact replay](VFIVE-REVIEW.md).

A [second independent review](../../../../verification/002-exact-distance-domination/REVIEW-VFIVE.md) implements a different local tariff search order, checks all role-conservation sums, and audits the terminal caps and canonical phase-change geometry.
