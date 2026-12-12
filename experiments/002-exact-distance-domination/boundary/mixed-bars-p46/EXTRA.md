# Additional exact prices: V8, H6, H8 and H9

**Status: AI-REVIEWED, not formally verified.** This is a set of
restricted computer-assisted results. **H7 and V9 are not included among the exact minima.**

At tangent period 46 and arbitrary finite repair depth, let $r$ be
the exact number of singleton occurrences in a periodic partition
of the selected centers into these singletons and center-disjoint
straight four-bars, with either bar orientation allowed. The exact
minima of $s=K-4w$ in the following classes are:

|tail|$r$|minimum|matching width $w$|$K$|
|---|---:|---:|---:|---:|
|V (parallel)|8|12|1|16|
|H (normal)|6|12|4|28|
|H (normal)|8|10|6|34|
|H (normal)|9|11|6|35|

We prove the lower bounds for V8, H6 and H9 in the larger multiset
relaxation of [HTHREE.md, §1](HTHREE.md) and [VFIVE.md](VFIVE.md).
For H8 add one singleton occurrence at depth zero; the H9 result
then gives $s+1\ge11$. This uses the same tail and does not settle H7.

## 1. Budgets

Suppose $s<10$. As before, choose a multiset minimizing the deepest
missing normalized standard anchor depth $d$ (take $-1$ for none),
then let $I$ count singleton occurrences of depths 0 through 11.
For $N+b$ bars anchored before a sufficiently far cut $N$ we have
$s=4b+r$ in V and $s=4b+r-6$ in H. In both cases $2W=23s+3r$.
This gives:

|class|max $b$|max $s$|max $W$|cutoff $w_*$|$g$|
|---|---:|---:|---:|---:|---:|
|V8|0|8|104|39|24|
|H6|2|8|101|53|38|
|H9|1|9|94|53|38|

Assume $d\ge w_*$. Charge overlaps on relative depths $[-g,15]$.
Their physical depths start at $d-g\ge15$. Hence there is no overlap
with the first-nine-row waste and no front singleton can reach
these rows. The front bounds are 82 for $I\le1$ by
[TWO.md, (1)](TWO.md), 63 for $I=2$ by [VFIVE.md, §1](VFIVE.md)
and 62 for arbitrary $I$ by [TARIFF14.md](TARIFF14.md). Thus the
following tests suffice, sometimes with deliberate slack:

|class|$I$|wall budget|max local singletons|
|---|---|---:|---:|
|V8|0 or 1|22|8|
|V8|2|41|6|
|V8|at least 3|42|5|
|H6 or H9|0 or 1|19|9|
|H6|at least 2|39|4|
|H9|at least 2|32|7|

## 2. Last-missing-anchor check

Use [VFIVE.md, §§2–3](VFIVE.md) in V and
[HTHREE.md, §§2–3](HTHREE.md) in H, with the following explicit
common rules. Write $L=3$ in V and $L=6$ in H, the deepest hit
of a standard bar at relative depth zero. Call the slope $a=13$
in V and $a=-7$ in H. Set apart exactly one standard group
at each relative depth $x\ge1$; additional copies remain available.

For $L+2\le k\le g+6$, eligible bars outside the set-apart groups
are those at depth $x\ge L+3-k$ and standard-orientation bars
at $-k\le x<0$ with tangent $ax+h$ modulo 46, with one common
phase $h$. A singleton is eligible if $x\ge L+3-k$. Exclude
$k+1$ eligible bars, or $k$ eligible bars with four eligible
singletons. Even if eight or nine singletons are available the
code counts **at most one** quartet, not two.

Indeed, remove just these occurrences and one set-apart copy per
relative depth $x\ge1$. Install the shifted tail in phase $h$
from depth $-k$ onwards. Its physical anchors start at
$d-k\ge w_*-g-6=9$, and it covers everything at relative depth
at least $L-k$. Omitted shifted anchors can reach only $L-k-1$.
This protects all hits of the depth-eligible groups and of the old
tail (which reaches no shallower than $-2\ge L-k$). Any other
deleted bar is restored at its position, so coverage is global.
When four singletons are removed, split one untouched bar reaching
the physical edge into its centers. Of the original singleton
occurrences, at most five can still hit that edge, covering at
most 15 of its 46 sites. Thus such an old bar exists, at anchor
depth at most three. It is not affected by the replacement.
The number of bar occurrences removed before a far cut, including
the split if needed, is $k+1+(N-d-1)=N-d+k$, equal to the number
installed. Singleton count and both cut fluxes are preserved.
Translating the whole configuration by $-h$ restores normalization
and strictly decreases the deepest missing depth.

