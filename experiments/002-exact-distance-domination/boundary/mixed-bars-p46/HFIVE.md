# The sharp H price with five exceptional centers

**Status: AI-REVIEWED, not formally verified.** This restricted result
does not determine the unrestricted side inequality.

At period 46 and arbitrary finite depth, suppose the selected centers
admit a periodic partition into straight four-bars of either orientation
and **exactly five** singleton groups, and the tail is H (normal to
the side). The exact minimum of $s=K-4w$ is **11**.

Use the multiset relaxation and canonical minimization of
[HTHREE.md, §§1–3](HTHREE.md). With $N+b$ bar anchors before a
far cut we now have
$$
             s=4b+5-6=4b-1,\qquad W=46b+65-69=46b-4.
$$
Hence $s<10$ implies $s\le7,b\le2,W\le88$. As before, let $I$
count the singleton occurrences at depths 0 through 11 in the
chosen canonical witness.

## Five front occurrences

When $I=5$ a total front surcharge of at most **63** suffices.
Use the potential and disjoint marked-block rules of
[VFOUR.md, §1](VFOUR.md) and their integer comparisons.
Call an occurrence special if its depth is 0 or 4.
A single marked occurrence actually costs at most **5**, not
just 6: the largest scaled difference is $204\le230=5\cdot46$.
An ordinary special costs 23, any ordinary nonspecial 14.

* If the special occurrences are pairwise at cyclic distance at
  least seven, mark all of them (or one arbitrary occurrence if
  none are special). The cost is at most $5+4\cdot14=61$.
* If some pair of special occurrences at the same depth has cyclic
  gap 0 through 3, merge that pair into the relaxed V action of
  surcharge 20 and use the three-occurrence estimate of VFOUR
  on the others, for a total of at most $20+34=54$. The V action
  is ordinary and does not interfere with marked blocks.
* Suppose these two cases do not apply and not all five occurrences
  are special. A close special pair can use a joint block at surcharge
  zero, leaving at least one nonspecial among the other three. Treat
  those three as ordinary for a total of at most $23+23+14=60$.
* Now all five are special. If some pair has cyclic gap 0 through 3
  it must be a cross-depth pair. The scaled difference $\Delta-B$
  for gaps 0 through 3 is at most $-285\le-6\cdot46$; see
  [the exact log](vfour_front.log). Thus one joint block with
  surcharge **minus six** is valid: its total bill including the
  actual footprints is positive, and the same block comparison
  remains valid. The other three cost at most $3\cdot23$, giving 63.
* Otherwise all cyclic gaps between consecutive occurrences are
  at least four. Some gap is at least seven since their sum is 46.
  Number the points starting just after such a gap. Mark the first,
  third and fifth: their successive cyclic spacings are at least
  8, 8 and 7, so the blocks are disjoint. The total is at most
  $3\cdot5+2\cdot23=61$.

Consequently $W_{<9}\ge83-63=20$. Mark sums are taken on the
periodic lift, including the cut; the possible reflection of a
cross-depth pair concerns only the front estimate.

## Missing-anchor tests and prices

For $I\le4$ use the front estimates of VFOUR directly. The table
lists upper bounds for the local search. In the first row the test
sees all five singleton groups; in every other row, $w_*-g=15$
so only the $5-I$ deeper singletons can reach the charged window.

|$I$|front at least|remaining at most|cutoff $w_*$|$g$|permitted local singletons|
|---|---:|---:|---:|---:|---:|
|0 or 1|82|6|25|16|5|
|2|59|29|53|38|3|
|3|49|39|53|38|2|
|4|34|54|53|38|1|
|5|20|68|65|50|0|

Apply the H tail replacement and the canonical exclusions of
[HTHREE.md](HTHREE.md). The replacement preserves the number
of singleton occurrences and the entire global coverage. Additionally
exclude four singleton occurrences at the four centers of the
missing H bar. Indeed they could be regrouped as that bar, and an
older bar reaching physical depth zero could be split into four
singletons, preserving all center occurrences. The four missing-bar
centers at depths at least $d\ge25$ cannot reach the edge; the
fifth singleton alone covers at most three of its 46 sites.
Thus such an older bar exists and its anchor depth is at most three,
so this operation would improve the deepest missing depth.

The first four tests are in [hfive_wall.cpp](hfive_wall.cpp) with
[output](hfive_wall.log); the last is exactly the no-singleton
test from [hthree_wall.cpp](hthree_wall.cpp). Hence all standard
anchors at depths at least $w_*$ are present. Extra groups there
remain allowed.

Use the [H integer weights](hthree_prices.txt) and caps $B,C,D$
of HTHREE, with its width-25 tables for $I=0,1$, its width-53
table for $I=2,3,4$ and its width-65 table for $I=5$. The terminal
budgets $R=(w_*+2)B+IC+(5-I)D-A$, in order $I=0,\ldots,5$, are
$$
 -445333,\ -371897,\ -28292,\ -67740,\ -107188,\ -181190.
$$
All are strictly negative, excluding $s<10$. The congruence then
forces $s\ge11$, attained by adding the unused singleton $(0,1)$ to
the [H four-exception repair](HFOUR.md), giving $w=6,K=35$.
The [checker](hfive_fixed.py) verifies both prices and attainment
using the true offsets and disjoint center sets.

Run the linked earlier certificates and then:

```sh
g++ -O3 -march=native -std=c++17 -Wall -Wextra -pedantic hfive_wall.cpp -o hfive_wall
./hfive_wall > wall.replay
cmp wall.replay hfive_wall.log
python -I -S -B hfive_fixed.py > fixed.replay
cmp fixed.replay hfive_fixed.log
```

[Terminal and witness log](hfive_fixed.log).

The coordinator independently replayed the exact C++ and Python verifiers. Both outputs matched the saved logs byte for byte. The strip-potential worker was GPT-6.3 Astra (persistent).
