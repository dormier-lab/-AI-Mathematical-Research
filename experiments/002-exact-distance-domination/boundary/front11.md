# Arbitrary period-11 outer subcovers cannot give a width-17 improvement

**Status: AI-REVIEWED, not formally verified.** This is a conditional, computer-assisted
obstruction. Only two outer target lines have a period-11 hypothesis.
There is no claim for arbitrary return depth or for general fronts.
The construction search that led to this family was part of the
[first/last window study](first_last.md). The use of a residual
covering dual is adapted from the project's earlier mixed period-13
fixed-tail test (FRONT13); the profile enumeration, dual library and
bounds below concern period 11.

## 1. Statement

Use normal depth $x\ge0$ and tangent $y\in\mathbb Z$. Let
$T=\{(0,0)\}\cup\{(u,v):|u|+|v|=3\}$. Each selected center $c$
serves $c+T$. Suppose $D$ is a cover of this half-plane, periodic
in $y$ with period $p=46m$, and agrees at every depth $x\ge w$,
$0\le w\le17$, with one of the standard tails
\[
  ax+(8-a)y\pmod{46}\in S=\{0,7,14,21\},\qquad a\in\{1,7\},
\]
allowing translations and reflections. These are the bulk patterns
used in this project, from
[Das, Das and Sadhukhan, §4](https://arxiv.org/html/2607.29648v2#S4).
Let $K_w$ count selected centers at $0\le x<w$ in one period.

**Outer-subcover hypothesis.** The first five center rows of $D$
contain the repetition every 11 columns of a pattern
$Q\subseteq\{0,\ldots,4\}\times\mathbb Z/11\mathbb Z$ which on
its own covers **all** targets of depths 0 and 1. All other centers,
including additional centers at depths 0 through 4, are unrestricted
up to the prescribed tail. In particular this covers every case
where the first five rows themselves are 11-periodic: no deeper
center can serve those two target rows.

With $\delta_1=6286/10000$ and $\delta_7=16286/10000$, we obtain
\[
 \boxed{\quad K_w\ge(4w+10)m+\left\lceil\frac{\delta_a m}{11}\right\rceil .\quad} \tag{1}
\]
For $p=506r$ this is
$K_w\ge(44w+110)r+\lceil\delta_a r\rceil$.
Thus **even equality** in the comparison cost is excluded under
these hypotheses. No other periodicity is required of the transition.
The width restriction is essential to this certificate.

For example, the following front, called C here, suggested the test:

| Depth | Columns modulo 11 |
|---:|:---|
|0|5,6|
|1|none|
|2|0|
|3|0,4,7|
|4|0|

It covers the first four target rows and leaves holes $4,7$ in
each of rows 4 and 5, by the offsets $T$. Its five-row count $7/11$
per column is less than $(4\cdot5+10)/46=30/46$. This initial
saving is not evidence that a replacement can reach the bulk:
(1) applies to any cover containing this front that returns by
depth 17, even with arbitrary additional centers.

## 2. Normalization and reduction to width 17

Reversing the tangent is allowed. Negating the residue is absorbed
by phase since $21-S=S$. We can therefore use coefficients $a$
and $8-a$ as displayed, with arbitrary additive phase. Since the
tangential coefficient is a unit modulo 46, we can normalize the
tail phase by one congruence on the tangential translation modulo
46. Independently we may prescribe the translation of $Q$ modulo
11, by the Chinese remainder theorem. We never identify two fronts
by reflection in the enumeration: if the tangent had to be reversed,
its reversed front is among those checked.

Write $P=506=46\cdot11$. Work first with a period $Pr$, $r\ge1$.
For general $p=46m$, repeat to the common period
$\operatorname{lcm}(p,506)$. This is allowed because the subcover
hypothesis is on the unfolded half-plane. Every row of the pure
tail has $4p/46$ centers in a $p$-period. Therefore
\[
          K_{17}=K_w+4(17-w)p/46 .
\]
It suffices to prove $K_{17}\ge(858+\delta_a)r$ when the period
is $Pr$. Scaling back by the repetition factor and then using
integrality gives (1).

## 3. The dual test and why no transition is missed

An array $\lambda(x,y)$ is a nonnegative integer charge on targets
at depths 0 through 19, periodic with period $P$ in $y$, and zero
elsewhere. It vanishes on all targets served by the fixed centers
at depth at least 17, and satisfies
\[
          \sum_{t\in c+T}\lambda(t)\le 10000               \tag{2}
\]
for **every** possible additional center $c$ at depths 0 through
16. The checker verifies the exact sums by charging each target's
weight back to all its possible centers. This uses all 13 offsets,
including self-coverage. There is no optimality assumption about a
floating-point solution.

Suppose we know $k$ centers per 11 columns in the required subcover.
Delete charges on every target served by any of these centers.
If the remaining weight in one $P$-block is $Z$, then
\[
         K_{17}\ \ge\ (46k+Z/10000)r.                       \tag{3}
\]
Indeed exactly $46kr$ distinct centers of the subcover have already
been counted. Every remaining positive-weight target needs an
additional center, and (2) bounds the total paid by each such
center. Summing over the **entire actual period** counts seam
incidences correctly: (2) is periodic and no requirement is made
that the extra centers repeat in smaller blocks.

### Large subcovers

For $k\ge9$ only price targets at depth at least eight. They cannot
be reached by any center of the subcover. The two deep arrays have
period 46 and totals 414471 and 424721 in that period for $a=1,7$
respectively. Repeating 11 times gives
\[
  46\cdot9+11\cdot414471/10000=869.9181,\qquad
  46\cdot9+11\cdot424721/10000=881.1931,
\]
more than sufficient. This part actually works with any nine
centers per 11 columns **on average** in the first five rows, with
no periodic subcover assumption, when counting a full period.

### Small subcovers: classify only the first two target rows

Delete redundant orbits from the subcover to obtain an
inclusion-minimal one. If it has at least nine centers, the preceding
case applies. Otherwise it occurs in the following enumeration.

Each possible center in the first five rows modulo 11 has a 22-bit
hit mask on target rows 0 and 1, and six 11-bit masks for its hits
on target rows 2 through 7. These are the genuine projected offsets;
11 exceeds the footprint diameter. A center hits at most five of
the 22 targets. Choose the first still uncovered target and branch
on each compatible center hitting it, forbidding earlier alternatives
in that branch. For any eventual minimal cover, there is a first
remaining member hitting that target. Taking that branch never
forbids another required member. Prune when the number of missing
targets exceeds five times the number of remaining slots up to
eight. On complete coverage, retain exactly those selections for
which each center has at least one uniquely hit target, testing this
by the mask of multiply hit targets. No omitted insertion after
coverage can be part of a minimal cover, and omitted extra centers
of the actual $D$ are still allowed in (2).

Encode center $(x,y)$ by bit $11x+y$ in a 55-bit integer. Keep the
minimum integer over simultaneous cyclic translations in the five
rows, without reflection. The enumeration gives:

| Centers | Minimal sets | Up to translation |
|---:|---:|---:|
|5|11|1|
|6|2,024|184|
|7|60,841|5,531|
|8|448,778|40,798|
|Total|511,654|46,514|

### Reuse of the dual arrays

The library has 52 small arrays for $a=1$, and 25 for $a=7$.
All are zero at depths 0 and 1. For each array let $J$ be its total
over $P$ columns; sum its charges in rows $2,\ldots,7$ separately
for each column residue modulo 11. The resulting 66 numbers suffice
to calculate the cost of deleting all hits of the actual small
subcover: charge each hit **target** once, even if several selected
centers serve it. Deeper targets cannot be hit by $Q$. For each of
the 46,514 canonical profiles and each orientation, try the arrays
and all 11 rotations of the profile relative to them. These rotations
are allowed by the independent phase normalization in §2. A seed
used to generate an array need not equal the actual profile:
deleting every hit of the latter from the array always preserves
(2).

For each case, the integer program replay finds an array and a
rotation satisfying
\[
       460000k + J - \text{deleted weight}
       \ \ge\
       \begin{cases}
          8586286 & a=1,\\
          8596286 & a=7.
       \end{cases}
\]
Together with (3), this proves (1).

## 4. A version for long, nonperiodic arcs

Let $I$ be an interval of $\ell$ tangential columns in a half-plane
cover. Assume just within $I$ that the first five center rows
contain the restriction of one such repeated subcover, and all
centers from depth 17 onward match one standard phase. Set
$N=\lfloor(\ell-6)_+/506\rfloor$. Then
\[
 |D\cap(\{0,\ldots,16\}\times I)|\ge(858+\delta_a)N.          \tag{4}
\]
Remove three columns at each end and take $506N$ consecutive
remaining columns as the target interval. Apply the same periodic
charges there, deleting hits of the whole infinite repeated front.
Every positive target has all possible witnesses in $I$, and any
matching tail center that could hit it would have made its price
zero already. The actual extra centers in $I$ still have load at
most 10000 because charges were merely restricted. There are at
least $46kN$ known centers in the original interval, independently
of its starting residue. This proves (4), with no matching required
across the two ends. In particular on disjoint arcs with $o(n)$
endpoints, the resulting discarded length is $o(n)$; this does not
assert that arbitrary near-optimal configurations have such arcs.

## 5. Reproduction

Run **python3 -B -S front11.py** using the
[checker](front11.py) and [compressed data](front11.b64).
Only Python's standard library is needed. The [log](front11.log)
includes a SHA256 digest of the 93,028 witness assignments. With
**--assignments**, each witness row is printed as five integers:
55-bit profile code, orientation $a$, zero-based dual index within
that orientation, positive cyclic shift modulo 11 (including zero),
and scaled lower bound. Apart from the summary lines, this recovers
the whole assignment table without storing a second copy.

The data are a Base64-encoded zlib stream of a JSON list.
A small record stores its orientation, width, scale, solver method,
seed coordinates and integer target weights. To decode, visit
targets lexicographically by depth and then column in a $20\times506$
array, skipping hits of the normalized tail or the repeated seed;
the next stored value applies to each remaining target. All skipped
values are zero. A deep record instead starts at row eight, has 46
columns, and skips only tail hits. Each charge and every column-load
constraint is tested with integers on replay.

For discovery, seed covers were selected from the period-11 search,
then augmented by profiles still missed by the running dual library.
For each seed the covering LP minimizes total fractional additional
centers under all residual target constraints, with variables at
**every** center site of depths 0 through 16. The negative objective
multipliers for the negated covering inequalities were scaled by
10000 and rounded down (with a tiny numerical tolerance); the
resulting array was accepted only after integer load verification.
Redundant arrays were removed while retaining the two displayed
thresholds. [Optional rediscovery](discover_front11.py) uses SciPy
and NumPy to generate arrays on the stored seeds. Supply case
indices, or **--all** for all 79 records; see the [sample run](discover_front11.log).
The discovery environment used Python 3.12.16, NumPy 2.3.5 and
SciPy 1.17.0. Different optimal LP solutions need not have identical
weights. The mathematical certificate is the fixed integer data
and the exhaustive exact check, not the discovery procedure.


See the [independent replay and audit](../../../verification/002-exact-distance-domination/front11-review.md).