The shifted-bar plus singleton regroupings and the four-singleton
regrouping of VFIVE and [HFIVE.md](HFIVE.md) likewise remain valid
by the same edge argument. None changes a required deeper copy.
The [V checker](veight_wall.cpp) and [H checker](hnine_wall.cpp)
take the deepest uncovered target of $[-g,L]$, breaking ties by
largest tangent. They include all possible witnesses at depths
$[-g-6,L+3]$ using the actual footprints, apart from the missing
bar and fixed duplicates. Set-apart anchors 1 through 18 suffice
for the charged rows, and rows $L+1,\ldots,15$ are already full.
Hits below the current row in the direction of increasing depth
are precharged as overlaps because those rows are complete; other
overlaps are charged exactly against the current union. These are
the same uncached integer searches as in VFIVE and its proof of
exhaustiveness applies. All six tests fail to find a canonical
cover: [V output](veight_wall.log), [H output](hnine_wall.log).
Thus $d<w_*$.

## 3. Integer terminal and attainment

Use the width-39 array from [vfive_prices.txt](vfive_prices.txt)
or the width-53 array from [hthree_prices.txt](hthree_prices.txt).
The guaranteed anchor at every physical depth at least $w_*$
has zero weight. Set one such copy apart at each depth, leaving
at most $M=w_*+\max b$ bars and $r$ singletons. Use a single
cap $C$ for all singleton depths. With $A$ the total weight
and $B$ the bar cap, the budgets are:

|class|$M$|$A$|$B$|$C$|$R=MB+rC-A$|
|---|---:|---:|---:|---:|---:|
|V8|39|43,254,751|1,048,572|335,550|323,957|
|H6|55|59,479,421|1,048,570|371,735|422,339|
|H9|54|59,479,421|1,048,570|371,735|488,974|

Apply [VFIVE.md, §4](VFIVE.md): try to cover only the first
nine physical rows, charging each group's cap minus its newly
covered weight across the entire support of the price array.
Increments are nonnegative and total at most $R$ in any completable
branch. The [V checker](veight_fixed.cpp) and
[H checker](hnine_fixed.cpp) recalculate caps and exclude coverage;
see the [V output](veight_fixed.log) and [H output](hnine_fixed.log).
Thus $s\ge10$ and the congruence in each class gives the listed
lower bounds.

For V8 split the two V bars at $(0,7)$ and $(0,20)$ of the V0
example of [TABLE.md](TABLE.md). For H6 split the V bar at
$(0,21)$ of the H2 example there. For H8 and H9 split that same
V bar in the H4 and H5 examples of [HFOUR.md](HFOUR.md)
and [HFIVE.md](HFIVE.md). Each split preserves all selected
centers, treating the four centers as four exceptions. The
[V checker](veight_witness.py) and [H checker](hnine_witness.py)
verify center disjointness, true offsets and tail agreement;
see the [V output](veight_witness.log) and [H output](hnine_witness.log).

## 4. The next price gap is exactly one question per tail

Within the classes H7 and V9, the only possible sub-ten price is
**9**. This does not establish whether either class admits that price.

* In H7 add two singleton occurrences at depth zero. The result is a
  valid H9 multiset, so $s+2\ge11$.
* In V9, $s=4b+9\equiv1\pmod4$. If $s<9$ then $s\le5$,
  $b\le-1$ and $2W=23s+27\le142$. Again choose a multiset
  minimizing the deepest missing V anchor depth $d$. It must have
  $I\ge2$ by the 82 front bound. The 62 front bound leaves at most
  9. If $d\ge31$, at most seven singletons enter the wall $g=16$.
  The corresponding test $(16,9,7)$ of [VSEVEN.md](VSEVEN.md)
  excludes it: the four-singleton regrouping can still split an
  old edge-reaching bar since at most five old singletons could
  reach the 46 edge sites. For $d<31$ the width-31 weights there
  give $30(1{,}048{,}572)+9(343{,}965)-34{,}955{,}498=-402{,}653$,
  ruling out coverage.

Both classes attain 13, by splitting one bar in the respective H3
and V5 examples. Hence each minimum is either 9 or 13.

## Reproduction

Run the earlier referenced checks and then:

```sh
for x in veight hnine; do
  for y in wall fixed; do
    g++ -O3 -march=native -std=c++17 -Wall -Wextra -pedantic ${x}_$y.cpp -o ${x}_$y
  done
  ./${x}_wall > wall.replay
  cmp wall.replay ${x}_wall.log
  python -I -S -B ${x}_witness.py > witnesses.replay
  cmp witnesses.replay ${x}_witness.log
done
./veight_fixed < vfive_prices.txt > v.replay
cmp v.replay veight_fixed.log
./hnine_fixed < hthree_prices.txt > h.replay
cmp h.replay hnine_fixed.log
```

See also the [separate proof audit and exact replay](EXTRA-REVIEW.md).

**Subsequent result:** [CRITICAL.md](CRITICAL.md) excludes price 9 in both H7 and V9, so 13 is sharp in both classes.
