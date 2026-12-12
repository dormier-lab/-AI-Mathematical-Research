# Residue flux: sharp boundary costs for parallel bars and phase jumps

**Status: AI-REVIEWED, not formally verified.** The coordinator reviewed the label-by-label conservation, the scope of the partition hypotheses, and the lift from one period to all lengths; an exact replay of the checker matched the log byte for byte. This is a restricted
theorem and a necessary test for mixed repairs. It neither proves that
the unrestricted coefficient 20 is optimal nor improves it.

## Results

Use coordinates $(x,y)$ with $x$ normal to the side and $y$ periodic
of period $p=46q$, $q\ge1$. Equivalently work on the periodic lift to
the integer lattice, using ordinary exact distance three and exemption
of selected sites. A **bar** consists of four consecutive centers, with
anchor the point of least varying coordinate. Write $V$ for bars
parallel to the side (along $y$) and $H$ for bars perpendicular to it
(along $x$). All bar decompositions below are periodic and are
**partitions of the centers**. Their coverage footprints may overlap.

Use the lattice pattern from
[Das, Das and Sadhukhan, §4](https://arxiv.org/html/2607.29648v2#S4).
In our coordinates the anchors have label $t\bmod46$, with
$$
 \ell_V=x+7y,\qquad \ell_H=7x+y.
$$
Tangent reflection takes care of either handedness when only one tail
is prescribed. A pure tail has $q$ anchors and $4q$ centers per normal
layer. In a half-plane $x\ge0$ assume that from some arbitrary finite
depth onwards the pattern is this pure tail. Define
$$
 K=\#\{\text{centers in }0\le x<N\}-4qN
$$
per tangential period, with $N$ sufficiently far inside the pure tail.
This is the **excess** count, not the total number of centers in the
strip. For a width-$w$ repair using $K_{\rm strip}$ centers it equals
$K_{\rm strip}-4qw$ if the original centers beyond width $w$ are
unchanged.

* If the entire half-plane is partitioned into $V$ bars, the exact
  minimum excess is **$12q$**. For $H$ bars it is **$18q$**. There is
  no restriction on the repair depth or arrangement of these bars.
  Neither cost beats the project's $10q$ benchmark.
* For an interface between two pure tails of the same bar orientation
  and handedness, consider any intervening area partitioned into bars
  of that orientation. Put $d=t_R-t_L$ (right minus left). The center
  excess over $4q$ per layer is at least $4qJ(d)$, where the complete
  table of $J$ is in `flux.log`; $J(d)\ge1$ for every nonzero $d$.
  This cost is attained by a direct interface for all jumps except
  the explicitly listed center-overlap cases, for which we do **not**
  claim sharpness in the partition model.
* If the tails have opposite handedness but the same bar orientation,
  the pure-bar interface costs at least $12q$ for $V$ and at least
  $16q$ for $H$.
* Section 5 gives necessary inequalities for mixed bar and non-bar
  repairs; it does not eliminate all such repairs.

## 1. A separate conservation law for each residue

Let $B_V=\{(0,j):0\le j<4\}$ and $B_H=\{(j,0):0\le j<4\}$.
Write $T=\{(0,0)\}\cup\{(u,v):|u|+|v|=3\}$ and $F_A=B_A+T$.
One checks that this 46-point footprint is also the ordinary closed
radius-three neighborhood of the segment. This equality is special
to the bar, not to an individual center. For $V$ the row lengths,
in increasing $y=-3,\ldots,6$, are $1,3,5,7,7,7,7,5,3,1$,
centered at $x=0$; transpose for $H$.

Each $F_A$ contains exactly one point of each $\ell_A$ residue.
This follows by listing these 46 points, as in `flux.py`. Write
$U_A(r)$ for the normal displacement of that point. Thus a bar
anchored at label $t$ covers a unique point of label $r$, at
displacement $U_A(r-t)$ from its anchor layer. The maxima and
maximizers are:
$$
 \max U_V=3\quad\text{at }3,10,17,24;\qquad
 \max U_H=6\quad\text{at }42.
$$

Consider a cut between layers $b-1$ and $b$, deep inside a pure tail.
For each residue $r$ its signed flux, from left to right, is the number
of bars anchored on the left whose label-$r$ point lies on the right,
minus the reverse count. If $U_A(r-t)=h>0$, exactly the $h$ preceding
anchor layers contribute $q$ each, while for $h<0$ exactly $-h$
following layers contribute $-q$ each. Hence
$$
 \Phi_r=qU_A(r-t).
$$
Similarly the center flux from anchors to their four actual centers is
$q c_A$ where $c_V=0,\ c_H=0+1+2+3=6$. The center correction
is necessary for perpendicular bars.

## 2. Lower bound and sharp construction in the half-plane

Write $b$ for the number of anchors in $[0,N)$ minus $qN$. For a
fixed label $r$, count one incidence per bar at its unique label-$r$
point, **not** per center inside that bar. The slab contains $qN$
sites of that label. Starting with $qN+b$ anchor incidences, subtract
the signed flux through the right cut and any loss $L_r\ge0$ through
the physical boundary at zero. There are no negative anchors. Since
all sites are covered, even allowing multiple coverage,
$$
 qN\le qN+b-qU_A(r-t)-L_r.
$$
Thus $b\ge q\max U_A$ and
$K=4b-qc_A\ge q(4\max U_A-c_A)$, giving 12 and 18 respectively.

For equality, retain all anchors with $x\ge0$ and move each anchor
with $-\max U_A\le x<0$ to $(0,y)$ without rotating its bar. Discard
anchors farther left, which could not reach the half-plane. For any
target with $x\ge0$ its ordinary distance to a moved segment does not
increase. The footprint identity in §1 therefore proves exact-distance
coverage.

The moved bars do not share any center. In case $V$ a collision on
$x=0$ would demand a nonzero anchor-layer difference of magnitude at
most 3 congruent to $7k$ with $|k|\le3$, impossible modulo 46.
At equal original layer, distinct anchors have tangential distance
at least 46 in the lift. In case $H$ an intersecting pair involving
a moved bar would require equal tangential coordinate and original
anchor layers in $[-6,3]$ congruent modulo 46, hence identical anchors.
The unchanged bars were already disjoint. Exactly $q\max U_A$
additional anchors are retained, attaining the bound.

## 3. A phase interface, including sharp cases

Now take a full cylinder with pure tails at both ends. Measure $K$
in any normal slab of length $N$ with cuts deep inside the two tails,
subtracting $4qN$ as before. Let $b$ be the number of anchors in the
slab minus $qN$. If both tails are of orientation $A$ and the same
handedness, then the center fluxes cancel, so $K=4b$. Counting
label-$r$ points gives
$$
 qN\le qN+b+qU_A(r-t_L)-qU_A(r-t_R).
$$
Consequently, with $d=t_R-t_L$ and $z=r-t_R$,
$$
 K\ge4qJ_A(d),\qquad
 J_A(d)=\max_z\{U_A(z)-U_A(z+d)\}.
$$
The order of subtraction matters. If this maximum is zero, summing
over $z$ forces equality everywhere, i.e. $d$ is a period of $U_A$.
No nonzero period preserves the unique maximizer for $H$. For $V$,
the order of such a period must divide both 46 and the four-element
maximizer count, so its only possible nontrivial value is 2. The
shift by 23 does not preserve the maximizers ($3+23=26$ is absent).
Thus every nontrivial jump costs a strictly positive linear amount,
independent of interface width or shape.

**Matching construction.** Keep left-pattern anchors with $x<0$ and
right-pattern anchors with $x\ge-h$, where $h=J_A(d)$. For every
point of label $r$ the left anchor in its original tiling exists
exactly when its layer $x$ satisfies $x<U_A(r-t_L)$. Its original
right anchor exists when $x\ge U_A(r-t_R)-h$. These two ranges
cover all integers, by the definition of $h$. The two families
together have $qh$ extra anchors. If their centers are disjoint,
the lower bound is attained.

For completeness, here are all exceptions to disjointness. A shared
center would imply $d=7k\bmod46$ for some $-3\le k\le3$, since
the label increases by 7 along either bar. For $V$, both anchors must
have the same $x$ layer in $[-h,-1]$, and their signed tangential
separation in the lift must be $k$. Each of these $qh$ pairs shares
$4-|k|$ sites. For $H$, two anchors must have the same $y$ and the
right anchor must be $k$ layers to the right of the left anchor.
There are $q\max(0,h+k)$ such pairs. The families are separately
center-disjoint. The following table therefore gives the actual
excess of their **union**, not a lower bound for arbitrary repairs:

| orientation | $d$ | number of shared centers divided by $q$ | union excess $K/q$ |
|---|---|---|---|
| $V$ | 7,14,21,25,32,39 | 12,8,4,3,6,9 | 4,8,12,9,6,3 |
| $H$ | 7,14,21 | 21,14,7 | 3,6,9 |

Any entry with a shared center is outside the stated decomposition
of the construction into original, center-disjoint bars. The
unrestricted construction is valid, but the pure-bar lower bound
must not be applied to this overlapping list.

## 4. Opposite handedness

Choose the label $\ell_A=\alpha x+\beta y$ of the right tail.
Suppose left anchors instead satisfy $\alpha x-\beta y=t_L$
modulo 46. Their label at layer $x$ is $2\alpha x-t_L$. In the left
tail the flux $\Phi_r$ is independent of the cut: each layer contains
exactly $q$ anchors, each contributing one label-$r$ point, and
exactly $q$ such targets covered once. Moving the cut by one thus
changes the flux by zero.

Average this constant over 23 consecutive cut locations in a pure
copy of that tail. Each anchor displacement contributes its signed
length when summing over cuts, counting one period of layers (or,
equivalently, on the lifted line, grouping by layer modulo 23). For
a direct check, an anchor at displacement $h$ from its target in
the positive direction contributes $+1$ at $h$ cuts, and a negative
displacement similarly gives $-1$ at $-h$ cuts. Here the displacement
is always the target coordinate minus the anchor coordinate. Since
$\alpha$ is a unit modulo 23, $r+t_L-2\alpha x$ runs through all
23 residues of the parity of $r+t_L$. Thus
$$
 \Phi_r/q=\frac1{23}\sum_{z\equiv r+t_L\bmod2}U_A(z).
$$
The two parity means are $0,0$ for $V$ and $2,1$ (even, odd) for
$H$, by the same table. Subtract this left flux from the right one
as in §3. Maximizing gives $K\ge12q$ for $V$; for $H$ it gives
$K\ge16q$ when $t_L+t_R$ is even and $K\ge20q$ when it is odd.

## 5. Necessary inequalities for mixed repairs

In the half-plane, allow a partition into bars of the tail orientation,
$M$ other-orientation bars and $s$ individual centers per period.
Count all exceptions in the slab; only the pure tail continues beyond
it. This applies also to arbitrary exceptional centers by taking them
as individuals. If $b$ is now the number of **all bars** minus $qN$,
then $K=4b+s-qc_A$.

For a set $R$ of residues relative to the tail phase, write $m=|R|$,
$u=\sum_{r\in R}U_A(r)$. Let $v$ and $l$ be the maximum numbers of
these residues, **with multiplicity of sites**, in any translated
wrong-orientation footprint and any translated single-center set
$T$, respectively. Both maxima require only 46 shifts. Summing
the incidence inequalities over $R$ gives
$$
 mb+(v-m)M+l s\ \ge\ qu.
$$
This drops only nonnegative boundary losses or overcoverage. The
following exact table and its consequences are checked by `flux.py`:

| tail | $R$ | $u$ | $v$ | $l$ | consequence |
|---|---|---:|---:|---:|---|
| $V$ | 3,10,17,24 | 12 | 6 | 2 | $K\ge12q-2M-s$ |
| $V$ | 3,17,24 | 9 | 4 | 2 | $3K\ge36q-4M-5s$ |
| $H$ | 42 | 6 | 2 | 1 | $K\ge18q-4M-3s$ |
| $H$ | 36,42 | 11 | 3 | 2 | $K\ge16q-2M-3s$ |

In particular a mixed **bar-only** improvement $K<10q$ would
require $M>3q/2$ in a $V$ tail and $M>3q$ in an $H$ tail. With
no wrong-orientation bars, either tail requires $s>2q$. These are
necessary, not sufficient, and they do not prove a general bound of
$10q$. A separated interface between two pure same-orientation
regions cannot by itself create a negative cost under the hypotheses
of §§3–4. A boundary and an interface sharing the same modified
sites cannot simply be counted twice.

## Reproduction

```sh
python -I -S -B flux.py > replay.log
cmp replay.log flux.log
```

Python 3 with assertions enabled suffices. The integer checker builds
the two footprints from scratch, verifies all residue tables,
reconstructs the clamp and all 46 directed jump examples for both
orientations at period 46, and checks their center overlaps. The
counting argument, not a check of one finite width, covers arbitrary
$q$ and all finite transition widths. The lattice is prior work;
the separate residue-flux accounting is the method explored here.

