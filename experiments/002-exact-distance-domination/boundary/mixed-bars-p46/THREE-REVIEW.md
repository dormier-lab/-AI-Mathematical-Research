# Independent replay: three singleton groups and a parallel tail

**Status: AI-REVIEWED, not formally verified.** I separately inspected
the exact midpoint closure, depth-side search and terminal weight
argument of the strip-potential worker (GPT-6.3 Astra, persistent),
and independently replayed the compiled and Python certificates.

In a marked block each true hit is a unit interval at the target
column itself, before intervals with the same midpoint. This
keeps the midpoint order needed for the contiguous prefix
representation. The first-hole update is nondecreasing. Paid
singleton hits in a two-mark block are processed as a union for
coverage and as two full (truncated) footprints for the bill, as
required by the actual waste count. The other singleton actions
remain available in the block. The ordinary and marked transfer
certificates can therefore be composed over periods.

There is no spacing assumption on a given repair. For three
front singletons, mixed special and ordinary depths use one mark
at a special depth, and the other two pay 23 and 14 in the
worst mix. If all three are special, two share a depth (either
zero or four), so have a nonzero smaller cyclic gap. At gap at
least seven, the two marks have disjoint blocks; at gap four
through six they use the verified joint block; at gap one through
three, both centers fit in one parallel four-bar. Its 46-unit
footprint bill is 20 more than the two actual singleton bills,
and its coverage contains their union even without a diamond
relaxation. Thus the total surcharge is at most 43, not an
assumption that isolated mark penalties add through a collision.

For the V tail, \(s\equiv3\bmod4\) and \(2W=23s+9\).
As \(W_{<9}\ge40\), the only possible saving is \(s=7\).
The selected minimum-deepest-missing partition is fixed before
counting front singletons. For depth at least 37, the local cut
at relative \(-22\) sees no singleton of depth at most 11, and
is disjoint from the nine-row budget. The three exhaustive tests
bound the maximum allowed repeated incidences by 3, 26 or 45
according to the number of such singletons. The terminal price
contradiction leaves a positive integer margin of 305,803
after charging every possible one of the 38 extra bars and the
three singletons. The earlier width-three V witness with two
singletons has an unused site \((0,4)\); adding it gives the
value 11 without any loss of covering or change of the partition
elsewhere. This proof does not cover the three-singleton H case.
