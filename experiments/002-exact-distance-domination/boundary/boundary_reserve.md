# Reserve an extra credit in the first three physical layers

**Status: AI-REVIEWED, not formally verified.** The coordinator and an independent Astra worker reviewed the new reserve rules and reproduced the exact output. The [independent audit](REVIEW-RESERVE.md) also checks 473,715 actual oriented placements without evaluating the original program. This strengthens the
[split-three/four stability argument](split_stability.md), denoted
by ST below. It uses no condition on the interior, not even
periodicity. Its finite checks are [boundary_reserve.py](boundary_reserve.py)
with [split_stability.py](split_stability.py); run the former with
Python 3 and no arguments. The [run log](boundary_reserve.log)
records the integer comparisons. No priority claim is made.

For an exact-distance-three dominating set of $M$ points in an
$m\times n$ rectangle, $m,n\ge24$, let $G=23M-2mn$. Then
\[
  1536G\ \ge\ 4352(m+n)-3128. \tag{1}
\]
Consequently on the square
\[
  E_n\ \ge\ \left\lceil(1088n-391)/192\right\rceil,\qquad
  \liminf E_n/n\ \ge\ 17/3.
\]
The coefficient $20$ is not determined.

## 1. Local reserves

Use the notation of ST: whole ordinary straight components of
length three and four are groups; all other selected sites are
singleton groups. We use $B$ for exterior incidences, $J$ for
inside excess over multiplicity two, and $h^*$ for full-overlap
credit including all exterior sites. By ST (3),
\[
 G-B=\sum_{u\in D}(h^*(u)-3)+J .
\]
Our claim is
\[
                  G-B\ \ge\ \sum_P g(P). \tag{2}
\]
Here are the rules defining $g$. Orient any bar horizontally by
symmetry. Write $a$ for the least end distance to the two vertical
sides and $c$ for the least perpendicular distance to the horizontal
sides. For a singleton use the ordinary nearest depths in these axes.

* Singleton: $g=1+\mathbf1_{\{\min(a,c)\le2\}}$.
* Three-bar: use the **maximum**, not sum, of the entries below,
  defaulting to 1:
  \[
    g_\parallel(0,1,2)=(10,7,4)\text{ indexed by }c,\qquad
    g_\perp(0,1)=(8,3)\text{ indexed by }a.
  \]
* Four-bar: $g$ counts exterior sites lying in exactly **one** of
  this bar's four individual footprints; other groups are irrelevant.

Equivalently, we assign $3|P|+g(P)$ units to each group from $h^*$
and $J$, without reusing any credits. All transfers below are local.
A three- or four-bar not needing a new reserve has the ST guarantee.
For the singleton groups the new requirement is five units in the
first three physical layers and four elsewhere.

## 2. Singleton groups and the new claims on triple sites

A singleton of depth zero already has five credits. For a non-bent
singleton at depth $d=1,2$ with $h^*\le4$, the exterior contains an
axial site. It cannot start a selected two-step chain: ST §2's
chain proof still applies, since its two initial overlaps are
nonaxial, and the extra exterior axial site is disjoint from
any new distance-two axial-center overlap pair and from the two
selected points in a distance-three overlap. Thus such a chain
would force a three- or four-bar, not a singleton group.

Apply ST's non-bent enumeration with a side at coordinate $-d$
relative to the center, adding the mandatory exterior sites to
the overlap union and allowing only centers on the correct side.
All ordinary neighbors exist. Extra physical sides can only
increase $h^*$, so ignoring them cannot lose a case. In the
**close_low** check the numbers passing the union test for zero
through three other displacements of norm two or four are
$(1,4,0,0)$ for $d=1$ and $(1,15,32,0)$ for $d=2$. This also
excludes larger sets. As in ST, rule out forced bends or forced
two-step chains. There are no survivors at depth one. At depth
two the ten survivors all have:
 
1. exactly three nonaxial overlaps forced by two other centers,
   including one common site $x$;
2. one exterior axial loss, so $h^*=4$;
3. at least four actual overlaps at each of those two other centers
   already from these three centers alone.

A second side at distance at most two would contribute another
axial loss, so the common site is inside the rectangle. As in
ST, no additional center can cover $x$. Distances two and four
are exhausted, distance three forces a central overlap, and distance
six forces an **interior** axial overlap: for two centers at distance
six, moving three units along a coordinate in which they differ by
at least three gives a common point in their coordinate box,
hence in the rectangle.

