# Exact period-46 prices through nine singleton exceptions

**Status: AI-REVIEWED, not formally verified.** This table combines the
lower-bound certificates and explicit matching constructions. The partition into straight four-point bars and at most nine singleton exceptions is essential to the consolidated result. The opening examples record the historical first two exceptions.

Use the coordinates of [MIXED.md](MIXED.md): $x$ is inward depth,
$y$ is tangent modulo 46, and every site must itself be selected or
have a selected site at actual Manhattan distance three. A V bar
extends from its anchor by $0,1,2,3$ steps in the $y$ direction; an
H bar extends in $x$. A pure V tail has anchors $(d,13d\bmod46)$,
a pure H tail $(d,-7d\bmod46)$, after translation and reflection.
These are the standard patterns of
[Das, Das and Sadhukhan, §4](https://arxiv.org/html/2607.29648v2#S4).

Suppose the centers admit a periodic partition into straight four-bars
of arbitrarily mixed orientations and **exactly $r$ singleton groups**
per period. The groups partition centers, not necessarily ordinary
adjacency components; their coverage footprints may overlap. The
minimum of $s=K-4w$ over **all finite repair depths** is:

|tail|$r=0$|$r=1$|$r=2$|
|---|---:|---:|---:|
|V (parallel)|12|13|10|
|H (normal)|14|11|12|

The lower bounds are proved in [MIXED.md](MIXED.md) for V with
$r=0$, [H14.md](H14.md) for H with $r=0$, [ONE.md](ONE.md) for
$r=1$, and [TWO.md](TWO.md) for $r=2$. This table adds the matching
H examples with $r=1,2$ and identifies the earlier V side repair as a
two-exception example. In particular a period-46 counterexample to
$s\ge10$ would have to require at least three exceptions in every
partition of this kind. Equivalently every periodic packing of
center-disjoint straight four-runs must leave at least three selected
sites per period outside the packing. This conclusion neither proves
nor presupposes that all optimal solutions have a bar partition with
few exceptions.

The historical sections start with the first two exceptions; for the full current scope use the [consolidated table](#consolidated-exact-prices-through-nine-singleton-groups) below. Intermediate gaps are not current status.

## Matching constructions

Notation: retain all standard anchors of the stated tail from
depth $d_0$ onwards and add exactly the listed groups. A token
$S(x,y)$ denotes a single selected site. The first retained anchor
depth $d_0$ and the **center repair width** $w$ need not coincide.

* **V, zero exceptions.** Use the residue-flux clamp, $d_0=0$,
  adding $V(0,7),V(0,20),V(0,33)$. Then $w=1,K=16$.
* **V, one.** Add $S(0,4)$ to the preceding construction:
  $w=1,K=17$.
* **V, two.** The earlier width-three side witness (the $a=1$
  case of the project's original side checker) admits this
  partition: $d_0=3$, add $V(0,0),V(1,13),V(1,19),V(1,33),V(2,26)$
  and $S(2,8),S(2,9)$. Then $w=3,K=22$.
* **H, zero.** As in [H14.md](H14.md), $d_0=1$, add
  $V(0,37),V(1,12),H(0,6),H(0,21),H(0,27),H(1,0)$:
  $w=5,K=34$.
* **H, one.** Take $d_0=0$ and add
  $V(0,21),V(1,30),H(0,7),H(0,14),S(0,39)$:
  $w=4,K=27$.
* **H, two.** Add $S(0,1)$ to the preceding one-exception
  construction: $w=4,K=28$.

The [combined checker](exact_table.py) expands the centers,
verifies disjointness and the singleton count, checks the tail,
and tests every target at depths $0,\ldots,w+2$ by itself or the
twelve **actual** distance-three offsets. Higher targets see only
the pure tail. Run
`python -I -S -B exact_table.py` and compare the [output](exact_table.log).
The optional [search code](exact_search.py) and [log](exact_search.log)
record how the H one-exception construction was found; the width
parameter in that search is $d_0$, not $w$. No numerical result
is needed for the attainment argument.

For a parallel tail with exactly three singleton groups, [the next exact price](THREE.md) is 11. The corresponding [normal-tail exact price](HTHREE.md) is 13.

For a normal tail with four singleton groups, [the sharp price](HFOUR.md) is 10; the [corresponding parallel-tail exact price](VFOUR.md) is 12. Thus any improving period-46 repair must leave at least five singleton groups in every same-period four-bar partition.

For a normal tail with five singleton groups, [the sharp price](HFIVE.md) is 11. The corresponding [parallel-tail exact price](VFIVE.md) is 13. At period 46 a strict improvement would therefore need at least six singleton groups in every same-period four-bar partition.

With six or seven singleton groups and a parallel tail, [the sharp prices](VSEVEN.md) are 10 and 11. At that historical stage the normal-tail classes with six or seven exceptions were still undecided; the consolidated table below records 12 and 13.

[Additional exact prices](EXTRA.md) are 12 for V with eight exceptions, and 12, 10 and 11 for H with respectively six, eight and nine exceptions. The remaining [critical prices](CRITICAL.md) for V with nine and H with seven are each 13.

## Consolidated exact prices through nine singleton groups

| Tail | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| V | 12 | 13 | 10 | 11 | 12 | 13 | 10 | 11 | 12 | 13 |
| H | 14 | 11 | 12 | 13 | 10 | 11 | 12 | 13 | 10 | 11 |

Every minimum holds at all finite repair depths and is attained by a genuine disjoint pattern. Any period-46 improvement needs at least ten singleton groups in every same-period four-bar partition.
