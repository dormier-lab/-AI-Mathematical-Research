# Requiring deeper targets after the initial cut: coefficient 11

**Status: AI-REVIEWED, not formally verified.** This is an unconditional
finite-rectangle estimate, not the conjectured sharp coefficient 20.
It strengthens the numerical bound of [DONOR.md](DONOR.md) with
the **same** donor rule; do not add the two estimates.

A GPT-6.3 Astra subagent (persistent reasoning) developed the staged certificate. A separate GPT-6.3 Astra subagent [reviewed the proof](../../../../verification/002-exact-distance-domination/REVIEW-DONOR-DEEP.md) and wrote an [independent 24-column checker](../../../../verification/002-exact-distance-domination/check-donor-deep.cpp). The coordinator reran both checkers and independently matched the terminal deficit and the two cached-room moments.

For an exact-distance-three dominating set of $M$ centers on any
$m\times n$ rectangle with $m,n\ge28$, define $G=23M-2mn$ and
$F_\ell=(64\ell-3124)_+$. Then
$$
      48G\ge136(m+n)-391/4+2F_m+2F_n . \tag{1}
$$
In particular
$$
     E_n\ge11n-\frac{50375}{192},\qquad
     \liminf_{n\to\infty} E_n/n\ge 11 .
$$
For an arbitrary finite-width half-plane repair of period $46m$
meeting either orientation of standard tail, this implies
$K-4wm\ge\lceil11m/2\rceil$ by the half-turn construction of
DONOR §5. In particular this still gives six, not ten, at period 46.

## 1. Static bills, independent of the later choice of cut

Use the EC identity and retention rule of [EC-LIFT.md](EC-LIFT.md)
as strengthened in DONOR §1. The paid right margin is unchanged:
on a side of length $\ell$ demand columns with margin 21 at both
ends, numbering these $0,\ldots,L-1$, $L=(\ell-42)_+$, and pay for
columns $0,\ldots,L+8$. If $L=0$ skip the side.

Let $U$ include every whole group with a hit in a demanded column
at any of depths $0,\ldots,7$. A three- or four-bar must be a whole
straight ordinary component. All other centers form singleton
groups. Each group in $U$ has anchor depth $d\le10$ and all its
centers have depths at most 13, with tangent margins at least 15.
Its physical hits have depths at most 16 and tangent margins at
least 12. Thus the opposite edge is at depth at least 14 from
the centers and at least 11 from the physical hits. Every
straight-edge weight remains correct: where the opposite side
can matter, both depths are at least ten, with weight 16.
No footprint reaches a corner table. The side families of groups
are disjoint since $13+1+13<28$ and $13<15$. Repeated-site
allowances in their possibly intersecting physical regions are
combined by the superadditivity check of DONOR §2.

Define the assigned column of a group as follows:

* If $d\le7$, use the greatest tangent of any hit at depth
  $0,\ldots,4$, using the **full** footprint before restricting
  tangents. This set is nonempty because a center at depth $d$
  can hit one of these rows.
* If $8\le d\le10$, use the anchor tangent.

For each subfamily $A\subseteq U$, charge each base fee plus
current donor bonus at its assigned column, and repeated
physical hits at their own columns through depth 16. As before,
a fee assigned outside the paid interval need not be paid. These
are fixed monotone bills $c_y(A)$; they do not depend on witness
order or on the cut. In particular the sum of the four full
paid bills is bounded by the right side of EC-LIFT (2).

## 2. Staging the coverage test

Use the last maximum of $S_t=\sum_{y<t}c_y(U)-64t$,
$0\le t\le L+9$, exactly as in DONOR §4. If its index $k$ is
at least $L$ the side already pays $64L$. Otherwise reindex the
suffix from zero. Follow true witnesses for $q=L-k$ columns.
Their subfamily prefixes through the whole remaining right margin
satisfy the integer room tests with $N=64,D=1$.

At relative tangent $j$ require

* rows $0,1,2,3,4$ if $j<9$;
* rows $0,1,2,3,4,5,7$ if $j\ge9$.

In particular depth six is not required. These relaxations only
omit demands. They address separate defects: the period-15
obstruction of DONOR has holes at depth five, whereas the period-11
obstruction of EC-LIFT covers the first seven rows but fails at
depth seven.

A group selected for an early hole has $d\le7$, and its assigned
column is at least the tangent of that hole. Later a new group
can have assigned column **before** its insertion column. But
for $j\ge9$ its anchor tangent is at least $j-6\ge3$ in suffix
coordinates and both assignment rules give labels at least the
anchor tangent. Thus every selected group's assigned column is in
the suffix. All labels and affected hits are at most $j+9$.
In particular the extra nine paid columns cover even the final
demanded step.

For a new group at anchor offset $a$ with assigned offset
$a+\mathrm{ph}$, charge its base and bonus to slot
$\max(0,a+\mathrm{ph})$. Slot zero is the **aggregate increment**
of the prefix ending at the current column. It includes every
newly incurred earlier fee. Slots 1 through 9 are future bills.
Apply the same rule to the bonus increments of old groups; all
their original labels still lie in the suffix. This exactly
computes the updated current and longer prefixes, without
retesting the shorter prefixes already passed. Dropping those
tests only enlarges the search. Repeated-hit charges before
suffix tangent zero are ignored, as in DONOR.

