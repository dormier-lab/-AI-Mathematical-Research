# The sharp V price with four exceptional centers

**Status: AI-REVIEWED, not formally verified.** This is a restricted
computer-assisted result, not a proof of the unrestricted side inequality.

At period 46 and arbitrary finite depth, suppose the selected centers
admit a periodic partition into straight four-bars of either orientation
and **exactly four** singleton groups, and the tail is V (parallel to
the side). The exact minimum of $s=K-4w$ is **12**.

We use the multiset relaxation of [HTHREE.md, §1](HTHREE.md), now
for the V tail. The standard V anchors are $(x,13x\bmod46)$ following
a tangent translation and, if necessary, reflection. Every group is
billed separately, allowing repeated centers and groups. V has zero
normal center and footprint flux, so with $N+b$ bars anchored before
a far cut $N$ we have
$$
 s=4b+4,\qquad W=46b+52,\qquad 2W=23s+12 .
$$
For $s<10$ we must have $s\le8,b\le1,W\le98$. If such a multiset
exists, choose one minimizing its deepest missing standard V anchor
depth $d$ (take $-1$ if none is missing). Only then let $I$ count
its singleton occurrences at physical depths 0 through 11.

## 1. Two more marked-block rules

Use the 7,012-label potential of [THREE.md, §1](THREE.md).
An ordinary singleton with depth $x$ is special if $x=0,4$. Its
surcharge is 23 if special, 14 otherwise. We can now make either
of the following replacements in the front estimate:

* Mark any single occurrence, at any front depth, for surcharge 6.
  Use the seven-column midpoint block from THREE.
* Mark two special occurrences at different depths and cyclic
  separation $0\le j\le6$ in a joint block, with **zero** surcharge.
  For this estimate alone reflect the tangent coordinate if necessary
  so that depth 0 comes first on the chosen shorter arc. The estimate
  makes no tail assumption and is invariant under reflection.
  Translate the marks to $(0,0),(4,j)$; use columns
  $-3,\ldots,j+3$ and the union of their actual hits, as unit
  intervals at their own midpoints. Both actual bills are still paid.

No marked blocks may overlap, but ordinary actions are allowed inside
them. The [front checker](vfour_front.cpp) repeats the closure and
block comparisons with the true midpoint updates. In order of depth
0 through 11, the scaled differences $\Delta-B$ for a single mark
are
$$
 204,25,-88,-101,204,25,25,83,133,184,46,0,
$$
all at most $6\cdot46$. For a cross-depth pair at gaps 0 through 6
they are
$$
 -330,-285,-357,-388,-338,-369,-189.
$$
For two special occurrences at the **same** depth with gaps 4 through
6 the earlier [THREE check](three_front.log) likewise gives
nonpositive differences. For gaps 0 through 3 at the same special
depth, replace the pair by a single ordinary V action at extra cost
$46-2\cdot13=20$; this enlarged test covers both singleton footprints.
It does not consume any marked block. Repeated ordinary actions may
be dropped as in HTHREE.

For $I=3,4$ the respective total surcharges can be kept at most
**34 and 49**, with all possible positions allowed:

1. If no two special occurrences have cyclic separation less than
   seven, mark all the special occurrences, or one arbitrary
   occurrence if none is special. These blocks are disjoint, and the
   cost is at most $6+14(I-1)$.
2. Otherwise take a close special pair. If it has a joint block of
   zero surcharge, keep the others ordinary at cost at most
   $23(I-2)$. There is just one marked block per period.
3. In the remaining case use the single V action for the pair
   and mark one of the remaining occurrences. The total is at most
   $20+6+23(I-3)$.

Consequently $W_{<9}\ge49$ for $I=3$ and $W_{<9}\ge34$ for
$I=4$. For $I=0,1,2$ use [TWO.md, (1)](TWO.md) directly; repeated
occurrences cause no difficulty since at most one is marked there.

## 2. A V tail replacement and the missing-anchor tests

|$I$|front at least|remaining at most|cutoff $w_*$|$g$|permitted local singletons|
|---|---:|---:|---:|---:|---:|
|0 or 1|82|16|37|22|4|
|2|59|39|37|22|2|
|3|49|49|50|35|1|
|4|34|64|60|45|0|

Suppose $d\ge w_*$. Recenter the missing V at $(0,0)$ and set
apart one standard V occurrence at each relative depth $x\ge1$.
As in [HTHREE.md, §2](HTHREE.md), the following pattern among the
other bars allows surgery and is therefore forbidden. For some
$5\le k\le g+6$, at least $k+1$ bar occurrences each satisfy

* relative anchor depth $x\ge6-k$, in either orientation; or
* a V bar at $-k\le x<0$ with tangent $13x+h\pmod{46}$, for a
  **common** phase $h$.

