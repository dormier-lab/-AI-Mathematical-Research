# The sharp V price with three exceptional centers

**Status: AI-REVIEWED, not formally verified.** This is a restricted
computer-assisted result, not a proof of the unrestricted side inequality.

Continue the notation of [MIXED.md](MIXED.md), [ONE.md](ONE.md)
and [TWO.md](TWO.md). At period 46 and **arbitrary finite depth**,
suppose the tail is V (bars parallel to the side) and the centers
admit a periodic partition into straight four-bars of either orientation
and **exactly three** singleton groups. Then
$$
                     \min(K-4w)=11 .
$$

## 1. Keeping the front loss below 46

Let $I$ count singleton groups at depths $0,\ldots,11$.
By [TWO.md, (1)](TWO.md) the first three bounds below are already
available; we add the fourth:
$$
\begin{array}{c|rrrr}
 I&0&1&2&3\\ \hline
 W_{<9}\ \text{at least}&83&82&59&40.
\end{array}
$$
In $W_{<9}$, count overcoverage at depths 0 through 8 and all
incidences outside the half-plane, using the **actual** group
footprints throughout. In particular a singleton hits only itself
and the twelve sites at distance three.

Here is the new frontier estimate. Use the same labels, nine rows,
column charge 497, and scale 46 as in [ONE.md](ONE.md).
An ordinary singleton is still enlarged to a filled diamond for
testing coverage, but its bill is the true number of footprint sites
at depths less than nine (including negative depths), plus a surcharge
$$
  \tau_d=\begin{cases}
  23&d=0\text{ or }4,\\
  14&\text{otherwise}.
  \end{cases}
$$
The new closed potential $P$ has 7,012 integer labels. At either
special depth 0 or 4 we can instead mark one singleton and pay a
surcharge of only 6. At either of these depths we may also mark two
singletons at **the same depth** and tangential gap 4, 5 or 6 and
pay a total surcharge of 20 for the pair. Each such operation uses
a block as described below, and the blocks must be disjoint.
Singleton groups not marked remain ordinary, including in these blocks.

For $I=3$ we need only show that the total surcharge can be kept
at most 43. If none are at a special depth, pay $3\cdot14=42$.
If there is both a special and an ordinary depth, mark one special
position and pay at most $6+23+14=43$. Otherwise all three are at
special depths, so some two are at the same depth. Take their smaller
cyclic gap $j$, with $1\le j\le23$.

* For $j\ge7$ use two disjoint seven-column blocks for the pair and
  pay at most $6+6+23=35$.
* For $4\le j\le6$ use the joint block and pay $20+23=43$.
* For $1\le j\le3$ both singleton centers lie on one V bar.
  Use the V action instead of the two singleton actions. This can only
  enlarge the tested coverage. Its bill is 46, versus $2\cdot13=26$
  actual incidences at depths below nine, so the pair costs an extra
  20 and the total surcharge is again 43. There is no disjointness
  requirement on the relaxed actions. If the bar already occurs,
  the repeated action is unnecessary and can be dropped.

Telescoping the potential gives $W_{<9}+43\ge83$, as needed.

### Midpoint blocks and the exact check

Unlike the pre-registration method of [TWO.md](TWO.md), process
**each hit as an interval of length one at its own midpoint**.
For one mark $(d,0)$ use columns $-3,\ldots,3$. For two marks
$(d,0),(d,j)$ use $-3,\ldots,3+j$. In column $y$ before ordinary
actions, for every row $x$ hit at this column, add the interval
$[y,y]$. Use the actual union of the marked hits; if a site is hit
twice there is just one such interval but both groups pay their
actual bills. Remove the marked groups from the ordinary actions
of the witness sequence. The checker allows the ordinary options
independently, as a relaxation.

