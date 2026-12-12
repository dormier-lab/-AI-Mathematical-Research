# Independent audit of the singleton-donor lift

**Verdict: AI-REVIEWED, no substantive objection.** This is an
independent mathematical and computational AI check, not human or
formal verification. It concerns a finite lower bound, a consequence
for standard-backed periodic half-planes, and an obstruction to
improving one local test. It does not prove that the asymptotic
square coefficient is 20. The audit uses the earlier EC, BR and
ST accounting. The paid-margin lemma is used as a geometric
argument, not as an extra numerical contribution.

## Coverage of the payment cases

For a singleton keep the marked sites in its own 13-point footprint:
exterior sites and those already covered also by a different selected
center. Adjoining hypothetical centers replaces this set by a union
with the sites they hit. An already selected hypothetical center adds
nothing twice.

* If the actual singleton makes no payment, its actual retained
  credit is at least the partial mark count.
* A paying ordinary neighbor of a bent requester sees a selected
  diagonal through a second ordinary neighbor of that requester.
  This forces at least six raw credits and the payment is at most
  one. All bent requesters have raw credit at most five, so two
  of them cannot be perpendicular neighbors of one donor: they
  would force at least six credits at each other. Two opposite
  requesters give diagonal positions with opposite coordinates
  along the request axis. These are **distinct positions**, and
  the two-diagonal union forces at least eight credits. The source
  compares positions by index, not by possible equality of their
  footprint masks.
* A weak three-bar can charge only the isolated donors of ST.
  Its middle is four steps from the donor on an axis perpendicular
  to the bar. All three member positions in that direction are
  therefore valid additions to the lower count, including when
  the bar is not in the local list. The depth test is that of the
  shallowest of the three positions. Two such requests point in
  opposite directions and force at least eight raw credits. An
  ordinary selected neighbor rules out this entire donor type.
  Conversely, failure to see a neighbor does **not** justify
  excluding bent requests. There is no mixed case because an
  isolated donor has no ordinary selected neighbor.

Minimizing over these alternatives is safe: the actual case is
among them, and possible but incompatible choices can only reduce
the minimum. Taking the maximum with the earlier basic retention
bound is a separate valid comparison. The raw count for each fixed
addition is monotone. Gaining an ordinary neighbor can only remove
isolated cases, and at depth zero can also improve the basic bound.
The independent program checked these monotonicities for every
mask including all mandatory exterior sites, both adjacency flags
and all eight possible depths, even for masks that do not extend
to covers.

## Why the compressed key is sufficient

A newly selected group reaching the current hole starts at relative
tangent in $[-6,3]$ and hits only offsets in $[-9,9]$. A retired
group's rightmost physical hit is strictly before $-9$ and its
rightmost member three columns earlier still, so it cannot produce
a future hit, conflict or adjacency. A live group's previous
contacts with retired groups survive as shared-site marks and the
neighbor flag. Testing a new hypothetical donor addition requires
only a union with that group's own marks. It does not query the
hypothetical centers' histories, and actual future contacts with
that group depend only on the two shapes and their separation.

The ordinary-neighbor flag is external to the group. An admissible
bar cannot have any such neighbor; its own consecutive members do
not set this flag. The bit counts are sufficient: 40 shapes,
relative tangents from $-15$ to 3, one neighbor flag, and at most
46 singly covered physical sites. Distinct groups occupy distinct
anchor positions, so no working list exceeds $19\cdot8=152$.
The 160-slot scratch array does not impose a search restriction.

Repeated hits require the union of previously covered physical
sites, not their full multiplicities: every added incidence at a
previously hit site contributes one extra price. In contrast, the
raw count for group credit includes every member whose hit is
exterior or internally multiple, and every marked physical hit
that was singly covered internally. An insertion charges each old
group only for its change in bonus. Every group label was chosen
in order to witness a nonnegative suffix column, even if its
anchor was negative. The cutoff on negative absolute tangent
therefore applies to new repeated sites, not to an old group's
retroactive increase. Future charges retain the eight pending
values at column starts. Room dominance is valid at identical
complete keys; all future tests become weakly easier when room
increases. Exhausting the queue with strict label improvements
gives an inductive bound, not a finite-length extrapolation.

