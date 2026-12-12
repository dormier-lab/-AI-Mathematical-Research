# Period 46 at all depths: two arbitrary exceptional centers

**Status: AI-REVIEWED, not formally verified.** This restricted
computer-assisted result extends [MIXED.md](MIXED.md) and
[ONE.md](ONE.md), using their definitions, center-disjoint
partition convention and integer checkers. It is not a result for
all possible repairs.

## Statement and new idea

Let the tangential period be 46. Suppose the selected centers have a
periodic partition into straight four-bars of either orientation and
**exactly two** singleton groups per period. At any finite repair depth,
the excess $s=K-4w$ is exactly **10 for V**, and at least **12 for H**.
No assertion of attainment is made for H. Combined with the preceding two
notes, a saving at period 46 would require at least three singleton
groups in every such four-bar partition.

The new step is to treat one singleton as a **known set of up to
13 paid hits** in a 16-column interval of the original frontier
potential. It costs only one extra unit of the waste estimate instead
of the previous 23. The two charges are not both applied to that
singleton.

## 1. One marked singleton in the tangential scan

Let $I$ be the number of singleton groups with depth between 0 and
11, and $W_{<9}$ the outside waste plus overcoverage at depths
0 through 8. We claim, for period 46,
$$
  W_{<9}\ge
  \begin{cases}
  83&I=0,\\
  82&I=1,\\
  59&I=2 .
  \end{cases} \tag{1}
$$
In fact the following holds for any bar-and-singleton partition
at period $46m$. Choose $q$ of the $I$ near-side singleton groups
whose tangential positions on the periodic lift are pairwise at
least 16 apart (including across periods). Then
$$
 W_{<9}+23(I-q)+q\ge83m. \tag{2}
$$
For (1) take $q=1$ whenever $I>0$, without any separation
condition on the second singleton.

Use the 4,567-label potential $P$ of [ONE.md, §1](ONE.md). Its
ordinary column charges scale all footprint counts by 46, add
$46\cdot23$ per ordinary front singleton, and subtract 497 per
tangential column. An ordinary front singleton uses the enlarged
diamond for testing only; its bill uses the actual offset set
$T=\{(0,0)\}\cup\{(u,v):|u|+|v|=3\}$. A **marked** singleton
is removed from the ordinary action sequence. We pay for it once,
as specified below, without the ordinary surcharge.

### Entering and leaving a block

Translate the marked singleton to $(d,0)$ and handle the 16
columns $y=-8,\ldots,7$ together. Pre-register precisely those of
$(d,0)+T$ in rows $0\le x<9$ as already covered. The separate
true bill is
$$
 B_d=46\,|\{(i,j)\in T:d+i<9\}|,
$$
including negative depths. Its 13-offset support is tangentially
contained in $[-3,3]$. There is no need to change earlier scan
decisions: through column $-9$ every processed interval ends by
$-9+5=-4$. Thus the incoming first-hole profile supplied by $P$
has exactly the ordinary convention. At column $-8$ its largest
possible first hole is $-8+9-4=-3$. The advance over pre-registered
hits starts here, before any choice in the block.

At every step, if the first hole $y+g_x-4$ is among the registered
hits, move it one place forward, repeating as necessary. This
operation is nondecreasing in the first-hole coordinate: it takes
a coordinate to the least unmarked one at least as large. Thus
if the incoming potential profile is componentwise larger than
the actual profile, it still dominates after each such advance. It is
applied before the first choice and after every action; looking up
the same hit more than once cannot charge it again or move an
already advanced hole backwards. The earlier argument for ignoring
disconnected bar intervals still works: after pre-registration
there is no pending singleton event needing a disconnected update.
An ignored interval starts strictly past the current hole in its
row. That hole is not pre-registered. A later ordinary interval
covering it has left endpoint strictly earlier and midpoint no
smaller, so it includes the entire ignored interval. Triggering a
chain of registered hits cannot invalidate this argument.

In each row, registered sites are never consecutive, and the
largest right endpoint of an ordinary action is $y+5$. Thus the
encoded first hole during the block is at most 11 (at most $y+7$
in actual coordinates); the checker uses a 12-symbol trie. The
ordinary forced V rule is applied only after advancing over
registered hits. By the end of column 7 every first hole is at
least $7-4+1=4$. No registered site remains ahead, and every
profile after the column shift is back in $[0,9]^9$. Thus the
block can be compared to $P$ without any residual debt or extra
state. Blocks of marked singletons are disjoint by construction.
One may start the scan at a block boundary, granting the ordinary
initial free prefix through position four relative to that start.
An earlier marked block cannot have hits beyond that prefix.

### Integer transition bound

For each $d$, start the block from all labels in $P$. During the
block charge only the ordinary actions and subtract 497 per column,
as before; use the pre-registered hits without a separate action.
Call the resulting nondominated list $Q_d$. The checker computes
$$
 \Delta_d=
 \max_{(c,g)\in Q_d}\;
 \min_{(c_0,h)\in P,\ h\ge g}(c_0-c).
$$
All minima are over nonempty sets. The scaled values are:

|$d$|0|1|2|3|4|5|6|7|8|9|10|11|
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|$\Delta_d$|627|452|497|497|627|497|497|497|393|276|184|46|
|$B_d$|598|598|598|598|598|598|552|460|368|230|138|46|
|difference|29|−146|−101|−101|29|−101|−55|37|25|46|46|0|

