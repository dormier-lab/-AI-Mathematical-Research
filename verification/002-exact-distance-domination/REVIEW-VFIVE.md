# Independent audit of VFIVE and TARIFF14

**Verdict: AI-REVIEWED, no substantive objection.** This is an
independent mathematical and computational AI check, not human or
formal verification. The tariff proves a front **group waste** bound
without a singleton limit. The exact value $K-4w=13$ for the minimum
requires period 46, an eventual pure V tail and a periodic partition
with **exactly five** singleton groups.

## Conserved window tariff

The full tangential offsets of a group are within $[-3,6]$ for V
and $[-3,3]$ for H or a singleton. Thus the relevant anchor ranges
for a 14-column window are $[-6,16]$ and $[-3,16]$ respectively.
In the periodic lift of period $p=46m$ no two roles in a range are
congruent. For every role an occurrence participates at exactly one
start, even if its own center is outside the window. All roles count
towards the exterior-price total, including any with no physical hit.
They sum to $98e$ per occurrence, with $e$ the full exterior
footprint size. Each physical target is charged in 14 windows at seven
units per excess incidence. The total is exactly $98W_{<9}$, with
no additional exterior debit.

A real cover can successively provide a witness for each chosen hole.
The incremental cost counts a role once and seven per footprint site
already hit. Omitting redundant or empty placements can only decrease
the cost. The independent checker reconstructs 720 active placements,
reverses the within-pair target tie-break, excludes 131 in 207,532
calls and verifies a local cover of cost 132. This proves
$W_{<9}\ge\lceil66p/49\rceil$, giving 62 for period 46.
A finite optimal window need not extend to an optimal periodic cover.

## Canonical exchanges and wall accounting

The zero-flux V identities give $s=4b+5,\ W=46b+65$. A cheaper
multiset has $b\le1,\ W\le111$. Choose the canonical multiset before
classifying its singleton locations. The $I=2$ surcharge of at most
20 follows from the earlier marked-block checks: one arbitrary mark
and an ordinary nonspecial occurrence cost at most $6+14$; well
separated specials cost at most $6+6$; close specials have the joint
block or the same-depth V replacement at cost 20. Coinciding copies
are allowed in that last comparison.

In every guard row $w_*-g=15$. Thus no front singleton reaches
the charged interval, and for $5\le k\le g+6$ the earliest new
anchor has physical depth at least 9. Deleted eligible singletons
have depth at least 15. The other free deletions likewise cannot
affect a target shallower than relative depth $3-k$; the old
designated tail starts hitting at $-2\ge3-k$. The new V tail covers
everything from $3-k$ on and restores each shallower matching bar
at its own position. Multiple deleted copies need only one restored
position for coverage.

With four singleton deletions, the fifth singleton hits at most
three edge sites. Hence some untouched edge-reaching bar at physical
anchor depth at most three exists. Its split restores the four
singleton occurrences and accounts for the one additional bar removed.
It cannot destroy the newly guaranteed anchors. This also justifies
regrouping four singletons forming the missing V. The two shifted-bar
exclusions preserve the five center occurrences by changing their
grouping. None of the exchanges requires the front class to remain
fixed. Tangential normalization after the phase change preserves
the cost and strictly reduces the deepest missing depth.

The code's free-bar and common-phase counts are disjoint by construction.
At most five singletons occur, so the floor of the eligible singleton
count divided by four contributes only zero or one. A positive
replacement test therefore certifies one of the two legal surgeries,
even on a partial path. The row-completion and terminal calls test
only admissible $k$ whenever the guard succeeds. Skipped opportunities
could reduce pruning but would not invalidate an exclusion.

The initial designated V anchors 1 through 18 fill depths 4 through
15. Every candidate for a required target has anchor in $[-g-6,6]$.
Whenever the deepest hole is in row $i$, all deeper charged rows
are full. The presorted fee counts their **entire** intersection
with the added footprint; the remaining loop counts overlaps only
through row $i$. There is no overlap or gap between these two bills.
Pruning by the presorted fee alone uses its nonnegativity and
monotone ordering. All these debits lie beyond the separately
paid physical front.

## Terminal and reproduction

Reserving one standard V per depth from $w_*$ leaves at most
$w_*+1$ additional bars, and $I$ front and $5-I$ deeper singletons.
The reserved groups have zero bill and cannot reach any of the nine
tested rows. The independent check reconstructs all caps, full
target totals and six deficit budgets from the integer tables.
The DFS increment is the standalone cap loss plus the weight of the
already-hit portion of the footprint on the **whole table**, counted
once per site regardless of prior multiplicity. A partial charge
cannot decrease and a complete list costs at most the stock caps
minus total target weight. The first-hole choices and stocks thus
impose necessary conditions even if extra groups have zero useful
hits. The failure of all six branches excludes $s<10$, hence
$s\ge13$ by the residue class. The witness replay verifies $K=25$
at width three.

The coordinator's wall, terminal and tariff replays matched the
original logs byte for byte. I audited both C++ codes, replayed the
attainment script, and separately checked the tariff, geometry
(including 7,636 guard/phase triples) and prices. The independent
program does not repeat either full C++ DFS. It reads only the literal
tariffs and terminal prices; supply the directory containing
tariff14.py and vfive_prices.txt:

~~~sh
python3 -I -S -B check-vfive.py /path/to/strip-potential | cmp - check-vfive.log
~~~

