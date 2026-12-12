# Independent audit of the six-step context certificate

**Verdict: AI-REVIEWED, no substantive objection.** This is an
independent mathematical and computational AI review of the finite
rectangle estimate and its consequence $\liminf E_n/n\ge77/9$.
It is not human verification, a formal proof, or a proof that the
sharp coefficient is 20. The audit uses the earlier reviewed split
stability, boundary reserve and edge accounting lemmas, but not the
earlier numerical result for first/last windows.

## 1. Hidden contacts and the budget

For a depth-zero three-bar centered at column zero, a witness for
$(0,1)$ cannot belong to or be ordinarily adjacent to that component.
The seven surviving witnesses, in order of tangent from $-3$ through
3, give the following bounds on the **pair** of facing endpoints
at $(-5,3),(5,3)$, computed separately with each endpoint's own
bar and the same witness:

\[
 (7,4),\ (6,4),\ (6,5),\ (6,6),\ (5,6),\ (4,6),\ (4,7).
\]

Each off-axis witness covers the corresponding outer site $(-1,0)$
or $(1,0)$ already hit by the three-bar. It belongs to another group.
There is at most one deficient endpoint per three-bar. Its gap to six
is at most two, worth 80. The independent log gives the raw shortage
in price units; the transfer, when triggered, is the **full 80**
even when the shortage is only 40. The donating site belongs to
the center set of its three-bar. Different three-bars have disjoint
center sets, so they cannot withdraw from the same site.

Only four-bars with a central hit receive this transfer. A donating
site can lie outside the central interval but its distance from
either end is at least $24-3-5-1=15$, so the repeated-hit weight
is 152 and cannot be claimed by an adjacent side. Such an outside
donation is paid from the global identity, not from central prices.
For an inside donation the subtraction is explicit. The four-bar
distributes its augmented budget over **all** its outer hits.
Adding the endpoint increments to the raw credit uses distinct
member-site counts; taking the maximum with the neighbor-witness
bound avoids spending the same incremental overlap twice.

In evaluating a window, deducting 80 for every possibly donating
three-bar with a repeated center column inside it is safe even if
the actual donation is zero or occurs elsewhere. In generating
partial lists, pre-deducting 80 before a repeat is known leaves
the three-bar's base nonnegative: at least four of its nine outer
hits occur, giving a residual of at least $16/9$. This validates
the full 152 repeat charge even for pruning. The center-site
overlap marks used for the other pruning term only increase as
more groups are selected.

## 2. Secondary groups and all sides

The share of a secondary group in one window is its slack times
the fraction of its members in the window. A normal group pays
all of its slack at one column. A parallel group straddling a
window end pays only for the members in it. The independent
program checked the exact witness margins in 30,394 cases,
including self-coverage at depth one. An unlisted deeper witness
in a top group would force a listed depth-three member in its
column. Every remaining required target therefore has a secondary
witness in the window.

The fee computation starts with targets missed by the **listed**
groups, not by the listed groups and forced centers combined.
Choosing one secondary group removes all its hits, so it is paid
for at most once in that computation. The provisional 111 per
forced depth-four center is only a rejection filter and is not
added to the final fee. The independent code checks this filter
for every secondary placement, including partially counted
parallel groups.

The paying groups have center depths at most nine. Even at
transverse width 24, depth 12 of a secondary footprint has
opposite depth 11 and weight 16. Opposite paying bands cannot
share a group; tangential margins exclude the other sides.
No footprint disjointness is needed. The fixed, nonnegative
column prices are used in every window, and each eligible start
is counted once, so the final multiplicity correction is 12.

## 3. Necessary graph transitions

Every actual low list survives the complete-list test, including
the extra groups whose hits are all repeats. At distances up to
12 the two endpoint lists determine all outer groups in the
intervening interval. They identify shared **groups**, not just
hits, even at distance 12. An actual low intermediate start
passes both its standalone stock test and the merged lower
price test.

For successive low starts $z,z+d$ with $d\le6$, let their
radii be $(A,B)$ and $(a,b)$. Necessarily $B,a\ge d$.
If $A+d\le6$, the old left endpoint is still in range and no
earlier endpoint can newly enter, so $a=A+d$. Otherwise any
$a\in[d,6]$ is a safe relaxation. The mirrored assertion holds
for $B$ and $b+d$. In particular the overlap endpoints
$z+d-a$ and $z+B$ are actual lows in both contexts. Their lists
must be the same and their span is $a+B-d$. The source checker
uses the common segment ID and $B$ at fixed $d$; the independent
checker uses $(a,B,\text{left list},\text{right list})$ directly,
testing that a segment with that span and those endpoints exists.
Additional spurious transitions can only strengthen the potential
test, not remove a true path.

For $d>6$ the old right radius and new left radius are both
zero. At gaps 7 through 12 the marked pair must itself define
a retained segment; for greater gaps the relaxed cost at 13 is
no greater than the actual cost. No periodicity is assumed.

## 4. Independent computation and telescoping

The independent checker uses the **rightmost** outer hole,
descending supplemental group indices, initially unpaid member
incidences, explicit point multiplicities for the final estimator,
a reversed 30-target order, and absolute coordinate tuples for
matching groups. It examined 3,944,475 complete lists and retained
10,740, with the same counts 8,488 / 1,852 / 400 / 0. All twelve
matched and surviving pair counts agree, as do the 184,259
segments, 315,459 contexts, 138,741 wide links and the numbers
of short links in both directions.

I used a **future** value instead of the source's forward
potential. From zero, update simultaneously by
\[
 H_{\rm new}(x)=\max\{0,\ \max_{x\to y}
                  [w(x)-C(d)+H(y)]\}.
\]
It stabilized in 26 rounds, with maximum $2266992/2520=899.6$,
the same peak as the source's 29-round potential. Thus
$w(x)\le H(x)-H(y)+C(d)$ on every actual transition. Along a
path these differences telescope to at most 900.

Only the marked low start contributes its shortfall. In each
direction every lost radius-six indicator refers to a different
high position or an outside position. A gap of length $d$ can
account for at most $\min(6,d-1)$ per direction; at most 12
further indicators lie beyond the extremal lows. The two
15-unit corrections cancel the negative part of the gap costs.
For $T$ starts with a low start present the total shortfall
is at most
\[
 900+94(T-1)+510+12\cdot15=94T+1496.
\]
There is nothing to charge without a low start. Consequently
the window sum is at least $(416T-1496)_+$. The square
coefficient is $(272+416/3)/48=77/9$, with subtracted constant
$(391/4+(416\cdot59+1496)/3)/48=35111/192$.

The coordinator's replay matched the original log byte for
byte. My separate program takes no input and reads no original
code or data at execution time. Reproduce in this directory:

~~~sh
g++ -std=c++17 -O3 -march=native -Wall -Wextra -Wpedantic \
    -D_GLIBCXX_ASSERTIONS check-six-step.cpp -o check-six-step
./check-six-step | cmp - check-six-step.log
~~~