This midpoint rule maintains the nondecreasing order used in
[MIXED.md, §2](MIXED.md): unit intervals at $y$, then the H and
ordinary singleton intervals centered at $y$, then the V intervals
centered at $y+1/2$. Consequently an interval to the right of an
unresolved hole can still be discarded, because a later interval
covering the hole has no smaller midpoint and starts earlier, and
so contains the discarded interval. For the unit interval the update
is simply $g_x=4\mapsto5$, leaving every other value unchanged.
It is nondecreasing, hence preserves Pareto domination. The rule
forcing a V action at $g_x=0$ is unchanged. The block starts and
ends with the ordinary profile convention: no future mark hit is
pre-registered, and no marked hit is processed outside its block.
Periodic cuts can be made between blocks, including when two blocks
are adjacent. For a chosen pair use the shorter oriented arc, so
the joint block and all its periodic copies are disjoint.

The integer checker [three_front.cpp](three_front.cpp) repeats the
ordinary closure and then computes $\Delta$ as in
[TWO.md, §1](TWO.md) for each block, counting only ordinary actions
and column charges before the comparison back to $P$. The difference
$\Delta-B$ with $B=46\cdot13$ for one or $46\cdot26$ for a pair is:

|depth|one|gap 4|gap 5|gap 6|
|---|---:|---:|---:|---:|
|0|204|−294|−209|−264|
|4|204|−356|−394|−189|

In particular these differences are at most $46\cdot6$ for one
or $46\cdot20$ for the pair. These intentionally loose bounds
suffice for the argument.

## 2. Deepest missing anchor and the remaining finite test

As in [ONE.md](ONE.md), minimize the deepest missing pure anchor
depth over partitions of the given centers before classifying $I$.
If $N+b$ bars start before a far cut $N$, we have
$s=K-4w=4b+3$ and $2W=23s+9$. For $s<10$ we must have $s\le7$,
so $W\le85$; $s\le3$ gives $W\le39$, now impossible. Thus
$s=7,b=1,W=85$.

If the deepest missing anchor had depth $d\ge37$, test the rows
from $d-22\ge15$ inward. No front singleton can reach them, so
no front charge is counted twice. The cases are:

|$I$|budget $W-W_{<9}$ at most|allowed singletons|
|---|---:|---:|
|0 or 1|3|3|
|2|26|1|
|3|45|0|

For the first two use [three_wall.py](three_wall.py); for the third
the no-singleton test in [one_wall.py](one_wall.py). The same
canonical exclusion as for V in [ONE.md](ONE.md) is valid with
multiple singletons: if a V at relative $(0,1)$ is present with a
singleton at $(0,0)$, regroup just these two into the missing V
and a singleton at $(0,4)$; similarly for the V at $(0,-1)$
with singleton $(0,3)$. Other groups and all deeper pure anchors
are unchanged. This contradicts the choice of partition. The tests
exclude all three cases, so all pure anchors from 37 on are present.

Finally the V weights of [one_dual.json](one_dual.json), checked
in [three_fixed.py](three_fixed.py), give zero to the guaranteed
bars but satisfy
$$
 41{,}317{,}635 - 38\cdot1{,}048{,}573 - 3\cdot388{,}686
 =305{,}803>0.
$$
Only $37+b=38$ further bars and three singletons are available.
This contradicts coverage. The next price congruent to 3 modulo
4 is 11, and it is attained: add the unused singleton $(0,4)$
to the width-three V two-exception witness of [TABLE.md](TABLE.md).
This increases $K$ from 22 to 23, without losing any coverage or
altering the tail.

## Reproduction

In addition to the earlier files linked above, run:

```sh
g++ -std=c++17 -O3 -Wall -Wextra -pedantic three_front.cpp -o three_front
./three_front > front.replay
cmp front.replay three_front.log
python -I -S -B three_wall.py > wall.replay
cmp wall.replay three_wall.log
python -I -S -B three_fixed.py > fixed.replay
cmp fixed.replay three_fixed.log
```

[Front log](three_front.log) · [Local log](three_wall.log) ·
[Dual log](three_fixed.log).

See also the [separate proof audit and replay](THREE-REVIEW.md).