## Independent calculation

I adapted the independent 24-column-history program in the EC-LIFT
audit. It keeps **neither** a shared-site mask nor a pending-charge
vector in its key. It recomputes individual and group multiplicities
from the actual anchor list. An old anchor whose raw count or
adjacency can change is at least $-15$, and every contact affecting
it is at least $-24$. Thus the previous proof of the direct
before/after charge profiles applies unchanged: even a hypothetical
three-bar is tested only against the donor's own footprint.

The main calculation used all 13 donor slots, explicitly marking
exterior positions. It enumerated physical diagonal positions and
constructed perpendicular requesting bars independently. The
uncompressed closure had 141,593 keys, peak scaled room 3,871 and
maximum terminal net deficit 1,802. I then **projected only after
the full run**, keeping the groups whose last physical hits are
at least $-9$, constructing their masks by direct point counts
and taking successive differences of the charge profile for the
pending bills. The maximum room in each projected class gave:

| Statistic | Independent projection | Instrumented original |
|---|---:|---:|
| Keys | 99,454 | 99,454 |
| Sum of maximal rooms | 82,855,439 | 82,855,439 |
| Sum of their squares | 98,197,090,971 | 98,197,090,971 |
| Peak room | 3,871 | 3,871 |
| Peak terminal deficit | 1,802 | 1,802 |

The original readouts were supplied by the coordinator. These
statistics are cross-checks, not an assertion that matching
checksums prove two arbitrary tables identical. The uncompressed
computation suffices for the bound without using its projection.

## Finite and periodic consequences

With both dimensions at least 24, margin 21 keeps all footprint
columns at least 12 from corners. At physical depths 10 through
13 any competing opposite depth is at least 10 and has weight 16.
The group families are disjoint; at sites charged by two or more
sides add the separate excesses, not a second copy of the full
excess. The nine paid columns after the demanded interval absorb
the entire lookahead. If the last maximum of the signed prefixes
lies in this margin or at its start, the prefix through that
maximum already supplies the demanded bound. Otherwise the first
undemanded column's room includes that column and its eight
pending bills complete the margin. Hence the relevant loss is
$b+1-286-\sum_{i=1}^{8}Q_i$, not $b$ alone.

The scaled side loss is $42\cdot286+1802=13814$. The square
coefficient is $(272+4\cdot286/5)/48=313/30$ and the subtracted
constant is $(4\cdot13814/5+391/4)/48=222979/960$.

For the periodic consequence, under the half-turn of a strip of
even width $T$, a normal bar anchored at depth $x$ maps to a bar
anchored at depth $T-4-x$. A parallel bar maps to depth $T-1-x$,
with its starting tangent decreased by three relative to the
reflected original anchor. These give exactly the two shifts
$a(T-4)+2c$ and $a(T-1)+2c+3$ of DONOR. With $T/2\ge w+6$ the
join is pure on a sufficient neighborhood, so no extra internal
seam correction is needed. Tangential truncation to $q$ periods
requires at most $6T$ new centers, independent of $q$. Thus for
$p=46m$ and $s=K-4wm$ the excess is $46qs+O(T)$, and taking
$q\to\infty$ at fixed $T$ gives $s\ge313m/60$. Only **after**
this step is integrality applied, giving at least six for $m=1$.

The independent program also unrolled the period-15 partial
pattern on the integer line. It found group bill 730 and repeat
bill 128, totaling $858=15\cdot286/5$. All five tested rows are
covered, but the next row misses columns 0, 1, 8, 9 and 12.
This obstructs a higher rate from these local conditions alone;
it is not a realizable full repair as given.

## Reproduction

The independent checker reads no data files and does not invoke
the original generator. Assertions must remain enabled.

~~~sh
g++ -std=c++17 -O3 -march=native -Wall -Wextra -Wpedantic \
    -D_GLIBCXX_ASSERTIONS check-donor.cpp -o check-donor
./check-donor | cmp - check-donor.log
~~~