## 3. Closure and endpoint accounting

The [integer checker](donor_deep.cpp) uses the same transfer,
mask updates and exact-key dominance as DONOR. The key already
includes $\min(j,9)$, so it determines which demands apply.
The 55 shapes have depths 0 through 10. The tangent ranges and
the criterion for retiring groups are unchanged. During an
insertion there are at most $19\cdot11=209$ active groups:
each contains its distinct anchor center in offsets $-15,\ldots,3$
and depths $0,\ldots,10$. The temporary array has 216 entries.
All actual hit masks now use 17 depth bits. The normal depth of
every possible singleton donor position is at most 10, so that
the possible donor-related diagonal and three-bar positions in
DONOR §1 remain inside the other three physical sides. Both the
transfer and the proof allow all possibilities of nonnegative depth.

The [complete run](donor_deep.log) closes at 956,868 keys,
2,459,756 within-column nodes and maximum room 899.
The terminal readout, for room $b$ and pending bills $Q_i$, is
$$
    \max_{\rm keys}\left(b+1-64-\sum_{i=1}^{8}Q_i\right)=436 .
$$
At the start of suffix column $q$, the room includes the first
extra paid column, and the eight remaining charges are the eight
pending entries. Thus DONOR §4 gives the per-side bound
$(64L-436)_+=(64\ell-3124)_+$. Summing over the four sides gives
(1). For a square $48E_n\ge528n-12496-391/4$.
For the half-turn strip the long-side limit instead yields
$48\cdot46s/p\ge136+2\cdot64=264$, giving the stated side bound.

## Reproduction

Use the dependencies of DONOR.md, then run in this directory:

```sh
g++ -O3 -march=native -std=c++17 -Wall -Wextra -pedantic donor_deep.cpp -o donor_deep
./donor_deep > donor_deep.replay
cmp donor_deep.replay donor_deep.log
```

## Local follow-up: a residual budget behind the charged front

**Status: UNVERIFIED by independent review.** This uses the checked
front and the same EC budget, without rerunning or extending the
state enumeration. It does not improve the unrestricted coefficient.

Consider a legal period-$p=46m$ standard-backed side with surplus
$s=K-4wm$. Group its centers exactly as in the main proof, using
whole ordinary straight three- and four-components and treating
the rest as singletons. Write $a(P)$ for anchor depth and $C_P$
for the full group footprint, counted without internal duplicates.
All counts below are per tangential period. Let $S_{\ge11}$ count
singleton groups at depth at least 11 and let
$R_{\ge17}=\sum_{x\ge17,y\bmod p}(\mu(x,y)-1)_+$, where $\mu$
counts all groups covering the site. Also put
$$
 D_{\rm shallow}=\sum_{P:a(P)\ge11}
   \bigl(6|C_P\cap\{x=8\}|+7|C_P\cap\{x=9\}|\bigr)
$$
with multiplicities across footprint translates in one period.
Even a bar crossing the tangential seam is counted once per period,
using its unquotiented footprint. Then
$$
 16(S_{\ge11}+R_{\ge17})+D_{\rm shallow}
 \le 1104s-6072m. \tag{R}
$$
In particular for $p=46$ and $s=6$, the combined count of deep
singleton groups and deep repeated hits is at most 34.

To see this, use DONOR's opposite-side doubling at fixed transverse
width $T$, chosen large enough to retain both defect regions
and their local neighborhoods separately. Take length $qp$ and
fill its end strips as usual, so $G=46qs+O(T)$. Away from an
$O(1)$ number of end columns, the defects and group types at
either long side agree with the original periodic side. The
staged certificate pays at least $64qp-O(1)$ on each long side
using only anchor depths at most 10 and repeated sites at depths
at most 16. In the nonnegative EC budget these entries are
disjoint from the residual entries counted below, and the two
long-side regions can be kept disjoint by the choice of $T$.

A group anchored at depth at least 11 has no exterior hits and
has footprints only at depths at least eight. Behind this side
the weight is 16 except for weights 10 and 9 at depths eight
and nine. The EC baseline slack of an interior singleton is
$184+40-16\cdot13=16$; that of a straight three-bar is
$3\cdot184+40-16\cdot37=0$; and that of a straight four-bar is
$4\cdot184-16\cdot46=0$. Thus the static slack on the deep groups
is exactly $16S_{\ge11}+D_{\rm shallow}$ per period away from
tangential ends. Repeated sites at depths at least 17 have weight
16; they charge an additional $16R_{\ge17}$. The eventual perfect
tail gives no residual contribution at arbitrarily large depth.
The EC budget gives
$$
 128qp+2q\bigl(16(S_{\ge11}+R_{\ge17})+D_{\rm shallow}\bigr)
 \le 48\cdot46qs-136qp+O(T)+O(1).
$$
Divide by $2q$ and let $q$ grow. This proves (R). The budget
does not charge all deep straight triples a positive amount, and
does not exclude $s=6$; use it as a filter, not a sharp theorem.
