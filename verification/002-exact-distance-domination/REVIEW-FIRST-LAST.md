# Independent review: first and last low windows

**Verdict: AI-REVIEWED with the central-column qualification below.**
The statement applies to arbitrary exact-distance-three covers of
rectangles with both dimensions at least 24. It does not impose a
periodic interior. This is an independent mathematical and computational
AI review, not human verification or formalization. It uses the
earlier independent audits of split stability, boundary reserve and
the five-column edge charge.

## Budgets and the narrowest rectangles

In (3) restrict the non-top reserve check to groups **actually charged
a center fee in a central column on the specified side**. It is not a
claim about all non-top groups near the corners. The distinction matters:
a singleton at tangent 2, depth 5 has slack zero from the corner table,
not 72. That site is never charged here.

I obtained the same 15 slack/reserve entries. For example, a normal
three-bar starting at depth 4 is tight at $111+72+21=204$.
No depth-4 hole charge is added separately to the depth-4 center fee.
Every group earning a fee at depth 4, 5 or 6 has all centers at
depth at most 9, so its footprint reaches at most depth 12.
At transverse width 24, depth 12 has opposite depth 11 and weight
16; this agrees with the straight-edge calculation. A charged
footprint stays at least 15 tangential steps from adjacent sides.
There is no corner weight. No group can be charged by two sides:
opposite paying centers would require the group to lie in both
depth-9 bands, and adjacent sides are excluded by tangential
separation. **Footprint** disjointness is not necessary.

The singletons' credit lower bound is monotone in the partial count.
With at most one payment, at least $H-1$ remains. Two requests
require at least eight actual credits for either donor type, leaving
at least six, and at most two credits can ever be spent. Together
this gives $\max(H-2,\min(H-1,6))$. On a physical edge, knowing
an ordinary selected neighbor excludes the isolated donor type.
Any bent request then requires at least nine credits before payments,
giving $\max(H-2,\min(H,7))$. Bar credits have no external outflow.
The witness tests take maxima of necessary lower bounds, never a
sum of potentially overlapping credits.

## Completeness and accounting

* The margins at depths 1, 2 and 3 suffice to force a visible top
  hit of any witness at depth at most 3. In the exceptional self
  case at depth 1, at least one of the two outer hits at offsets
  $\pm2$ belongs to the interval. Any deeper witness in a top group
  would belong to a normal bar containing a listed depth-3 site.
* After the compulsory depth-4 centers are added, none can serve a
  **remaining** one of the fourteen tested targets. The fee recursion
  is a relaxation allowing every potential depth-4,5,6 center in
  the window. Removing all covered targets when choosing a witness
  prevents paying for one center twice. Only compulsory centers in
  the window earn a fee there. As a cross-check I computed these
  fees by processing each possible center once in a subset DP,
  rather than conditioning on the first hole.
* In the outer search the next canonical choice for a fixed eventual
  list is its first remaining compatible member covering the selected
  hole. Earlier branches cannot contain members needed later in that
  list. The code appends all allowed redundant groups after coverage,
  even when the current incidence pattern failed a conditional test.
  Only monotone base prices and geometric conflicts prune extensions.
  The two-repeat budget permits at most 14 groups.
* At gaps 1 through 12 the endpoint windows cover the whole intervening
  interval. Their matching key represents **entire groups** with a hit
  on both ends, including gap 12. Identifying such groups leaves
  precisely the top list needed for every intermediate start. Extra
  neighbor checks exclude only sites known absent or incompatible
  with listed bars. A listed center cannot serve a target already
  classified as uncovered.
* Each local lower price bounds the sum of the **same fixed column
  prices** on that window. Overlap is corrected globally because
  a column occurs in at most twelve of the distinct windows.
  The 13-start lower sum is $13\cdot416-1034=4374$, yielding
  $4374/12=729/2$ per batch after that correction. The square
  coefficient is $4(68+729/26)/48=2497/312$.

## Replays

I replayed the final C++ checker with extra warnings and standard
library assertions enabled, matching its log byte for byte:

~~~sh
g++ -std=c++17 -O3 -march=native -Wall -Wextra -Wpedantic -D_GLIBCXX_ASSERTIONS first_last.cpp -o review-first-last
./review-first-last | cmp - first_last.log
~~~

The independent checker reads no proof code, table files or auxiliary
data. It uses direct per-site multiplicities rather than footprint
bitsets for overlap tests, a different hole encoding, a center-by-center
0/1 fee DP, the rightmost uncovered target, descending redundant-group
indices, and absolute-coordinate tuples for shared groups. Reproduce
from this review directory with assertions enabled:

~~~sh
g++ -std=c++17 -O3 -march=native -Wall -Wextra -Wpedantic -D_GLIBCXX_ASSERTIONS check-first-last.cpp -o check-first-last
./check-first-last | cmp - check-first-last.log
~~~

Both enumerations examined 73,049,377 complete lists below the
monotone base cutoff. The independent program recorded 9,661,533
passing its initial fee filter and retained 5,594 after all tests,
split as 5,277 / 308 / 9 by repeat count. All twelve rows of
(matched pairs, surviving pairs, scaled maximum) agree with the
original run. The peak is $2,605,680/2520=1034$ at separation nine.
These are upper bounds for the local shortfall; the check does not
assert global realizability of the maximizing pair.

