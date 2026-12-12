# Period 46 at all depths: one arbitrary exceptional center

**Status: AI-REVIEWED, not formally verified.** This is a restricted
computer-assisted result, not a proof for general center sets. It
extends [the mixed four-bar theorem](MIXED.md), whose definitions,
physical-side convention and scan argument we use. All computational
parts have standalone integer checkers and logs.

## Result

Let the tangential period be 46 and the tail be a pure V or H
pattern, after reflecting and translating the tangent if necessary.
Use $s=K-4w$ for the excess in a strip of any finite depth $w$.
Suppose the centers have a periodic **partition into arbitrary mixed
four-bars and exactly one singleton per period**. No ordinary
adjacency condition is imposed on the groups.

* With a V tail, the exact minimum in this class is $s=13$.
* With an H tail, $s\ge11$.

The exception may occur arbitrarily deep. In particular this is a
statement about the full admissible half-plane, not a finite-depth
search reinterpreted as a theorem. Combined with the zero-exception
case, a saving at period 46 cannot admit a partition with at most
one singleton. It does not exclude repairs needing two or more.

## 1. Accounting

Use a bar's set of 46 footprint sites and a singleton's **true**
footprint of 13 sites (the center itself and the 12 Manhattan
distance-three offsets). For the group multiplicity $\mu$, define
$W$ to count every negative-depth incidence and the overcoverage
$\mu-1$ of nonnegative-depth sites, always per period.
Cut at depth $N$ far beyond the singleton and all nonpure groups.
If $N+b$ is the number of bar anchors below $N$, the deep fluxes
from [MIXED.md, §1](MIXED.md) give
$$
\begin{array}{c|cc}
 &s&W\\\hline
 V&4b+1&46b+13\\
 H&4b-5&46b+13-69 .
\end{array}
$$
In particular $2W=23s+3$.

Let $W_{<9}$ be the part of $W$ at $x<9$, **including** negative
depths, and let $I=1$ if the singleton has depth at most 11, and
zero otherwise. The first checker gives
$$
 W_{<9}+23 I\ge83. \tag{1}
$$
Indeed, the checker proves the same inequality with $I$ counting
arbitrarily many such singletons (and 83 replaced by $83m$ at
period $46m$).

**Proof of (1).** Apply the nine-row tangential potential of
[MIXED.md, §2](MIXED.md), now adding at each integer time $y$
a possible singleton at $(d,y)$ for $0\le d\le11$, between the H
and V choices. Its cost is 46 times the number of its true footprint
sites at $x<9$, **plus** $46\cdot23$. For coverage in the scan alone,
enlarge that singleton's footprint to the ordinary filled radius-three
diamond without increasing its cost. This is a relaxation: every
actual selection still meets every tested requirement and pays exactly
the stated true-footprint cost plus the surcharge. No artificial
coverage is used in the waste identity, in the deep search, or in
the final dual.

The enlarged row intervals have midpoint $y$, so the nondecreasing
midpoint argument, the unique urgent V action, and coordinatewise
monotone frontier updates all remain valid. The checker reconstructs
the 13 and 25 sites separately. It closes the potential with 4,567
labels in 54 rounds, checks the 8,388 successors, and again subtracts
$497=46\cdot9+83$ per column. Hence the actual bill over one
period divided by 46 is $9\cdot46+W_{<9}+23I\ge497$, proving (1).

Suppose now that $s<10$. The congruences, (1) and $2W=23s+3$
leave exactly the following cases:
 
|tail|$s$|$b$|$W$|$I$|upper bound on $W-W_{<9}$|
|---|---:|---:|---:|---:|---:|
|V|9|2|105|0|22|
|V|9|2|105|1|45|
|H|7|3|82|1|22|

For H the case $I=0$ is impossible since then $W_{<9}\ge83>82$.

## 2. A canonical decomposition and the deepest missing bar

Fix the actual selected center set, then choose its partition into
four-bars and one singleton to minimize the deepest missing standard
bar depth (take $-1$ if none is missing). This is an integer minimum:
there exists a partition by hypothesis, and every such partition is
pure sufficiently far inside, since the one singleton has finite
depth and deep ordinary components are standard bars. Compute $I$
and all charges **for this chosen partition**.

We claim that the partition necessarily contains every standard
anchor at depths at least $w_*=37$ for V or $w_*=28$ for H. Suppose
otherwise. Take the deepest missing anchor at $d\ge w_*$, and
translate it to $(0,0)$. In the new coordinates the standard anchor
in layer $i$ is at tangent $13i$ for V or $-7i$ for H, modulo 46.
All positive anchor layers contain their standard bar.

For V, the following two pairs of groups at relative depth zero
are impossible:
$$
 \{V\text{ starting at }1,\ S\text{ at }0\},\qquad
 \{V\text{ starting at }-1,\ S\text{ at }3\}.
$$
Their centers could be repartitioned into the missing standard V
and a singleton at 4 or $-1$, respectively, without changing any
other group. Do this periodically. It preserves all selected
centers, the depth of the singleton, and the deeper standard bars,
but strictly decreases the deepest missing standard depth. This
contradicts the choice of partition. No new domination assumption is
being made about the rearranged groups; coverage depends on the
selected set only.

