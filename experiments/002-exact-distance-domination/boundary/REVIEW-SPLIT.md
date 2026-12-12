# Independent review of the split three-/four-bar certificate

**Status: AI-REVIEWED for the indicated inequality and version.** This is
a code and mathematical audit, not a human review or a formalization.

On 2026-12-12 I checked the following working copies (SHA-256):

* **split_stability.md**: 7783b243b8adf4327ceb62bd231e8d3c82b48754b19775fa58ce47e300dff06a
* **split_stability.py**: adb824e01e4a7a5e7879aaeba5e5b4e189f9066fca33348f26cd146c1a19e773
* **split_stability.log**: 1ac03122075cfa8786a8ba03adcf2a6fe478f5fc9108b48ca127290ac1a6f2fd

**Conclusion.** I found no substantive error in
$G-B\ge S+N_3$ or, for both dimensions at least 24,
$1572G\ge3462(m+n)+1588$. On a square this gives
$E_n\ge \lceil(1731n+397)/393\rceil$ and asymptotic coefficient at
least $577/131$. This is an unrestricted lower bound, but not a proof
of coefficient 20.

## Mathematical checks

1. **Finite frame and low centers.** A center of $h^*\le3$ cannot
   be on a side, since that alone would cost five. All four ordinary
   neighbors thus exist. If an ordinary neighbor is not selected,
   its witness relative to the center has norm two or four by parity
   and triangle inequality. Every overlap computed using only a
   subset of the true centers is counted by $h^*$ even if the overlap
   site lies outside the rectangle. Such partial tests are lower
   bounds, so ignoring further centers and exterior penalties is a
   relaxation in the right direction.
2. **The chain/no-chain distinction.** In a two-step chain, the
   endpoint's two nonaxial overlaps with the far center exclude all
   other norm-two centers under the budget of three. A norm-three
   center must coincide with one of those two overlaps, since it
   also contributes the endpoint itself. This forbids extensions
   past the far center and leaves only the optional opposite
   neighbor, giving a component of size three or four. Without a
   chain the independent enumeration below yields exactly the two
   cited low non-bent orbits. Their three nonaxial overlaps exhaust
   $h^*$, excluding any missing axial site at depths zero, one or
   two. A further witness at the common triple point would have
   norm two, three, four or six. The first and third are already
   exhausted; norm three adds the origin and norm six adds an axial
   overlap. Thus the triple point is inside the domain and has
   multiplicity exactly three. Its other two centers have $h^*\ge4$,
   so it cannot be claimed by two different low centers.
3. **Low three-bars and donors.** The middle of a three-bar is
   non-bent with no two-step chain and has $h^*\ge3$. When all
   three credits equal three, the middle can claim its private
   triple point. With a two-credit endpoint that endpoint is at
   least two steps from each side, so the two flanking neighbors of
   the middle exist. The only possible witness pair in the
   low-total case is the two perpendicular axial sites at distance
   four. The partial-set checks force their isolation and forbid
   perpendicular requests. A donor on a physical side has $h^*\ge5$
   and only one possible request direction: its lateral coordinates
   must both exist because the bar endpoints exist. For an interior
   donor, checking all simultaneous choices for the other three
   ordinary neighbors gives a minimum of five credits, even allowing
   repeats. With opposite requests both lateral witnesses are forced
   and the minimum is eight. Donations of one per request therefore
   leave at least four, without using a triple-point credit.
4. **No double charges.** The other low bent points request at most
   one from any given adjacent donor. Perpendicular requesters would
   overlap each other on six sites, contradicting low credit, so a
   donor starts with at least six and pays at most two. Ordinary
   adjacency keeps these payments away from every straight-bar
   group and from isolated donors. Summing the required budgets
   gives $4S+10N_3+12N_4=3M+S+N_3$.
5. **Weights.** Overlaps within one group are counted once on the
   weighted left side but with sender multiplicity in the exterior
   term. The independent enumeration tested the five oriented
   group choices using actual coordinates on all ordered pairs
   of dimensions 24 through 34, including the corners. For any
   dimension greater than 34 the group spans at most four sites,
   so at most one extreme depth is below 15. Replace that dimension
   by 34, keeping the smaller depth if it is below 15, and otherwise
   setting one depth to 15. The other depth is at least 15 in both
   cases. Footprint positions are within three of the extremes;
   from depth 12 onward a coordinate no longer affects the weight
   or truncation. This proves sufficiency of the finite test, with
   no requirement that the selected groups be part of a covering
   pattern. The summation uses $6026=23\cdot262$ and
   $1572=1310+262$.

## Exact runs

Python 3.12.16, no third-party packages. In the directory with the
original certificate, the original output was reproduced byte for byte:
~~~sh
python -I -S -B split_stability.py | cmp - split_stability.log
~~~

For the independent run supply the original file path as the sole
argument (only the literal tables are parsed):
~~~sh
python -I -S -B check-split.py /path/to/split_stability.py > replay.log
cmp replay.log check-split.log
~~~

The independent program constructs the displacement rings by quadrants,
enumerates the choices of ordinary neighbors of each candidate low
center, tests joint donor configurations without the original donor
pre-filter, and checks 473,715 actual oriented group placements
without symmetry reduction. Its recorded output includes the two
non-bent orbits, the unique low-bar witness pair, the donor histograms
and minimum slack zero for all five oriented shape types.