Delete exactly $k+1$ such occurrences and one set-apart occurrence
at each depth $x\ge1$. Install the shifted V tail at every relative
depth from $-k$ onwards. These are valid anchors because $d-k\ge
w_*-g-6\ge9$. The new tail covers every target at relative depth
at least $3-k$, since an omitted V reaches at most $2-k$.
Deleted bars of the first kind reach no shallower than $3-k$;
the old tail reaches no shallower than $-2\ge3-k$; and deleted
bars of the second kind are reinstated. Coverage is preserved
globally, including beyond the window. At any sufficiently far cut
$N$, exactly $k+1+(N-d-1)=N-d+k$ bar anchors are removed below
the cut and exactly that many put back. Both V fluxes stay zero.
All other group occurrences remain and the four singleton groups
are unchanged. Translate tangentially by $-h$ to restore the
normalized phase. The deepest missing depth has strictly decreased.

Two other exclusions are used. A V displaced tangentially by one
together with the singleton filling the missing end can be regrouped
as in [THREE.md, §2](THREE.md). Also forbid the four singleton
occurrences $(0,0),(0,1),(0,2),(0,3)$ in relative coordinates.
They would form the missing V. To keep exactly four singleton
occurrences, split one other bar reaching physical depth zero into
its four individual centers. Such a bar exists since the four old
singletons are all at depth $d\ge37$; its anchor depth is at most
3, strictly less than $d$. This preserves the center multiset and
coverage while improving the deepest missing depth. The classification
by $I$ need not be preserved by this hypothetical regrouping.
Alternatively [MIXED.md, §§2–4](MIXED.md) excludes the result of
combining the four singletons alone: its all-bar front charge,
last-missing-bar test and 13-site packing all remain valid with
multiplicity, as redundant actions need not be repeated and one
copy still hits at most one packing site.

The [wall checker](vfour_wall.cpp) uses the recursion of
[HTHREE.md, §3](HTHREE.md), now covering depths $[-g,3]$ and
charging $[-g,15]$. Every witness anchor lies in $[-g-6,6]$, and
the deepest possible hit is 12, so standard V anchors through 18
more than suffice. The charged rows start at physical depth at
least $d-g\ge15$. No charge is taken from the front and no front
singleton reaches these rows. The permitted singleton counts in
the table are upper bounds. The two regroupings are tested during
the search; the common-phase surgery is tested on each completed
branch. All four tests exclude a canonical cover with $d\ge w_*$;
see the [wall log](vfour_wall.log).

## 3. Integer terminal and attainment

Thus one standard V from each physical depth at least $w_*$
is guaranteed. Extra groups are allowed. Use the same notation and
dual-deficit recursion as in [HTHREE.md, §4](HTHREE.md) with the
[price arrays](vfour_prices.txt), now supported on depths
$0,\ldots,w_*+2$. All standard V anchors from $w_*$ onwards
are free, and there are at most $w_*+1$ other bars. The budget is
$$
 R=(w_*+1)B+IC+(4-I)D-A .
$$

|$I$|$A$|$B$|$C$|$D$|$R$|
|---|---:|---:|---:|---:|---:|
|0 through 2|41,212,688|1,048,573|337,053|333,174|at most −26,460|
|3|54,739,221|1,048,571|331,425|356,450|88,625|
|4|65,169,619|1,048,573|326,710|589,899|100,174|

The first row uses the $I=2$ weights; the gap only increases for
smaller $I$ since $C\ge D$. For the other rows, as before, the
charge for adding a group $G$ is its cap minus its footprint weight
plus the weight of the intersection with the current covered union.
These increments are nonnegative and total at most $R$ in any
successful repair. Even coverage of the first six full rows under
this budget is impossible, by the [integer checker](vfour_fixed.cpp)
and [log](vfour_fixed.log) (137,156 and 235,968 nodes). This
excludes $s<10$.

Now $s$ is a multiple of four. To attain 12 add the unused
$(0,4),(0,5)$ as singleton centers to the V two-exception witness
from [TABLE.md](TABLE.md). Then $w=3,K=24$; the [direct checker](vfour_witness.py)
verifies center disjointness, the true offsets and the tail.

## Reproduction

Run the earlier referenced checks and then:

```sh
for x in front wall; do
  g++ -O3 -march=native -std=c++17 -Wall -Wextra -pedantic vfour_$x.cpp -o vfour_$x
  ./vfour_$x > $x.replay
  cmp $x.replay vfour_$x.log
done
g++ -O3 -std=c++17 -Wall -Wextra -pedantic vfour_fixed.cpp -o vfour_fixed
./vfour_fixed < vfour_prices.txt > fixed.replay
cmp fixed.replay vfour_fixed.log
python -I -S -B vfour_witness.py > witnesses.replay
cmp witnesses.replay vfour_witness.log
```

[Front log](vfour_front.log) · [Witness log](vfour_witness.log) ·
[Optional price-discovery script](vfour_dual.py) ·
[Numerical log](vfour_discovery.log).

See also the [separate proof audit and exact replay](VFOUR-REVIEW.md).
