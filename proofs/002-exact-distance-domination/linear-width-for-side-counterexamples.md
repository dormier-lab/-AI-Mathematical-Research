# A linear depth bound for periodic side counterexamples

**Status: AI-REVIEWED, not formally verified.** A separate worker reviewed the doubling, phase consistency and cutting arguments and worked out the sharper optional constant below. This does not exclude any period or prove the sharp lower bound. It restricts the normal width of a counterexample at a fixed period, allowing its tail orientation to change.

A legal half-plane pattern has tangential period $p=46m$ and, after finite depth, agrees with a phase of a standard bar bulk $B$. Write
\[
  \rho=K-4mw
\]
for the surplus of any such strip of width $w$. Padding by a bulk row does not change it. Then:

1. Using the [twelve-column rectangular charge](../../experiments/002-exact-distance-domination/boundary/joint_window.md),
\[
 \rho\ge\left\lceil \frac{121m}{36}\right\rceil .
\]
This holds at **every width and period** but is weaker than $10m$.
2. If a legal side has surplus $\rho<10m$, there is another such side at the **same tangential period**, with surplus at most $\rho$ and depth at most
\[
 268\cdot184\rho+131.
\]
Its tail may be in the other orientation. In particular width linear in $m$ suffices for the search for some improving orientation. This is a much smaller parameter bound than the [unrestricted fixed-period row graph](fixed-period-side-graph.md) gives, but is still large.

## Opposite-side doubling

Choose a fixed normal length $N$ much larger than the support of the given half-plane modifications. Use the given pattern on the left of the $N$-wide infinite strip, and its image under $(x,y)\mapsto(N-1-x,j_0-y)$ on the right, continuing the same bulk centrally. Choose $j_0$ modulo 46 to map the bulk to itself: if its label is $ax+by-t$, then $a(N-1)+bj_0-2t=21\bmod46$ works, since $b$ is a unit. The strip covers because any target near either edge sees only that side's changed data, and all other targets use bulk. Restrict its tangential length to $h$ a multiple of $p$ and fill both end strips of width three. This costs $O(N)$ and preserves coverage of all other targets. The resulting rectangle has
\[
 G_{\rm rect}=23M-2Nh=46\rho\,h/p+O(N).
\]
In the twelve-column bound the rectangle has coefficient $121/36$ on $h$ (the other dimension is fixed), hence $46\rho/p\ge121/36$, proving the first assertion.

## A fully clean cut within bounded depth

Partition centers of the original half-plane into ordinary straight four-point components and singleton groups for all remaining centers. Mark all non-four-group centers and every half-plane target belonging to two or more distinct group footprints. Let $X$ be this marked set, modulo the tangential period. It is finite, as the deep tail is pure. In the doubled rectangle the analogous marked set contains two translated or reflected copies in each period away from the tangential ends, making its cardinality at least $2(h/p)|X|-O_N(1)$. Local determination justifies this comparison: ordinary four-component membership can be tested within distance four of a center, and group multiplicity at a target depends only on centers within three of it and their corresponding groups. Increase $N$ if needed so that the two marked sides are disjoint and all such neighborhoods near either side see its original half-plane data.

For any finite rectangle the group accounting gives $2W=G+3L$ and [finite bar stability](finite-bar-stability.md) gives $L\le3G$. The number of marks defined here is at most $W+L\le8G$. Apply this to the long doubled rectangles and let $h$ tend to infinity. It follows that $|X|\le184\rho$.

Among the first $|X|+1$ disjoint bands of 268 consecutive normal layers, at least one band has no marks anywhere. In its central six rows (starting 131 rows into the band), the radius-128 boxes avoid all group overlap targets and all singleton footprints: such a footprint can reach a box only from a center within three extra rows, still in the band. The [effective local rigidity lemma](effective-side-extraction.md) implies agreement in these rows with a single perfect pattern $B'$. To see that the phase and orientation are consistent along the entire period, compare the radius-60 output boxes at adjacent tangential sites; they have a common $46\times46$ square, which determines any 46-periodic pattern. Let $w'$ be the first of these six rows. By the choice of band,
\[
  w'\le268|X|+131\le268\cdot184\rho+131 .
\]

## Cutting without a surplus penalty

Define a left half-plane by keeping the original centers in $0\le x<w'$ and taking $B'$ at $x\ge w'$. Define a full-cylinder configuration by taking $B'$ at $x<w'$ and keeping the original centers for $x\ge w'$. Both cover: the six rows $w',\ldots,w'+5$ already agree with $B'$. On the half-plane, targets $x<w'+3$ have exactly their original data over all potential witnesses and other targets can use $B'$. In the full cylinder, targets $x<w'+3$ can use $B'$, and other targets are unaffected. The total excess $\rho$ is exactly the sum of the left surplus and the full-cylinder excess $\rho_{\rm wall}$, since both bulks have $4m$ centers per normal row.

The latter excess is nonnegative. Apply the bounded-range [full-plane credit accounting](segmented-side-equivalence.md) to a slab containing the wall, averaging over one complete tangential period. At both cuts the signed flux is zero because each cut lies in a pure tail and the tangential length is a multiple of 46. This argument allows the two tails to differ in phase and orientation; zero flux holds separately for each. The two remaining terms, final credits above three and overlap multiplicities above two, are nonnegative. Therefore $23\rho_{\rm wall}\ge0$, and the left surplus is at most $\rho$. No assertion of a positive wall cost is needed.

## Sharper defect count from three-bars

Use the independently reviewed split stability estimate with ordinary three-bars and four-bars each grouped, and remaining points singleton. Mark the middle of every three-bar, every singleton, and sites covered by at least two group footprints. With $S,N_3$ as in split stability, the group footprint sizes are 13, 37 and 46, so $2W=G+3S+5N_3$. Thus the number of marks is at most $W+S+N_3\le4G$, using $S+N_3\le G$. The same doubled-rectangle argument gives at most $92\rho$ marks per tangential period. A three-bar's entire footprint is within four of its middle, so use 270-row clean bands and choose the first of six central rows at offset 132. Within each radius-128 testing box no three-bar or singleton footprint occurs and all remaining coverage is by exactly one four-bar. The resulting bound is $w'\le270\cdot92\rho+132$. At period 46 any improvement would have $\rho\le9$ and hence one witness exists at width at most 223,692, possibly with changed tail orientation. This is a finite reduction, still far larger than current exact computations.
