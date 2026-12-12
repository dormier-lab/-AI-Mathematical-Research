# A one-sided checkerboard potential for mixed four-bars

**Status: AI-REVIEWED, not formally verified.** The coordinator independently reviewed the far-cut normalization and verified the exact tables byte for byte. This is an all-depth result
under a partition hypothesis. It is not a bound of ten for unrestricted
repairs. The computation consists only of small integer footprint tables;
see [checkerboard.py](checkerboard.py) and [checkerboard.log](checkerboard.log).

Use the notation of the residue-flux argument, with normal coordinate
$x\ge0$, tangential coordinate $y$ of period $p=46m$ and
$T=\{(0,0)\}\cup\{(u,v):|u|+|v|=3\}$. A target is covered by a
selected point plus an offset in $T$, with the actual displacement
formed before reducing $y$ modulo $p$. Deep inside, the selected points
coincide with one translate of the lattice pattern of
[Das, Das and Sadhukhan, §4](https://arxiv.org/html/2607.29648v2#S4):
$ax+by-t\bmod46\in\{0,7,14,21\}$, with $(a,b)=(7,1)$ for an H
tail (bars normal to the boundary) or $(1,7)$ for V (bars parallel).
Reflect $y$ if needed. Let $s=K-4mw$ be the excess over the first $w$
layers; it is unchanged if we extend the count by more pure layers.

Suppose the centers have a periodic **partition** into straight runs
of four consecutive points, with either orientation independently
allowed for every run. No disjointness of their footprints is required.
The deep decomposition necessarily agrees with the tail: in the pure
pattern ordinary nearest-neighbor components are precisely these bars.
We prove
$$
 \begin{array}{c|c|c}
 \text{tail}&\text{integer bound on }s&\text{weaker linear form}\\\hline
 H & 4\lceil23m/7\rceil-6m &50m/7\\
 V & 4\lceil9m/7\rceil &36m/7 .
 \end{array}
$$
In particular, at **period 46 with H tail, any depth and arbitrarily
many wrong-orientation bars, $s\ge10$**. With V tail the argument
only yields $s\ge8$ at period 46. No attainability at these lower
bounds is asserted. For a common orientation throughout, the older
residue-flux bounds of $18m$ (H) and $12m$ (V) are stronger.

## Potential

Color a site E if $x+y\equiv t\pmod2$, and O otherwise. This coloring
is well defined on the cylinder and all deep tail anchors are E.
Assign target weights as follows; give exterior targets zero weight.

|depth|E|O|
|---:|---:|---:|
|0|26|1|
|1|0|3|
|2|0|0|
|$\ge3$|7|0|

The weight of a four-bar footprint is **at most 161**, irrespective
of orientation, anchor depth or parity. To check explicitly, let $d$
be the least $x$ coordinate of the centers and take the anchor at the
least $y$ coordinate. For a bar $P$ use the union $P+T$ as a set,
without counting coincidences within the bar. Here are all sums for
$d=0,\ldots,6$, with the anchor's tangential coordinate $y$ of parity
$t$ in the first entry and the other parity in the second:
$$
\begin{array}{c|rrrrrrr}
 V&(161,161)&(158,158)&(156,156)&(161,161)&(132,132)&(147,147)&(161,161)\\
 H&(161,161)&(159,158)&(156,150)&(148,147)&(157,140)&(154,161)&(161,161).
\end{array}
$$
For $d\ge6$ the entire footprint lies at depth at least three, with
23 E sites and 23 O sites. Thus the same bound holds at any depth.
These weights were found by solving a small linear relaxation of
checkerboard waste in the first three rows. Only the displayed exact
inequalities, not any solver conclusion, are used.

## Counting the far cut

Cut just before depth $N$, sufficiently far into the pure tail that
all bars reaching across the cut are pure and the weights there are
$7$ on E, $0$ on O. Let $mN+b_*$ be the number of anchors in
$[0,N)$ per tangential period. Each tail layer has $m$ anchors.
The net center flux from anchors to centers across the far cut
(left to right minus right to left) is $m c$, with $c=6$ for H
(the sum $0+1+2+3$), $c=0$ for V. Hence
$$
 s=4b_*-mc.
$$
For the footprint flux, write $F=P+T$ for the bar anchored at the
origin, and set $u=\sum_{(i,j)\in F,\ i+j\text{ even}}i$.
The table checker gives $u=46$ for H and $u=0$ for V. Indeed
an even offset $(i,j)$ sends $mi$ net E incidences across the
cut, as seen by counting the $|i|$ adjacent anchor layers with
the correct sign. Odd offsets carry zero weight there. The net
weight flux is therefore $7mu$. This is precisely where a
checkerboard potential distinguishes the two tail orientations even
though the near-boundary bars may be mixed.

Every target in the slab must be covered, so its weight counts at
least once. Each layer has $23m$ sites of each color. Counting by
anchors and subtracting the far flux gives
$$
 161mN+207m
 =23m\big(26+1+3+7(N-3)\big)
 \le 161(mN+b_*)-7mu .
$$
No correction for the physical side is needed because negative depths
have zero weight. Therefore $161b_*\ge(207+7u)m$, giving the stated
bounds by integrality. The calculation works for every finite depth.

## Precise extension and limitation

If the periodic partition also uses finite exceptions $P$ (all away
from the far cut), give each exception its actual union weight $f_P$
from this same table of site weights. Count only four-bar anchors in
$mN+b_*$. The same argument gives the necessary conditions
$$
 161b_*+\sum_P f_P\ge(207+7u)m,\qquad
 s=4b_*+\sum_P |P|-mc .
$$
For example a singleton has $f_P\le87$, whereas the per-center
four-bar allowance is $161/4$. Thus the method by itself does not
exclude arbitrary nonbars. For H, $m=1$, and $s\le9$, any partition
with at most two singleton exceptions has $b_*\le3$; if $b_*=3$,
these exceptions must supply **at least 46** weight units altogether.
With no exceptions this is impossible, as proved above.

## Normal-direction graph convention

In the fixed-period side graph one may work in units of centers.
Use an initial six-mask state that covers targets $x=0,1,2$ with
negative rows empty, paying $\sum_{i=0}^5 |R_i|-24m$. Appending row
$R_j$ costs $|R_j|-4m$ and verifies $x=j-3$ with the 13 offsets of
$T$. After $h$ transitions the last six masks are rows $h$ through
$h+5$; if those match a terminal bulk, continue that bulk forever.
All not-yet-tested targets start at $h+3$ and only see rows from
$h$ onward. In particular the effective width is **$h$**, not $h+6$,
and the cost is exactly $K-4mh$. Conversely any width $w$ repair
gives a path with exactly $w$ transitions by retaining six free bulk
rows at the end, even for $w<6$. Since a cycle lifts to a doubly
periodic covering and has nonnegative cost by the known density
lower bound, a simple minimizing path suffices. Thus the standard
graph's width ceiling can be written $2^{6p}-1$. This last elementary
sharpening is not a practical search recommendation.

Run `python -I -S -B checkerboard.py` with assertions enabled to
reproduce all footprint, parity, and flux tables.
