# Positive cost of an arbitrary periodic interface

**Status: UNVERIFIED candidate.** The coordinator replayed the finite checker byte for byte; the mathematical localization and coverage argument have not received complete independent review. This candidate uses the
project's earlier credit argument and a small exact-cover computation.
The intermediate centers in the first two bounds are **unrestricted**.
The statement concerns an interface with two prescribed pure tails,
not an arbitrary free boundary.

## 1. Statement

Let $p=46q$, $q\ge1$. On $\mathbb Z^2$ take a dominating set
periodic in the $y$ direction with period $p$, at **exact** Manhattan
distance three, with the selected sites exempt. Outside a finite slab
in the normal coordinate $x$ suppose that on each end the set agrees
with a pure four-bar lattice. Such a lattice has a type given by

* $A=V$ (four consecutive centers along $y$) or $H$ (along $x$);
* a sign $\epsilon=\pm1$ and an anchor residue $t\bmod46$.

For $V$ the anchors satisfy $x+7\epsilon y=t\bmod46$; for $H$ they
satisfy $7x+\epsilon y=t\bmod46$. The anchor is the first point
in increasing coordinate order along each bar. This is the pattern
of [Das, Das and Sadhukhan, §4](https://arxiv.org/html/2607.29648v2#S4)
up to isometry. Each normal layer has $q$ anchors and $4q$ centers
per period in a pure tail. Define
$$
 K=\sum_{i\in\mathbb Z}\left(\#\{0\le j<p:(i,j)\text{ selected}\}-4q\right).
$$
Only finitely many terms are nonzero.

| Tails | Arbitrary centers in between | Extra assumption: partition into four-bars |
|---|---:|---:|
| Different lattice types $(A,\epsilon,t)$ | $K\ge\lceil p/621\rceil$ | $K\ge\lceil 2p/299\rceil$ |
| Different orientations $A$ | $K\ge\lceil p/529\rceil$ | $K\ge\lceil 2p/207\rceil$ |

The bar-only column permits mixing orientations, with a periodic
partition of the **centers**, not necessarily disjoint footprints.
It does not replace the much stronger residue bound of `FLUX.md`
when every bar has the same orientation. In particular these positive
bounds do not show that an interface must offset any possible savings
from an adjacent boundary. A wall overlapping a boundary repair
must not be charged as a separate pure-tail interface.

## 2. A local propagation certificate

Write $F_A$ for the 46-site footprint of a bar, the union of the
center plus distance-three sets of its four members. These footprints
also equal their ordinary radius-three neighborhoods. A family of
translated footprints is **exact in a strip** if every point of the
strip lies in precisely one footprint; impose no condition outside.
The following local assertions are checked by `wall.py`:

1. Exactness for every $x$ on $|y-y_0|\le4$ forces the orientation
   of all tiles meeting the line $y=y_0$ to be the same.
2. Exactness for every $x$ on $|y-y_0|\le6$ forces all tiles meeting
   that line to have anchors in one common lattice, of one type,
   including the same sign and phase.

Here is why the finite test suffices. Normalize the central tile
to $F_A$ at anchor zero. Enumerate every row $j$ of this footprint
(ten choices for $V$, seven for $H$). The row section is an interval.
Write $L,R$ for the two sites immediately to its left and right.
For $(r,c)=(4,9)$ or $(6,3)$ form the patch
$$
 E=\{z:d_1(z,F_A)\le c,\ |z_y-j|\le r\}.
$$
Any other tile covering a point of $U=E\setminus F_A$ must have an
anchor $z-f$ for $z\in U$, $f\in F_B$, $B=V,H$. Enumerate them all,
rejecting a tile only when its patch trace hits the central tile.
For each ordered pair of prospective tiles through $L,R$, reject
intersecting traces, then ask whether the rest of $U$ is exactly
covered by other traces. No tile can cover both contacts: its row
would intersect the central interval. To solve exact cover, pick an
uncovered site with the fewest viable traces and try every trace
through it contained in the remaining set. Removing that trace gives
a strictly smaller instance. Identical traces are interchangeable
after fixing the two contact identities. Memoization changes no
answer. A true strip configuration always gives such a patch cover.

For $r=4$ every surviving pair has the same orientation as the
central tile. For $r=6$ there are precisely two surviving ordered
pairs at every row. They are exactly the pairs from the two
standard lattice signs through the central anchor, generated
independently by testing the anchor congruence in §1. The row
intervals partition the full line, so the first assertion propagates.
For the second assertion, each pair of consecutive row tiles uniquely
determines the sign: if their anchor difference $(u,v)$ satisfied
both signs, $2\alpha u=0\bmod46$ with $\alpha=1$ or $7$, impossible
since $0<|u|<23$ (also checked). Thus the sign cannot change at the
next interval, and its anchor residue also remains fixed. In
particular, standard tails at both ends must match in the indicated
parameters. This finite argument is a strip refinement of the project's
[planar tiling rigidity](../../../../../proofs/002-exact-distance-domination/planar-path-rigidity.md);
a classification of full-plane exact tilings alone would not imply it.

## 3. Accounting on a cylinder with two ends

In all sums take one $y$ period and a normal slab whose two cuts lie
well inside the pure tails, for example 30 layers beyond all
exceptions. Put $N=$ number of sites and $M=$ number of centers in
this finite portion, so $23K=23M-2N$. Use the definitions, local
table, and redistribution of the project's
[component argument](../../../../../proofs/002-exact-distance-domination/exact-density-independent-rederivation.md),
which rederives the earlier result of
[Talia, Diderot OA:a8559922, item 8](https://projectdiderot.com/papers/a8559922-da64-455a-a817-3430172cea89).
We give the necessary localization details rather than assuming
global equality.

Let $T(u)=\{u\}\cup\{z:d_1(u,z)=3\}$, $m(z)$ the number of these
sets containing $z$, and $h(u)$ the number of sites in $T(u)$ with
$m\ge2$. Let $Q=\sum_z(m(z)-2)_+$. Then
$$
 \sum_z m(z)=13M,\qquad
 \sum_u h(u)=2(13M-N)-Q.
$$
Indeed, the signed flux of the center-to-target incidences at either
cut is zero, both for all incidences and for those restricted to
$m\ge2$. At any pure-tail layer, each of the four positions in
a bar occurs $q$ times as a center. The list of relative overlap
offsets at a given position is the same for every bar since their
footprints tile, and reflection in the bar midpoint interchanges
opposite offsets and reversed positions. Thus in each source layer
the number of incidences for every normal displacement $d$ equals
the number for $-d$; their cut contributions cancel. Counting target
incidences with $m\ge2$ then gives the second identity pointwise.

Use these local redistributions:
* Pool each straight component of length three or four that contains
  a non-bent light center ($h\le2$). A deficient triple receives
  $1/2$ each from its two isolated donors at normal displacement four
  from its midpoint in the perpendicular direction.
* Each remaining light center is bent: two selected ordinary neighbors
  are perpendicular. It requests its deficit from 3 equally from its
  selected ordinary neighbors.
* Divide pooled credit evenly in each pooled component.

By §§2–5 of the component argument the final credits $h'(u)$ are
at least 3. No donation or bent request crosses a cut inside a pure
tail. A bar split by a cut has initial credits $4,2,2,4$ along it
and final credits $3,3,3,3$. For $V$ no bar is split. For $H$ the
three possible nontrivial prefix differences are $1,0,-1$ with $q$
occurrences each, so their sum is zero; the suffixes cancel as well.
Hence redistribution preserves the slab total even if the tails
have different orientations. We have the exact slack identity
$$
 23K=Q+\sum_u(h'(u)-3).
$$

## 4. Localizing the slack

Mark (i) every site of multiplicity at least three, (ii) one center
of each pooled bar with positive total final surplus, and (iii)
each nonpooled center with final credit at least four. A pooled
surplus is integral, including the two half-credit transfers into a
deficient triple. Marks are absent in the pure tails. There are at
most $23K$ marks per tangential period, even counting repetitions.

We claim that any center $u$ with no mark at tangential distance
at most four (at any normal coordinate) belongs to a pooled
four-bar of total credit exactly twelve. The following details are
useful in passing from equality to a quantitative statement.

* A donor to a bent light center has $h\ge6$ by the diagonal row
  of the local table. If it receives at most one request it pays
  at most $3/4$. If it receives at least two, any two requesting
  neighbors are at distance two and hence have $h\ge2$. Each
  then asks at most $1/2$ and the donor pays at most two in total.
  Thus the donor is marked. More generally, if any center has two
  perpendicular selected neighbors, those two neighbors each
  have $h\ge6$; neither is in a straight pooled component and both
  are marked, whether or not a request was made.
* An isolated donor to $k\ge1$ deficient triples has
  $h\ge\max(5,2k)$. The first bound is §4 of the component proof;
  the second follows since the four axial-four displacements have
  pairwise disjoint two-point overlap sets. It retains at least
  $\max(5,2k)-k/2\ge4$ for $1\le k\le4$. A singleton not donating
  also has $h\ge4$ if there is no triple multiplicity in its own
  $T$: at least two distance-two or distance-four witnesses are
  needed to serve its four neighbors and their overlap sets are
  disjoint, of size at least two each.
* A singleton with a selected axial-four witness has $h\ge4$
  **even if** its $T$ contains triple coverage. To see the only
  possibly delicate case, normalize the witness to $(4,0)$ and
  suppose $h\le3$. Its two overlaps are $(2,\pm1)$. The only
  additional witnesses at distance two or four fitting this budget
  are $(0,\pm2),(1,\pm3),(3,\pm1)$. Each uses a different third
  overlap, and none together with $(4,0)$ serves all four neighbors.
  This finite table is checked in `wall.py`. Together with the
  previous bullet, such a singleton is marked regardless of donation.
* At a nonisolated selected point without perpendicular selected
  neighbors there is an opposite pair of unselected ordinary
  neighbors. If $h\le3$ and there is no triple multiplicity in
  its $T$, at most one witness at distance two or four is possible:
  two would give four disjoint overlap sites. The opposite pair
  forces that witness to be an axial distance-two point by the
  local table. The intervening point must be selected. A selected
  point at distance three would contribute two additional disjoint
  overlaps, also impossible. The exclusions at distances two,
  three and four give a straight triple or quadruple exactly as in
  §2 of the component proof. In particular the middle of any
  straight triple with no triple multiplicity in its $T$ has
  $h\ge4$, since its forced axial-two witness would extend it.
* If $u$ is on a pooled triple with no mark, its middle is within
  distance one of $u$ and has no triple multiplicity in its $T$,
  so it has at least four initial credits. The triple has initial
  total at most nine. Its light endpoint has exactly two credits;
  the other endpoint has at most three. By §3 of the component
  proof the two axial-four points perpendicular to the midpoint
  are selected. Each is isolated: every ordinary neighbor of either
  point is at distance four or six from the light endpoint, both
  excluded by (1) of that proof. Both are marked by the singleton
  argument above. Each is within **tangential** distance four of
  $u$, since the endpoint displacement and the perpendicular
  displacement lie on different axes. This is a contradiction.

To finish the claim, if $u$ is nonpooled it is neither an isolated
point, a bent recipient, nor a donor, by the first two bullets and
the absence of nearby marks. Thus $h(u)=3$; its $T$ has no triple
multiplicity. The fourth bullet forces a straight component.
An unpooled quadruple would have both endpoints marked ($h\ge4$
and no donations). An unpooled triple would have its middle marked,
as just proved. All these points are within tangential distance
three. This excludes every nonpooled case. The pooled triple is
already excluded; a pooled quadruple has exactly twelve credits
or would bear a mark. This proves the claim.

Now take a target $z$ with no mark within tangential distance seven.
Each covering center of $z$ lies on a pooled four-bar of total
twelve. The bar's internal overlaps already account for all twelve,
by §3 of the component proof. If two such bars covered $z$, either
$m(z)\ge3$ (a mark) or the new external overlap would increase a
bar's total. Hence $z$ belongs to exactly one such footprint.
No assumption is made about sites outside the mark-free region.

## 5. The resulting cost and the stronger bar-only bound

If a line $y=y_0$ sees no mark within tangential distance $r+7$,
the strip $|y-y_0|\le r$ has exact coverage by the good four-bars.
For different orientations this contradicts §2 with $r=4$; for
different lattice types it contradicts §2 with $r=6$. Thus every
one of the $p$ lines meets the tangential neighborhood of some
mark. One mark accounts for at most $2(r+7)+1$ lines. Consequently
$$
 p\le(2r+15)\cdot23K,
$$
giving the two arbitrary-center bounds.

If the centers are already partitioned into four-bars, use instead
the number $\lambda(z)$ of bar footprints covering $z$. Its excess
satisfies
$$
 2\sum_z(\lambda(z)-1)=23K.
$$
Indeed every bar has 46 footprint sites and four centers, and the
relative normal first moments of these two lists agree after
normalizing by cardinality. The sums of normal offsets are $0,0$
for $V$ and $69,6$ for $H$ (footprint, centers). Thus the two
cut corrections cancel after multiplication by 2 and 23,
respectively, just as in residue counting. In pure tails the
partition agrees with the pure one away from the seam because
those ordinary components are isolated bars. Mark precisely the
sites $\lambda\ge2$. There are at most $23K/2$; a line at tangential
distance more than $r$ from all of them gives a forbidden exact
strip directly. Hence $p\le(2r+1)\cdot23K/2$, as claimed.

## Reproduction and scope

```sh
python -I -S -B wall.py > replay.log
cmp replay.log wall.log
```

The verifier needs only Python 3 and the standard library. The
computation certifies the local contact classification, the
axial-four singleton table and the bar moments. The remaining
accounting is mathematical and uses the cited component proof.
The wall bounds are uniform over its width, however large but finite.
They do not apply directly at a physical boundary lacking one of
the two pure tails.

