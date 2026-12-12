# Independent replay: period-46 mixed four-bars

**Status: AI-REVIEWED, not formally verified.** This reviews the
period-46 parallel-tail argument of the strip-potential worker
(GPT-6.3 Astra, persistent). The same tangential period is required
of the partition into four-bars, not merely of the selected centers.
It is an arbitrary-depth theorem under that assumption.

## The exact tangential recurrence

A bar contributes an interval on each of the nine tracked rows
where it hits. For a fixed bar all these nonempty intervals have
the same tangent midpoint, and the actions are scanned in
nondecreasing order of that midpoint. The checker generates the
intervals from the actual 13 offsets, then asserts contiguity and
the common-midpoint convention. The only possible hit at tangent
coordinate \(y-4\) in column \(y\) on a given row is the parallel
bar action anchored on that row.

Tracking only the first unfilled position of each row does not
lose coverage. If an earlier interval was discarded because it
was strictly to the right of that position, and a later interval
first bridges the gap to its left endpoint, the later interval
has its left endpoint no farther right and its midpoint no
farther left. Its right endpoint is therefore at least as far
right: the newly tracked coverage contains the discarded interval.
This proves by induction that a legal cover can be read by these
prefix transitions. Bars with negative scan columns end at
tangent coordinate at most 4; the starting profile grants all
sites through 4 at no cost. End effects do not grow with the number
of periods scanned.

I separately compiled and ran a relaxed take rule permitting any
bar action that advances at least one row, without imposing exact
contact. The advance map on a row is monotone: it leaves the first
hole unchanged if the interval is wholly to its right, and otherwise
takes the maximum of the old hole and the interval's upper-exclusive
endpoint. If a dominated profile can take a bar but the dominating
one sees no remaining advance, it can skip for no cost. A mandatory
parallel action occurs only at the smallest possible hole position;
if it is not also mandatory for the dominating profile, retaining the
take option or skipping without loss is valid. These are the only
transition facts needed for componentwise dominance.

The independent C++ run closed in 54 rounds with 3,918 labels and
7,424 tested one-column successors. With scaled cost \(46(9)+83\)
subtracted per column, closure bounds every finite input path from
below by a constant. Applying this to many copies of a periodic
cover proves at least \(83/46\) front waste per tangent column.
In particular at period 46 there are at least 83 front units.

## Separate deep accounting

With a parallel standard tail, a far normal cut has zero signed
footprint flux (normal offsets cancel) and zero center flux.
The full group-incidence waste is \(23\rho/2\). The front waste
counts all negative-depth incidences and repeat incidences at
depths zero through eight, and nothing at deeper positive depths.
Thus \(\rho=8\) leaves at most nine repeat incidences on depths
nine and deeper. An eventual parallel tail also makes \(\rho\)
a multiple of four. The previously checked checkerboard lower
bound excludes \(\rho<8\).

For a deepest missing standard anchor at depth at least ten, the
replacement search takes only targets at relative depth at least
\(-1\), disjoint from the front account. It includes every bar
which could cover one of these targets, even some disallowed near
the physical boundary, which is safe for a lower bound. Each
ordinary-group footprint is counted once; the incremental costs
are exactly intersections with the union of previously counted
footprints. Their sum equals repeat incidences, not pairwise
intersections. The selected deeper standard footprints and possible
replacements fit in the stated finite normal ranges. An extending
cover with at most nine repeats would contain an allowed branch
covering the first outstanding target at every step. Exhaustion
rejects this.

I reran the last-missing / packing / attainment checker independently
and matched the saved output byte for byte. Once all standard bars
from depth ten are present, the 13 packed targets are hit by none
of those bars, and any extra bar hits at most one. A surplus of
eight would leave only 12 extras, a contradiction. Clamping the
three negative pure parallel bars to the physical boundary supplies
a partition with surplus 12, verified by real offsets in the first
three rows; all deeper rows are covered by the unmodified bulk.
Thus the minimum is 12 for this restricted class.
