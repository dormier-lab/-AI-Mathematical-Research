# Width nine by dominance of residual obligations

**Status: AI-REVIEWED, not formally verified.** The coordinator reviewed the residual dominance argument and reran the C++17 certificate for width nine. Its complete output matched the submitted log byte for byte. This note extends the adjacent
[DEEPER.md](../DEEPER.md) argument. It concerns a prescribed phase of a prescribed
bulk away from the boundary. It is not a lower bound of this size for
an arbitrary dominating set. No human or formal validation is claimed.

## Statement

On $[0,n-1]^2$ insist that the centers on $[9,n-10]^2$ be exactly
the sites with $x+7y-t\bmod 46\in\{0,7,14,21\}$, for some phase $t$.
Off this core, additions and deletions are completely arbitrary. The
minimum in this model satisfies
\[
  g_9(n)=\frac{2n^2+20n}{23}+O(1).
\]
The bound extends to $3\le w\le9$ by monotonicity of the lower bound and
the explicit width-three upper construction. Equivalently, on the
oriented half-plane the minimum long-run surplus per 46 columns is 10
in each orientation, even without periodic rearrangements.

## Scan and earlier reductions

Use inward depth $d$, tangential coordinate $j$, the bulk of
Das, Das and Sadhukhan, [§4](https://arxiv.org/html/2607.29648v2#S4),
and normal/tangential coefficients $(a,b)=(1,7),(7,1)$. Absorb $t$
by a translation in $j$. For any target of depth $0,\ldots,w+2$
with no retained witness, enumerate the actual offsets of norm three
and zero, and encode each free witness $(e,k)$ at time $kw+e$. This
is a clause: at least one such time must be selected. A deeper target
already has a bulk witness. Clause copies repeat with period $P=46w$.
Each lifetime spans at most seven columns. Bits may be reused at
disjoint closed lifetimes; **pivot9.cpp** verifies this at every phase.

For a finite horizon $H$ process $0,\ldots,H-1$. Waive clauses starting
before 0; require only clauses whose last candidate precedes $H$.
This free-end relaxation cannot cost more than a feasible arrangement
on the entire half-plane restricted to this interval. At each event,
insert demands starting now. A skip is free unless an unmet demand
expires; selecting costs one and removes all demands hit. Store the
least prefix cost per mask of still-unmet obligations.

As in [DEEPER.md](../DEEPER.md), singleton times are charged and their incident
clauses removed. An unmet clause whose future witness set contains
that of another unmet clause is redundant. A purchase can be omitted
if a single strictly later event can replace **all** its current
benefits (or none is needed): either the replacement is within the
horizon or every beneficiary has deadline beyond it. These rules
preserve the minimum with free terminal state. See **REVIEW-7-8.md**
for checks of the reductions. They do not assert equivalence of
arbitrary prescribed terminal masks.

## Additional reduction in this verifier

Fix an event cut after the current decision. A pair $(c,M)$ means a
prefix costing $c$ with residual mask $M$. Define $F_H(M)$ as the
minimum cost of an **unrestricted** future selection satisfying the
obligations in $M$ and all not-yet-started clauses that are due by the
horizon. Use the actual remaining times on the integer line. The
objective at the cut is
\[
  \min_{(c,M)} (c+F_H(M)).
\]

Pick a reached state $(c_A,A)$ as a pivot. Partition $A$ into groups,
each of which has one common remaining witness event. Such a partition
always exists because no expired unmet clause survives; the implementation
greedily chooses a largest remaining intersection with a future event and
removes its members. Let $q(A,B)$ count groups having at least one
member outside $B$.

For any other reached $(c_B,B)$, take an optimal unrestricted continuation
from $B$. For every group counted by $q$, add its common witness event
if it precedes $H$. If it does not, every clause in the group has a
candidate at or after $H$ and is not due. All obligations of $A$ shared
with $B$ are already met when due, and no new obligation can be harmed
by extra purchases. Thus
\[
  F_H(A)\le F_H(B)+q(A,B).
\]
Consequently one may discard $(c_B,B)$ if
$c_A+q(A,B)\le c_B$ and $(c_A,A)<(c_B,B)$ lexicographically, comparing
masks as unsigned integers. Even if a pivot is itself discarded in the
same round, strict lexicographic descent in a finite set ends at a retained
state with no larger total cost. No witness group need be reconstructed
as a promise to later decisions. This comparison uses unrestricted
continuations, so after each deletion the remaining minimum for *every*
finite horizon is unchanged. The ordinary Bellman step then advances
that same minimum one more cut. This inductive objective, rather than
all pointwise costs for specified terminal states, is what is preserved.

For efficiency **trim** runs only at 32 or more states. If the least
cost is $m$, it selects one pivot at each present cost $m+i$ for
$0\le i<6$, minimizing the pair (bit count, mask) at that cost. Each
group is an actual subset of one common future-hit mask, with offsets
constructed before period reduction and ordered deterministically.
The choices of pivots, ties, groupings, comparison costs and discard
decisions are invariant under adding the same constant to every cost.
The pruned one-period operator $T$ therefore obeys
$T(V+\lambda)=T(V)+\lambda$ even though **min-plus linearity is not
assumed or needed**.

## Exact check and consequence

The run starts with just the empty mask at cost zero. After each full
period subtract the current minimum; accumulate these normalizations.
The verifier compares the entire finite normalized cost map including
all keys and costs, not a hash or scalar minima alone. The following
data come from **pivot9.log**.

| $a$ | $\min V_1$ | $\min V_2$ | $\min V_3$ | keys in $V_2,V_3$ | peak over the run |
| ---: | ---: | ---: | ---: | ---: | ---: |
| 1 | 43 | 89 | 135 | 1,342,370 | 1,903,756 |
| 7 | 42 | 88 | 134 | 11,597 | 1,681,545 |

In both cases $V_3=V_2+46$ as complete maps, so additive equivariance
gives $\min V_k=46k-O(1)$ for every larger $k$. Each site decision costs
at most one; the checked six-pass cap involves at most $6\cdot46\cdot9$
decisions. Signed costs and indices remain within their checked ranges.
The hash table checks full keys on collisions and uses a cardinality
guard before converting indices to 32 bits.

In a finite square, inside each width-nine band take its noncorner
part $9\le j_{\rm physical}\le n-10$, trim six further sites from
either end, then align to complete periods. Every required target is
within three columns of a scanned witness and all its possible witnesses
are within another three columns, hence away from the adjacent strips.
Any witness at depth at least nine is in the fixed core for large $n$
because the maximum depth is $w+5$. The four disjoint side bands then
contribute at least $4\cdot46n/46-O(1)$. The inherited core has
$4(n-18)^2/46+O(1)$ sites by stripping off full runs of 46 along the
two axes. Their sum gives the claimed lower bound. Conversely the
explicit width-three upper lists of **frontier.py** and the corner
patch in the main note leave the width-nine core unchanged.

## Provenance and reproduction

The width-7/8 checker and the experimental pivot design originated
with the parallel side-analysis agent. This review stream adapted
that prototype for width nine, checked the additional rule, extended
phase assertions to forced events, replaced two minimum sentinels by
observed costs, and ran the certificate. The prototype author's
subsequent logic check is not independent of that author's own
design.

GCC 14.2.0, x86-64 Linux, assertions enabled:
~~~sh
g++ -std=c++17 -Wall -Wextra -Wpedantic -O3 pivot9.cpp -o pivot9
./pivot9 9 > replay.log
cmp replay.log pivot9.log
~~~

SHA-256:
- **pivot9.cpp**: 035313aae55f202a6dbc693e2079f72b9d34cc8a63c9b054ba9307e4c0b4e328
- **pivot9.log**: 514739cf0a1ec59cd656e532fc33d261bec4e5b622cf24ee7132e89c42652f2a

A separate construction-only probe allowing width ten hit the
64-bit greedy lifetime-coloring assertion for $a=1$. This is an
implementation limit, not a counterexample and not a lower bound on
the number of colors required by a different representation.

