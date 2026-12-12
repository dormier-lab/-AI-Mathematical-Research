# Independent review of the physical-boundary reserve

**Status: AI-REVIEWED for the indicated inequality and version.** This
review is neither human verification nor a formal proof. The result is
unconditional for rectangles with both dimensions at least 24; it does
not establish a limiting coefficient of 20.

On 2026-12-12 I checked the versions at [the original archived snapshot](https://github.com/huyueyang095-lab/-AI-Mathematical-Research/tree/d2c4d310c1ad3edc424383480a307602924d5134/experiments/002-exact-distance-domination/boundary) (SHA-256):

* **boundary_reserve.md**: 3f9af0b21ff3154fe0bc7328930e3d45964e9225bee51c14538c3232aa3a8fcd
* **boundary_reserve.py**: b57d9f2c5d3d763fcdf0e02ad964ecc558073549e141c090fefd48286c99be32
* **boundary_reserve.log**: a11cb423bead7311cbac41b6fa27ed560c128750ab987bf27e116ba3fa396da3

This supplements the independent review of **split_stability.py** at
SHA-256 adb824e01e4a7a5e7879aaeba5e5b4e189f9066fca33348f26cd146c1a19e773.
I found **no substantive mathematical objection** to the reserve
inequality, weight certificate or final conclusion
\[
  1536G\ge4352(m+n)-3128,\qquad
  E_n\ge\lceil(1088n-391)/192\rceil,\qquad
  \liminf E_n/n\ge17/3.
\]
There is one minor checker-strength discrepancy: the reviewed
**bent_plus** routine asserts a minimum of at least seven, while
reporting the exact value eight. Seven already suffices for two
payments with five retained. The independent checker directly asserts
the stronger value eight; aligning the original threshold to eight
would not change the calculation.

## Edge-case audit

1. **Non-bent low centers near a physical side.** At depth zero,
   five exterior incidences already pay the full reserve. At depths
   one and two, there is at least one exterior axial loss, disjoint
   from the two nonaxial overlaps forced by a two-step chain, from
   any additional axial-center overlap pair, and from both selected
   points of any distance-three overlap. So the ordinary chain
   restriction still applies with a budget of four instead of three.
   I also tested every one-step extension from the possible straight
   chains with either choice of the optional opposite neighbor.
   An extra physical side cannot invalidate the exclusion: its
   exterior losses only increase the counted union, and all four
   ordinary neighbors exist at positive minimum depth.
2. **Claim exclusivity.** The ten surviving depth-two cases each have
   three nonaxial intersections and one mandatory exterior axial loss.
   A second side within two steps would add another axial loss, so
   their common overlap site is inside. An extra center at distance
   six would add an axial overlap inside the coordinate box of the
   two centers. Norm two and four are already exhausted, and norm
   three would add the original center. Hence the claimed site has
   multiplicity exactly three. The two partners have at least four
   actual overlaps. If their partial count is exactly four the
   independent check finds an axial overlap in their coordinate box,
   impossible for another new claimant. No old claimant of credit
   three can be present at this site.
3. **Donors.** A side donor with a request from a normal middle
   has the two overlaps from that middle inside the rectangle,
   because the bar endpoints provide the needed lateral coordinates.
   Together with five exterior sites this gives at least seven.
   For an interior donor I enumerated all joint witness assignments
   of the three other ordinary neighbors and added each possible
   axial loss in turn. The minimum is six. Opposite requests already
   force eight by the earlier review. Bent requesters have at most
   unit shortfall per ordinary selected neighbor. Two requesters of
   one donor must be opposite, forcing two distinct diagonal sites;
   the independent minimum is eight. The isolated donors, bent
   donors and bar groups therefore do not conflict.
4. **Bar credits at corners.** A site outside that belongs to
   exactly one member's footprint adds a credit disjoint from all
   four-bar internal intersections. For three-bars I tested actual
   adjacent sides simultaneously, rather than combining two half-plane
   relaxations. The relevant extreme and transverse depths can be
   represented by $0,\ldots,3$ and $0,\ldots,4$, respectively:
   a lateral-neighbor witness is at most four lattice steps from the
   middle, and individual footprints are within three of the bar.
   Larger depths never change these tests. The 16 depth pairs with
   positive extra demand all give at least the required maximum of
   the two reserves. This includes the case of one missing lateral
   neighbor, where the parallel-to-side reserve suffices.
5. **All weight comparisons.** I independently used 473,715 actual
   group placements on all ordered dimensions 24 through 34, both
   orientations of each bar and all singleton positions. A larger
   dimension can be replaced by 34 while preserving the unique
   extreme depth below 15, if any, and leaving all inactive depths
   at least 15. If both are inactive set the first to 15. Every
   weight threshold and every exterior site is preserved, including
   the new reserve tests. Inside weights count a group footprint as
   a union; exterior penalties count center incidences, and the
   four-bar reserve separately counts its unique-member exterior sites.
   The final identity uses $5888=23\cdot256$ and $1536=1280+256$.

## Reproduction

The original run with Python 3.12.16 gave byte-identical output:
~~~sh
python -B -S boundary_reserve.py | cmp - boundary_reserve.log
~~~

The independent checker reads only the two literal weight arrays via
the Python syntax tree and executes none of the original source:
~~~sh
python -I -S -B check-reserve.py /path/to/boundary_reserve.py > replay.log
cmp replay.log check-reserve.log
~~~
The log records the donor distribution, each actual corner test and
the minimum slack for all five oriented shape types.

