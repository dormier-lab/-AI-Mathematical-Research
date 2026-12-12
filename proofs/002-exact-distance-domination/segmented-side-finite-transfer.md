# From a saving in a square to a finite periodic half-plane saving

**Status: AI-REVIEWED, not formally verified.** The coordinator reviewed the segmented extraction and finite-parameter estimates. The full-plane transfer is separately presented in the [main equivalence proof](segmented-side-equivalence.md). This is a reduction, not a proof of
the conjectured coefficient 20. It neither assumes a common phase
throughout the core nor proves the absence of an improving side pattern.
No numerical search result is a premise.

## Statement

Let $Q_n=[0,n-1]^2\cap\mathbb Z^2$. A selected set $D$ covers by the
offset set $K=\{0\}\cup\{z:\|z\|_1=3\}$, so selected points are exempt
and all other witnesses are at exact distance three. Write
$E(D)=23|D|-2n^2$ and let $E_n$ be its minimum for covers of $Q_n$.
Our reference phases are all translates and signed coordinate permutations
of the [Das–Das–Sadhukhan pattern, §4](https://arxiv.org/html/2607.29648v2#S4)
\[
 \{(x,y):x+7y\bmod 46\in\{0,7,14,21\}\}.
\]
Each has coordinate periods 46 and density $2/23$.

A **side pattern** covers the half-plane $d\ge0$, with tangential
coordinate $j\in\mathbb Z$. From depth $w$ onward it equals a reference
phase, for some finite $w\ge3$. The layers $0\le d<w$ are arbitrary
and periodic along $j$ with period $p\in46\mathbb N$. Let $K_0$ be
the number selected there in one period. Write
\[
             s=\frac{23K_0-2wp}{p}.
\]
Thus $s<5$ is equivalent to $K_0<(4w+10)p/46$. Let $\sigma_*$ be the
infimum of $s$ over all these patterns, allowing both orientations.

**Reduction.** If $E_n\le(20-\varepsilon)n$ along an unbounded
subsequence, for fixed $\varepsilon>0$, then there exists a finite
side pattern with $s<5$. More precisely the construction gives
$s\le5-\varepsilon/4+o(1)$ along that subsequence. One can instead
bound both width and period solely in terms of $\varepsilon$, at a
loss in the guaranteed saving. Conversely a side pattern with $s<5$
implies $\limsup E_n/n\le2s+10<20$. In particular
\[
 \liminf E_n/n=20
 \quad\Longleftrightarrow\quad
 \text{no side pattern as defined above has }s<5 .
\]
In the absence of such patterns the result even gives
$E_n\ge20n-O(n/\log n)$. The known width-three masks attain $s=5$
in each orientation and give $E_n\le20n+O(1)$; they may be checked
directly in [frontier.py](../../experiments/002-exact-distance-domination/boundary/deep-replacement/independent/frontier.py). The elementary six-layer collar
transplantation is not assumed to work with multiple phases.

## 1. Two preliminary checks

**Generic collar repair.** This proves the proposed bound with a
slightly smaller constant. Fix the six-layer collar
$A=\{w\le r<w+6\}$, where $r$ is distance to the nearest side.
Assume $B$ is a reference phase and that some feasible finite-square
cover $F$ agrees with $B$ on $A$. Let $t$ be the number of points
removed and $u$ the number added in making $D$ agree with $B$ on
$A$, so $k=t+u$. The changed set has size $|D|-t+u$. Every uncovered
target lies in one of the $t$ deleted 13-site footprints. For each
such target choose a witness in $F$. It cannot be in $A$, for then it
would already be selected in the changed set. Thus adding these
witnesses respects the prescribed collar and produces a feasible set
of size at most $|D|+12t+u\le|D|+12k$. By Part I of the
[collar lemma](six-layer-collar.md), the fixed-core minimum is no larger. This
requires a feasible reference solution on the **same square** with the
**same collar**; it does not authorize an arbitrary phase-changing
transplant.

**Group waste.** Partition $D$ into its ordinary-adjacency components
that are straight bars of exactly four sites, and the remaining $L$
sites as singleton groups. Let $m_g(x)$ count how many groups have
$x$ in the union of their members' full footprints. Define
\[
 W=\sum_{x\in Q_n}(m_g(x)-1)+\sum_{x\notin Q_n}m_g(x).
\]
Outside as well as inside, count each group at most once per site but
different groups separately. Since group areas are 46 and 13,
\[
 W=46\frac{|D|-L}{4}+13L-n^2,\qquad 2W=E(D)+3L.
\]
By [finite bar stability](https://github.com/huyueyang095-lab/-AI-Mathematical-Research/blob/eed788c9df322b4082abc538c33d4be4911768db/proofs/002-exact-distance-domination/finite-bar-stability.md),
$L\le3E(D)$, hence $W\le5E(D)$. Mark as defects the sites in $Q_n$
in a singleton footprint or in at least two group footprints.
Their set $X$ has size at most $13L+W\le44E(D)$. In particular
$|X|=O(n)$ on the sequence under consideration, or for minimizers
using the known upper bound.

## 2. Local phases and a sparse cut

For some **absolute** radius $R\ge60$, if the $\ell^\infty$ ball of
radius $R$ about a site is inside $Q_n$ and avoids $X$, then on its
concentric ball of radius 60 the selected set agrees with a reference
phase. Indeed, otherwise translate larger and larger counterexample
balls to the origin and use a diagonal subsequence of their zero-one
configurations. In the limit each selected point lies in an ordinary
component consisting of four collinear points, and each target lies in
exactly one such group's footprint. These are local assertions: the
four-site component and the absence of further adjacent members are
decided in a bounded neighborhood, and all covering centers of any
target lie within three. Thus the limit is a full-plane tiling by bar
footprints. The [bar-footprint rigidity theorem](https://github.com/huyueyang095-lab/-AI-Mathematical-Research/blob/eed788c9df322b4082abc538c33d4be4911768db/proofs/002-exact-distance-domination/bar-footprint-rigidity.md)
classifies **all** such tilings without a periodicity hypothesis.
The fixed central ball must eventually agree with its limit, a
contradiction. Two adjacent good sites have the same phase on the
plane: their certified balls overlap on a $46\times46$ square,
which determines a 46-periodic indicator.

For $w\in[\lceil n^{1/8}\rceil,\lfloor n^{1/4}\rfloor]$, let
$Q=[w,n-1-w]^2\cap\mathbb Z^2$. On each of its four sides use
inward depth $d$ from the corresponding physical side of $Q_n$ and
tangential coordinate $j$. Consider
\[
         d=w,\qquad w+6\le j\le n-1-w-6 .
\]
Call a column bad if the radius-$R$ ball about this cut site meets
$X$. Let $b_w$ be the total number of bad columns across the four
sides. For large $n$ all these balls are inside the square. For each
side, a defect can mark at most $(2R+1)^2$ pairs $(w,j)$, so
$\sum_w b_w\le4(2R+1)^2|X|=O(n)$. Harmonic averaging gives a width
satisfying
\[
 w b_w\le\frac{\sum_t b_t}{\sum_t 1/t}
          =O(n/\log n),\qquad w^2=O(n^{1/2}).
\]
Here both sums use the displayed range of widths. Set $b=b_w$.
There are at most $m=b+4$ nonempty maximal good runs. Each run has
a single phase, but runs on the same side or on distinct sides need
not have matching phases.

## 3. Clipping the interior without paying for phase changes in it

This is the step needed to avoid an uncontrolled interior loss of
order $n$. Keep the original $D$ in $Q_n$, and write
$\mu(x)=|\{u\in D:x-u\in K\}|$ on the whole lattice. Put
\[
 \eta(x)=\mathbf1_{\{x\notin Q_n\text{ or }\mu(x)\ge2\}},
 \quad h^*(u)=\sum_{z\in K}\eta(u+z),\qquad
 J_Q=\sum_{x\in Q}(\mu(x)-2)_+ .
\]
The following transfer rules are the bounded transfers of the
[component proof, §§2–5](https://github.com/huyueyang095-lab/-AI-Mathematical-Research/blob/eed788c9df322b4082abc538c33d4be4911768db/proofs/002-exact-distance-domination/exact-density-independent-rederivation.md)
with the [finite-boundary checks, §1](https://github.com/huyueyang095-lab/-AI-Mathematical-Research/blob/eed788c9df322b4082abc538c33d4be4911768db/experiments/002-exact-distance-domination/boundary/boundary_lower.md).
We spell out the bookkeeping needed here. Let $T(u,v)$ be the total
sent from selected $u$ to selected $v$, zero otherwise.

* Within every straight ordinary component of length three or four,
  each member sends its original $h^*$ uniformly to the members of
  that component, including itself. Components with no light member
  can also be averaged, since every member already has $h^*\ge3$.
  Four-point components have total at least 12; three-point components
  have total at least nine unless their credits are $(2,4,2)$.
* For every deficient triple, the two isolated donors at normal
  displacement four from its middle each send $1/6$ directly to
  each of the three members. This is equivalent to pooling their
  two half-unit gifts. Each donor has at least five and serves at
  most four triples.
* Outside these components, a point with $h^*\le2$ is bent and
  receives $3-h^*$ equally from its selected ordinary neighbors.
  Each such donor has at least six and pays at most three. These
  donor types do not overlap.

Thus the adjusted credit
$h'(u)=h^*(u)-\sum_v T(u,v)+\sum_v T(v,u)$ is at least three for
every $u\in D$. Transfers have range at most five and total outgoing
amount at most 13 per site. Near a clean cut all components involved
are actual four-point bars. Only their uniform internal pooling occurs
there; in particular this local transfer agrees with that of the
corresponding infinite periodic pattern.

Write $\chi$ for the indicator of $Q$ and set
\[
 A_D(u,z)=\mathbf1_{\{u\in D,\ z\in K\}}(2-\eta(u+z))+T(u,u+z).
\]
The total outgoing weight at each $u$ is at most 39 and all arcs have
range at most five. The exact local accounting identity is
\[
\begin{aligned}
 23|D\cap Q|-2|Q|
   &=\sum_{u\in D\cap Q}(h'(u)-3)+J_Q\\
   &\quad+\sum_{u,z} A_D(u,z)\big(\chi(u)-\chi(u+z)\big).
\end{aligned}                                                    \tag{1}
\]
To see the sign, the incidence part of the last sum equals
$26|D\cap Q|-\sum_{D\cap Q}h^*-\sum_{x\in Q}\mu(x)(2-\eta(x))$.
For $x\in Q$ one has $\mu(x)(2-\eta(x))=2+(\mu(x)-2)_+$.
The transfer part is the total sent out minus that received in $Q$,
canceling the change from $h^*$ to $h'$.

**Cancellation on a clean run.** Index the flux by the tangential
column of the **source** $u$, not by the endpoint of the arc. On the
central parts of the cuts above, each crossing sees just one straight
boundary. For the infinite reference phase $B$ on the run put
\[
 S_z(d)=\sum_{j=J}^{J+45} A_B((d,j),z).
\]
The sum is independent of $J$ by periodicity and independent of $d$
because $B$ has a translational symmetry $(1,q)$ in these coordinates:
the tangential coefficient is a unit modulo 46. The arc rule on the
phase respects this symmetry. It also respects central inversion about
a suitable point, since $21-\{0,7,14,21\}=\{0,7,14,21\}$ and a
translation absorbs the phase. Consequently $S_z=S_{-z}$, by mapping
an entire row of 46 consecutive sources to another such row. For an
arc of normal displacement $z_d$,
\[
 \sum_{d\in\mathbb Z}
 \big(\mathbf1_{d\ge w}-\mathbf1_{d+z_d\ge w}\big)=-z_d .
\]
All nonzero terms are within five rows of the cut. For each full
46-column block of a good run the true source weights equal the
phase weights: the radius-60 agreement includes all incident
footprints, all centers used in their multiplicities, and their
ordinary bar components. Therefore that block's flux equals
$-\sum_z z_d S_z=0$.

At most $b+45m$ source columns remain on the central parts of the
cuts, with at most ten contributing depths and outgoing weight at
most 39 per source. The unused corner neighborhoods of the cuts
contribute $O(1)$, since an unaccounted crossing must have both
coordinates within a bounded distance of a corner of $Q$. This also
absorbs arcs crossing two sides at once. The first two terms of (1)
are nonnegative. It follows that
\[
               23|D\cap Q|-2|Q|\ge-O(b+1).                    \tag{2}
\]
No hypotheses on the phases, defects, or domain walls deep inside
$Q$ are used in (2).

## 4. Extracting and sealing a periodic side

From each good run take a contiguous block of length
$p_i=46\lfloor\text{length}/46\rfloor$, omitting zero lengths.
Use the block of columns in the physical exterior strip $0\le d<w$
as a rectangle $F_i$. These rectangles are disjoint. Let $P_*=\sum_i p_i$.
Then
\[
 4(n-2w-12)-b-45m\le P_*\le4n,\qquad
 R_*:=n^2-|Q|-wP_*\le4w^2+48w+wb+45wm.                         \tag{3}
\]
In particular $P_*=4n-o(n)$ and $R_*=O(w^2+w(b+1))$.

Copy the centers of $D\cap F_i$ periodically in the tangential
direction. At $d\ge w$ use the run's reference phase, continuing it
over the whole half-plane at those depths. This agrees with the
original pattern on the needed part of the cut because every column
of the block has agreement through depths $w,\ldots,w+5$. The chosen
period is a multiple of 46. In the first and last three columns of
each repeated block select every site of depth below $w$. The number
of centers per period in the free layers now satisfies
\[
                  K_i\le|D\cap F_i|+6w .
\]
This covers the half-plane:

* At $d\ge w+3$ all reference witnesses are retained.
* At $d\le w+2$ and at least three columns from either end of the
  block, an original witness remains in that block. It is either
  copied from the free strip or is a reference center in depths
  $w,\ldots,w+5$.
* In the seam columns the free sites are selected. For the remaining
  seam targets of depths $w,w+1,w+2$, the center in the same column
  at depth $d-3$ is selected and is at exact distance three, since
  $w\ge3$.

There is no need to glue differently phased cores to one another:
each good block is used for a **separate** half-plane candidate.
The free-strips complement in the original square has at most $R_*$
unaccounted sites and has excess at least $-2R_*$. Combining (2)–(3),
\[
 \begin{aligned}
 \sum_i(23K_i-2wp_i)
   &\le E(D)+O(b+1)+2R_*+138wm\\
   &\le E(D)+O(w^2+w(b+1))=E(D)+O(n/\log n).
 \end{aligned}                                                \tag{4}
\]
Taking the length-weighted average proves the claimed extraction,
including the stated error. If every side pattern costs at least
five per column, (4) gives the claimed asymptotic lower bound.

**Optional uniform parameters.** The width above grows with $n$, but
one sufficiently large finite $n$ already gives a finite witness.
Alternatively fix $w_0>R+10$ and average over $w_0\le w\le W$ for large
$n$. Then $wb\le Cn/\sum_{t=w_0}^{W}1/t$ for an absolute constant $C$.
The sum of the error in (4) and $5(4n-P_*)$ is at most
$C'(W^2+W)+C''n/\sum_{t=w_0}^{W}1/t$. First choose $W$ depending only
on $\varepsilon$ so that the second term is at most $\varepsilon n/8$,
then take $n$ large enough for the first term to be at most
$\varepsilon n/8$. Split each nonempty block into multiples of 46 of
length at most $H$, where $H$ is a multiple of 46 at least
$2208W/\varepsilon$. Using consecutive pieces of length $H$ and a
possible final shorter multiple adds at most $P_*/H$ new seams,
costing at most $138W P_*/H\le\varepsilon n/4$ in (4). Thus some
piece has $s\le5-\varepsilon/8$, $w\le W$ and $p\le H$. The constants
here need not be practical; the compactness radius is existential.

## 5. Converse and what remains

Given a finite side candidate with $s<5$, choose a common bulk on
the square with this orientation at one side. The opposite side can
use the same pattern after central inversion and tangential translation.
On the two remaining sides use the known width-three constructions
of cost five. All phase adjustments are possible by translating the
tangential coordinate. Trim fixed corner neighborhoods and fill them
as needed at $O_{w,p}(1)$ cost; for instance take the union of all
four side prescriptions and select every vertex within $w+5$ of
two sides. Any target farther from the corners sees at most one
modified side in its potential witnesses, so the bulk or that
half-plane check applies. Filling entire corners is allowed here
because the resulting square is **unrestricted**.

Counting complete runs of 46 shows the unchanged bulk has
$2n^2/23+O(1)$ centers. Substituting each side strip changes the
excess by its slope times $n$ up to $O_{w,p}(1)$, proving
$E_n\le(2s+10)n+O_{w,p}(1)$. This proves the converse. More generally
(4) yields $\liminf E_n/n\ge4\sigma_*$; the finite lower bound and
the converse prevent $\sigma_*=-\infty$.

The outstanding step is to prove $s\ge5$ at **every finite width and
tangential period**, or to exhibit one strict violation. Exhaustive
results for any bounded list of widths do not close this gap. This
reduction uses the proposed group waste and collar-repair ideas of
the project lead, the project coordinator's harmonic selection of a
cut, and the stated earlier component, stability and rigidity results.