Therefore $\Delta_d\le B_d+46$ in every case. Adding exactly
$B_d+46$ to the block bill makes every output dominated by a label
in $P$. The checker permits all ordinary actions even at the
marked position, which is a relaxation; the actual scan takes no
ordinary action for that marked singleton. Every other singleton stays an ordinary action at its own midpoint,
including one in the same tangential column at another depth.
There is one such option at each depth, and no restriction couples
it to the marked action. On the periodic lift, a singleton near
a cut may reach across the cut, but its enlarged row intervals
are processed once at their midpoint, just like ordinary bars.
The profile records all earlier intervals that can matter to the
continuation, regardless of which block contains their midpoint.
The actual second singleton is therefore never omitted or billed
twice. The ordinary-column and block inequalities telescope as in [MIXED.md, §2](MIXED.md)
over arbitrarily many periods, proving (2). All numbers are checked
by [two_front.cpp](two_front.cpp) using integer arithmetic.

## 2. Restricting the deepest missing standard bar

Measure $W$ with the true group footprints, without an enlarged
diamond or a repeated charge. If the bar count before a far cut
$N$ is $N+b$, then
$$
 2W=23s+6,\qquad s=4b+2\; (V),\qquad s=4b-4\;(H).
$$
As in [ONE.md, §2](ONE.md), fix a partition minimizing the deepest
missing standard anchor depth before classifying its singletons.
If $s<10$, (1), integrality and the displayed identities leave
only the following cases. The last column is an upper bound.

|tail|$s$|$b$|$W$|$I$|$W-W_{<9}$|
|---|---:|---:|---:|---:|---:|
|V|6|1|72|2|13|
|H|8|3|95|0|12|
|H|8|3|95|1|13|
|H|8|3|95|2|36|

For V, a deepest missing depth $d\ge37$ is impossible by the
existing [V local test](one_wall.py) with $g=22$. Depths
$x\ge d-22\ge15$ see no singleton, and the test excluded even
budget 45, larger than 13.

For H suppose the deepest missing depth is $d\ge41$. Recenter
the missing anchor at $(0,0)$ in the original normalized H pattern.
The deeper standard bars have anchors $(i,-7i\bmod46)$ for $i>0$.
There are two cases:

* If $I\le1$, test rows from relative depth $-15$, relaxing to
  budget 13 and at most two singletons. A canonical partition
  cannot use an H anchored at $(1,0)$ together with a singleton
  at $(0,0)$, or an H anchored at $(-1,0)$ together with a singleton
  at $(3,0)$. These pairs could be replaced on exactly the same
  centers by the missing H bar and a singleton at $(4,0)$ or
  $(-1,0)$, respectively. Neither displaced bar is a deeper standard
  one. All other groups, including the other singleton, are unchanged.
  This would contradict minimality of the deepest missing depth.
  The classification by $I$ is taken after minimizing, so it need
  not be preserved by this hypothetical regrouping.
* If $I=2$, test rows from relative depth $-26$, budget 36 and no
  singleton: $d-26\ge15$, while both singleton footprints end at
  depth at most 14.

Both tests start strictly beyond the outer nine rows. Use the same
exhaustive rule as [ONE.md, §2](ONE.md), with forward extent $L=6$.
No allowable cover exists. The [checker](two_wall.py) records:

|$g$|budget|allowed singletons|initial targets|placements|nodes|branches|
|---|---:|---:|---:|---:|---:|---:|
|15|13|2|805|3,457|459|48,004|
|26|36|0|1,311|3,382|28,466|2,611,228|

In particular every standard anchor from $w_*=37$ (V) or 41 (H)
is present; extra groups there are not excluded.

## 3. Integer terminal dual

Use the V prices in [one_dual.json](one_dual.json) and the H
prices in [two_dual.json](two_dual.json). As before, every guaranteed
standard bar at depth at least $w_*$ has zero weight. The remaining
$w_*+b$ bars each cost at most $B$, and the two true singleton
footprints each cost at most $C$. The [checker](two_fixed.py)
verifies all placements against the target weight $A$:

|tail|$w_*$|$A$|$B$|$C$|$A-(w_*+b)B-2C$|
|---|---:|---:|---:|---:|---:|
|V|37|41,317,635|1,048,573|388,686|694,489|
|H|41|47,043,310|1,048,571|364,000|178,186|

The final column contradicts coverage in both cases. This rules
out $s<10$. The congruence for H sharpens its conclusion to
$s\ge12$.

## Attainment for a parallel tail

Use the five parallel bars starting at $(0,0),(1,13),(1,19),(1,33),(2,26)$ and two singleton centers $(2,8),(2,9)$. From depth three onward keep all standard parallel bars. The [witness checker](v10_witness.py) verifies disjointness and exact-offset coverage through depth five; every higher target has its whole witness window in the unchanged rows. Thus $w=3$, $K=22$ and $s=10$. This is a sharp example only in the two-singleton V class. See the [run log](v10_witness.log).

## Reproduction and limitation

Run the earlier [one_wall.py](one_wall.py) for the V case, then:

```sh
g++ -std=c++17 -O3 -Wall -Wextra -pedantic two_front.cpp -o two_front
./two_front > front.replay
cmp front.replay two_front.log
python -I -S -B two_wall.py > wall.replay
cmp wall.replay two_wall.log
python -I -S -B two_fixed.py > fixed.replay
cmp fixed.replay two_fixed.log
```

[Front log](two_front.log) · [Local log](two_wall.log) ·
[Dual log](two_fixed.log). The optional [LP discovery code](two_dual.py)
and [numerical log](two_discovery.log) are not used in verification.

For more exceptions (2) only discounts mutually separated marked
singletons. One cannot independently pre-register overlapping blocks
using the single-block certificate. Moreover high inner budgets can
accommodate a redundant bar of waste 46; an argument directly
extending the last-missing-bar test would need to account for such
redundancy. The general all-depth bound is still open.

See also the [separate proof audit and exact replay](TWO-REVIEW.md).