Use one unit of $J(x)$ to reach five. No other claimant uses
this site. In fact the two partners each have $h^*\ge4$, so neither
can be an old ST claimant. Neither can be a new claimant: if its
three-center overlap count is exactly four, the two partners are
at mutual distance six (**close_low**), forcing an interior axial
overlap, impossible in the new claimant signature. The old claims
also remain exclusive: any common target charged both ways would have
to contain an ST claimant with $h^*=3$, which the new triple lacks.

## 3. Donors and bent points

Keep the isolated donors of ST §3 and the one-unit request per
donor per requesting three-bar. If the donor is on a side, it
serves at most one bar, pointing inward; the two overlaps from
the middle occur in the rectangle (the lateral coordinates agree
with the endpoints). Thus it has at least $5+2=7$. At depths one
or two all four ordinary neighbors are present. For one request,
the ST **donor** enumeration remains valid. Adding any one axial
exterior position to the overlap union raises its guaranteed
minimum to six (**donor_plus**). For opposite requests the bound
eight remains enough. Thus every such donor retains the required
amount.

Every bent singleton needing more credit receives its shortfall
in equal shares from its ordinary selected neighbors. Each share
is at most one. Away from the first three layers this was shown
in ST. In those layers, depth zero needs no payment. For depth
one or two, $h^*\ge1$, and if $h^*\le2$ all four neighbors must
be selected: a norm-two or norm-four witness would force at least
two nonaxial overlaps or at least four overlaps, in either case
incompatible with this budget and the mandatory axial loss.
For $h^*=3,4$ at least two selected neighbors suffice.

Such a donor has $h^*\ge6$, as in ST. There are at most two
requesters, since two perpendicular ones would be diagonal to
each other, forcing both their credits to be at least six. Two
opposite requesters force **two distinct selected diagonal sites**
relative to the donor, one via the perpendicular neighbor of each
requester. The resulting union of overlaps has size at least eight
(**bent_plus**). Therefore the donor retains at least five even
after all payments. The disjointness of donor types and bar groups
is as in ST.

## 4. Bar reserves

Every four-bar has twelve credits forced by its internal
intersections. Any exterior site covered by just one of the
bar's centers gives an additional credit not included in those
intersections, proving the four-bar rule.

For a three-bar near a physical side consider only the middle's
two ordinary neighbors lateral to the bar. For each present one
choose a witness of norm two or four relative to the middle;
it cannot belong to or be ordinarily adjacent to the bar. The
**close_three** check exhausts these choices in the half-plane
determined by that side, allowing repeats. It sums the partial
overlap credits at the three centers including all sites beyond
that side, ignoring other exterior penalties. The minima are
\[
\begin{array}{c|c|c}
\text{bar relative to side} & \text{least depth} &\text{minimum total}\\
\hline
\text{parallel}&0,1,2&19,16,13\\
\text{normal}&0,1&17,12
\end{array}
\]
For a parallel bar the lateral neighbors point inward and outward;
the outward one is omitted exactly at depth zero. For a normal
bar both lateral neighbors must be present for that row of the
table to apply. If one is absent, $c=0$, so the parallel bound
19 alone suffices even for the maximum rule. Subtracting nine
gives the claimed reserves without using any donations in these
cases. Remaining bars use ST. This finishes (2).

## 5. Integer weight certificate

Use ST §5's side and corner rule with new data. The base is 512,
the side vector is
\[
 (4864,0,0,0,0,0,1024,800,320,288,512,512),
\]
and the symmetric $12\times12$ corner table is **CORNER** in
the checker. Outside the rectangle the weight is zero. Inside,
use the corner table if both nearest depths are below 12,
the vector indexed by minimum depth if exactly one is below 12,
and base elsewhere. The vector excess is 2176, the corner sum
125170. These disjoint regions give
\[
 \sum_{x\in R} f(x)=512mn+4352(m+n)-3128.
\]
For each group $P$ let $C_P$ be the union of its full individual
footprints and $B_P$ its count of exterior incidences.
The exact certificate is
\[
 \sum_{x\in C_P\cap R}f(x)
 \ \le\ 5888|P|+1280(B_P+g(P)).
\]
The **rectangle** check uses the same 2940 placements as ST §5:
reflect about each axis independently and cap each distance from
a group extreme to a side at 15. All distances below 12 in the
footprint are preserved exactly, and the capping does not change
$B_P$ or any reserve rule. Thus the finite test covers every
$m,n\ge24$. The corners and side vector were found by linear
programming; no solver result is assumed.

Finally, by nonnegativity and coverage, (2) gives
\[
 \sum_{x\in R} f(x)\le 5888M+1280G=512mn+1536G .
\]
This proves (1). The gain comes from genuine local slack at the
physical edges, with no center constraints on the inner side of
any strip.

