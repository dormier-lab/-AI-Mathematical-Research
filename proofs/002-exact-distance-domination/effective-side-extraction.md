# An explicit local radius and effective extraction bounds

**Status: AI-REVIEWED, not formally verified.** The coordinator checked the local forcing radius and arithmetic constants. Supplement to the
[side reduction](segmented-side-finite-transfer.md). This replaces the qualitative
compactness radius by a concrete (nonoptimized) one. The resulting
search bound is effective but enormous, not a practical proposal to
enumerate all cases.

## 1. A clean radius 128 certifies the central radius 60

Use the group-defect set $X$ of the side reduction. A point of a clean
square is in exactly one group footprint, which is a straight-bar
footprint, not a singleton footprint. Assume that the closed
$\ell^\infty$ square of radius 128 about the origin is in the domain
and clean. We use the [bar-footprint rigidity proof, steps 1–4](https://github.com/huyueyang095-lab/-AI-Mathematical-Research/blob/eed788c9df322b4082abc538c33d4be4911768db/proofs/002-exact-distance-domination/bar-footprint-rigidity.md)
only through its bounded local forcing rule.

**Local scope of the rule.** A vertical bar with lower endpoint $b$
has, in coordinates centered at $b$, its other endpoint at $(0,3)$.
The tests in steps 1–3 are $(\pm4,1),(\pm4,2)$, the upper corner
tests $(\pm4,3),(\pm3,4)$ and the test $(0,7)$, together with the
corresponding lower tests obtained by $y\mapsto3-y$. They are all
within sup distance seven. A point of a bar witnessing one of these
tests is within ten of the anchor and the entire witnessing bar
within thirteen. Whenever two such bars are too close (set distance
at most six), the middle of a shortest coordinate-monotone path
between the offending sites lies in both ordinary radius-three
neighborhoods, which are their full footprints. The path stays in
their coordinate box. Thus all the tests, forced points and
separation contradictions of these steps are inside a clean
radius-16 square about the anchor. In particular no appeal to a
tiling of the entire plane is needed for the local rule.

Consequently this bar has the six forced vertical neighbors with
anchor differences
\[
 U=\{\pm(7,-1),\ \pm(-3,7),\ \pm(4,6)\}
\]
or the corresponding reflected set $U'$ from the rigidity proof.
Both sets are closed under negation, and each member of $U$ is within
Manhattan distance two of a *different* member of $U'$. If the rule
is applied also at a forced neighbor, switching the type there
would require a new bar within two of the original bar, by looking
backwards. The same local separation check excludes this. This
consistency argument needs the clean neighborhoods of the two
anchors, not a uniform induction assumption outside the clean square.

**Propagation over the required finite patch.** The origin belongs
to a bar footprint. Rotate and reflect about the origin so this
bar is vertical and its rule is $U$; its lower anchor $b$ satisfies
$\|b\|_\infty\le6$. Write $u=(7,-1)$, $v=(-3,7)$. The ideal bar
pattern has lower anchors $b+\mathbb Zu+\mathbb Zv$: the determinant
is 46 and both generators are in the kernel of $x+7y\bmod46$.
Its footprints tile the plane by the standard 46-residue check.

Every ideal bar whose footprint meets the central radius-60 square
has lower anchor $y$ with $\|y\|_\infty\le66$. For
$\delta=y-b=iu+jv$, $\|\delta\|_\infty\le72$, so
\[
 i=(7\delta_1+3\delta_2)/46,\qquad
 j=(\delta_1+7\delta_2)/46,\qquad |i|\le15,\quad |j|\le12 .
\]
These integer bounds follow by rounding down $720/46$ and $576/46$.
Travel first by $i$ signed $u$ steps and then by $j$ signed $v$ steps.
The intermediate turning point has sup norm at most $6+7\cdot15=111$,
and each of the two straight segments stays in the same radius-111
square by convexity. Every anchor on the path is therefore eligible
for the local rule since $111+16<128$. Induction forces all the
desired bars with the same type.

All ideal centers in the central square are thus present. An additional
selected point there would itself belong to a second group footprint
(or to a singleton footprint) at a site already covered by its ideal
bar. If it belonged to that very bar it would already be an ideal
center. Hence no additional point is possible. This proves agreement
on the entire radius-60 square. Consecutive such squares overlap in
at least $46\times46$ sites, determining the same periodic indicator.

## 2. Numerical constants in the clipping loss

Assume $E(D)\le20n$, so $|X|\le880n$. Throughout this part take
$w\ge140$ and $n\ge2w+20$. Use the coordinates, central side
intervals and notation of the side reduction. For any common range
of allowable widths,
\[
 \sum_w b_w\le4\cdot257^2|X|\le C n,\qquad C=232492480 .
\]
A flux arc has Manhattan length at most five, and the total outgoing
arc weight per site is at most 39. In a straight cut the ten source
depths $w-5,\ldots,w+4$ suffice. A crossing source's tangential
coordinate lies between $w-5$ and $n-1-w+5$, inclusive; removing
the central interval $[w+6,n-1-w-6]$ leaves at most 22 columns.
For a corner crossing it suffices to assign it to any side whose
threshold is crossed; double counting absolute weights is harmless.
Thus the corner loss is at most $4\cdot22\cdot10\cdot39=34320$.
With $b=b_w$ and at most $b+4$ good runs, after full 46-column
cancellation the remaining straight sources cost at most
$390(b+45(b+4))$. Consequently
\[
  23|D\cap Q|-2|Q|\ \ge\ -17940b-104520.
\]

For the initially unsplit periods of total length $P_*$ the uncharged
area $R_*$ and missing length satisfy
\[
 4n-P_*\le8w+228+46b,\qquad
 R_*\le4w^2+228w+46wb .
\]
Combining the just-proved interior estimate with $2R_*$, the sealing
cost $138w(b+4)$ and $5(4n-P_*)$ yields
\[
 \begin{aligned}
 \sum_i p_i(s_i-5)
 &\le E(D)-20n+
    8w^2+1048w+105660+(230w+18170)b\\
 &\le E(D)-20n+21w^2+360wb,                         \tag{A}
 \end{aligned}
\]
where the last line uses $w\ge140$. This bound is valid also when
there are no usable blocks, interpreting their sum as zero.

## 3. A finite search domain for a prescribed saving

Take $0<\varepsilon\le20$ and suppose $E(D)\le(20-\varepsilon)n$.
Choose any $W\ge140$ satisfying
\[
       \sum_{w=140}^W\frac1w \ge 2880 C/\varepsilon .
\]
Take $n\ge\max(2W+20,168W^2/\varepsilon)$. Harmonic averaging selects
$140\le w\le W$ for which $360wb_w\le\varepsilon n/8$. The other
error in (A) is at most $\varepsilon n/8$. Now let
$H=46\lceil2208W/(46\varepsilon)\rceil$ and split each period into
successive pieces of length $H$ and a possible shorter multiple of
46. The extra seam cost in (A) is bounded by
$138W P_*/H\le552Wn/H\le\varepsilon n/4$. Thus
\[
                 \sum_i p_i(s_i-5)\le-\varepsilon n/2 .
\]
This implies there is a nonempty piece, and because $P_*\le4n$
one of the pieces satisfies $s_i\le5-\varepsilon/8$ with
$w\le W$ and $p_i\le H$. Hence for a fixed positive saving the
extraction has an explicit finite domain. This is not a uniform
finite test of equality as $\varepsilon\downarrow0$.