### Finite local check

Let $L=3$ for V and 6 for H, the maximum forward extent of the
missing footprint from its anchor. Restrict to relative rows
$x\ge-g$ and require coverage of **every** site in rows $[-g,L]$.
In the three cases use:

|tail|$I$|$g$|minimum original depth $d-g$|singleton allowed in search|budget|
|---|---:|---:|---:|---|---:|
|V|0|9|28|yes, at most one|22|
|V|1|22|15|no|45|
|H|1|13|15|no|22|

In all cases $d-g\ge9$, so the overlaps charged here are disjoint
from the frontier. If $I=1$, the singleton has depth at most 11 and
its footprint cannot reach beyond depth 14, justifying its exclusion.
For $I=0$ its footprint does not affect the front; the V search
allows either its presence or its absence. In particular the same
singleton is never excluded from both regions if it can help one.

Every substitute hitting this test area has anchor depth between
$-g-6$ and $L+3$, inclusive, and reaches at most $L+9$.
Consequently the already present standard bars in anchor layers
$1,\ldots,L+12$ suffice to initialize the seen set. All of them
are counted just once; exclude them and the missing bar from the
candidate list. Lift the actual 13 offsets, then reduce only the
tangential position. No clamped or filled singleton is used here.

Choose the largest uncovered target, ordered by depth and then
tangential residue. Try all candidate footprints $B$ containing
that target. In addition to respecting the single-use counter and
the two forbidden pairs when relevant, pay
$|B\cap\mathrm{seen}|$ and add $B$ to the seen set, truncating all
footprints to $x\ge-g$. Prune if the budget would be exceeded.
The counting is exact for this subfamily: each incidence after the
first at a site adds one. Ignoring unchosen groups can only decrease
the cost; candidate center collisions are also relaxed. If a legal
completion existed, choosing a witness from it at every step would
produce a branch within budget. The [checker](one_wall.py) finds
none:

|tail|$g$|uncovered targets initially|candidate placements|nodes|branches|
|---|---:|---:|---:|---:|---:|
|V|9|460|2,381|8,180|857,041|
|V|22|1,058|2,841|483,125|44,386,520|
|H|13|713|2,186|640|58,696|

This proves the claim of standard anchor presence beyond $w_*$.
It does **not** preclude additional bars or the singleton there.

## 3. Integer terminal dual

Undo the translation to the deepest gap and normalize the tail phase
to zero again. The standard bars at $w_*,\ldots,N-1$ account for
$N-w_*$ anchors. At most $w_*+b$ other bars and one singleton
remain, regardless of where they lie. Use the nonnegative integer
target weights in [one_dual.json](one_dual.json), indexed by depth
then tangent, zero beyond the supplied rows. The [checker](one_fixed.py)
verifies the following exact facts:

|tail|support depths|sum $A$|bar cap $B$|singleton cap $C$|$A-(w_*+b)B-C$|
|---|---|---:|---:|---:|---:|
|V|0–39|41,317,635|1,048,573|388,686|34,602|
|H|0–33|33,705,825|1,048,573|465,527|734,535|

All guaranteed standard bars at depths at least $w_*$ have weight
zero. For every other bar $B$ caps its union weight, and $C$ caps
the weight of every true singleton footprint. It suffices to check
anchors through three rows beyond the last nonzero depth, 5,934
placements for V and 5,106 for H, including all three group types
in every tangential position. Coverage would imply
$A\le(w_*+b)B+C$, contradicting the strictly positive final column.

Thus $s\ge10$, hence $s\ge13$ for V and $s\ge11$ for H by the
congruences. For V, take the four-bar clamp with $s=12$ and add any
one previously unselected site per period as a singleton in a fixed
layer; the selection remains legal and achieves 13.

## Reproduction

Run in this directory with assertions enabled:

```sh
g++ -std=c++17 -O3 -Wall -Wextra -pedantic one_front.cpp -o one_front
./one_front > front.replay
cmp front.replay one_front.log
python -I -S -B one_wall.py > wall.replay
cmp wall.replay one_wall.log
python -I -S -B one_fixed.py > fixed.replay
cmp fixed.replay one_fixed.log
```

[Front log](one_front.log) · [Local log](one_wall.log) ·
[Dual log](one_fixed.log). The optional [discovery code](one_dual.py)
uses NumPy and SciPy linear programming. It maximizes total weight
minus a singleton penalty with bar cap one, then rounds the target
weights down on a $2^{-20}$ grid. The [numerical discovery log](one_discovery.log)
is not part of the proof and the optimizer may return another dual.
Only the supplied integer table and the integer checks matter.

**Remaining gap.** With $r$ singleton groups instead of one, the
identity is $2W=23s+3r$, and the front bound charges $23$ per front
singleton. The resulting inner budget may exceed the local forbidden
thresholds. A proof for multiple exceptions needs new bounds or a
different reduction; one cannot apply this argument independently to
overlapping local neighborhoods.

See also the [independent mathematical review and replay](ONE-REVIEW.md).
