# A five-column charge on the physical edge

**Status: AI-REVIEWED, not formally verified.** The coordinator replayed the exact checker. A second worker [independently reviewed the tariff](REVIEW-EDGE.md) and enumerated the five-column contact configurations without importing the original checker. This strengthens
[the boundary reserve certificate](boundary_reserve.md), denoted by BR,
which in turn uses [split stability](split_stability.md), denoted by ST.
The [checker](edge_charge.py) and [output](edge_charge.log) supplement
those two notes. Run all three Python 3 checkers in the same directory.
No numerical search or bulk-phase assumption is used.

For an arbitrary exact-distance-three dominating set of $M$ centers
in an $m\times n$ rectangle, $m,n\ge24$, set $G=23M-2mn$. Then
\[
 48G\ \ge\ 136(m+n)-391/4+
   \frac{48}{11}\,[2(m-48)_++2(n-48)_+] . \tag{1}
\]
In particular
\[
 \liminf_{n\to\infty} E_n/n\ \ge\ 199/33>6 .
\]
This is a lower bound, not a proof of coefficient 20.

## 1. Unused portions of the certificate

Keep BR's groups and divide its weights by 32, so the interior weight
is 16 and the weights by depth on a straight side are
\[
             (152,0,0,0,0,0,32,25,10,9,16,16).
\]
Call the scaled weights $f$. Increase BR's reserve $g(P)$ by one for
every singleton at depth zero (on any physical boundary); call the
modified reserve $g_0(P)$. Thus such a center is now to retain six
credits instead of five.

Here is why this is valid. At a side, five sites already lie outside.
If any in-rectangle ordinary neighbor is not selected, its witness at
distance two or four from the center supplies at least one overlap
not beyond this side: check **depth_zero**. Thus a depth-zero center
with $h^*=5$ has every existing ordinary neighbor selected, so is bent
(the rectangle has both dimensions at least 24). In a singleton group
it may request one credit split equally among these neighbors.
This adds only requesters of credit five, still below six.
The BR bounds on at most two requests per donor remain valid, as
do the bounds six or eight before payments for a donor with one or
two requests. A donor on a physical side has at least **nine** before
payments because a bent request forces a selected diagonal point in
the inward half-plane (again **depth_zero**). An isolated donor on
a side retains at least six already by BR §3. No new demand on $J$
is involved.

For a group define its slack
\[
 r_P=184|P|+40(B_P+g_0(P))-\sum_{x\in C_P\cap R}f(x)\ge0,
\]
and let $m_g(x)$ count how many groups cover $x$. Put
$U=G-B-\sum_Pg_0(P)\ge0$. There is the exact identity
\[
\begin{aligned}
 48G-136(m+n)+391/4
 &=\sum_P r_P+40U+\sum_{x\in R}(m_g(x)-1)f(x). \tag{2}
\end{aligned}
\]
Indeed $\sum f=16mn+136(m+n)-391/4$ and $184M=16mn+8G$.
Moreover, $U$ is the sum of unused credits: BR, with the preceding
modification, assigns each group at least $3|P|+g_0(P)$ by transfers
and claims on $J$, without reusing any credit. Thus if some individual
groups retain an extra unit each, all those units may be counted
simultaneously in $U$.

## 2. A local tariff

Consider one side with tangent coordinate $0,\ldots,\ell-1$ and
inward depth starting at zero. Our paying region consists of the
**central columns** $24\le j\le\ell-25$ on the outermost line.
For an event at one or more positions there or nearby, mark the
central columns at tangential distance at most two from those
positions. We charge $48/11$ per marked column; multiple markings
are harmless.

Only events within two columns of the central region are needed.
Any group covering such a position has its entire footprint
tangentially at least $24-2-9=13$ from either end, since its diameter
is at most nine. Its covered depths are at most nine, hence its
opposite side is also out of range. Neither a corner weight nor
an adjacent-side reserve can intervene. Such groups and positions
are disjoint between different sides.

1. If at least two groups cover an outermost position, mark from that
   position. Its term in the last sum of (2) is at least 152, more
   than enough for five columns.
2. There are exactly two types of group reaching this outer line
   with zero slack. Call a singleton at depth two **A**, and a
   parallel four-bar at depth three **B**. Every other group reaching
   the line can mark from all its covered positions on the line
   using only its own $r_P$.
3. An A or B retaining an extra unit above its prescribed reserve
   can mark from all its covered positions, using 40 from $40U$.

For transparency these are the pairs (slack, maximal marked length),
ordered by minimum group depths zero through three, computed in
**tariffs**:

| Group | 0 | 1 | 2 | 3 |
|---|---:|---:|---:|---:|
| Singleton | (48,11) | (80,9) | (0,7) | (40,5) |
| Parallel three | (184,13) | (280,11) | (72,9) | (40,7) |
| Normal three | (168,11) | (40,9) | (55,7) | (195,5) |
| Parallel four | (656,14) | (320,12) | (144,10) | (0,8) |
| Normal four | (360,11) | (175,9) | (115,7) | (196,5) |

The marked length is the number of distinct tangential positions in
the union of the outer-line hits enlarged by two places on each side.
Each positive slack divided by its length is at least $48/11$, and
the two zero entries are covered by 40 when Rule 3 applies.

## 3. No central column escapes payment

Suppose $j$ is unmarked. By Rules 1 and 2, every outer target from
$j-2$ to $j+2$ is covered by **exactly one group**, either A or B.
We use coordinates $(x,d)$ with tangent $x$, depth $d$. An A at
$(x,2)$ covers the outer positions $x-1,x+1$. A B covers exactly
its four own columns on that line.

**A contact rule for B.** If the target just to the left of a B
starting at $x$ is covered by a cheap group A or B, that group
cannot be another B: the ordinary components would touch or overlap.
An A covering it must lie at $x-2$, since $x$ would be ordinarily
adjacent to the bar. Thus the endpoint $(x,3)$ has an extra
intersection with $(x-2,2)$ at distance three: that latter site is
not among its internal overlaps. The bar has at least 13 credits
instead of 12, has no external payments, and marks under Rule 3.
The right-end rule is identical by reflection. If $j$ itself
belongs to the four columns of a B, the closest target just
outside that bar is within two of $j$, contradicting the assumption.

**An A pair.** Now let an A at $x=j\pm1$ cover $j$. The target
at $x$ cannot belong to a B, since its center in that column would
be ordinarily adjacent to this A. Hence another A occurs at
$y=x\pm1$. Choose the endpoint $e$ of this pair nearest $j$, and
orient the tangent so that the pair consists of $e-1,e$ with
$e$ pointing outward toward $j$. In these coordinates $j=e$
or $j=e+1$, so $e-1,e,e+1,e+2$ lie in the five-column interval.

The target at $e+2$ cannot be covered by B: such a bar cannot
extend to $e+1$, which the A at $e$ covers already, so its left
end would be $e+2$, forcing the contact rule. If it is covered
by A, the center must be at $e+3$; another A at $e+1$ would
duplicate coverage at $e$.

We verify that the A at $e$ now retains at least six credits,
one above the target. Neither column $e-1$ nor $e$ can have a
selected site of depth one: one of its outer hits would lie in the
five-column interval and be from a group other than A or B.
Nor can either have a depth-three center: this would cover its
own column, and membership in a B is excluded by adjacency to
the A in that column. A selected depth-two point at $e+1$ or
$e-2$ would duplicate coverage at $e$ or $e-1$, respectively.
Consequently the A at $e$ has just one ordinary neighbor, the
other A, which is not bent. It is not an isolated donor and makes
no payments.

Recenter at this A. At least $(0,0),(-1,0),(3,0)$ are selected,
$(-2,0)$ is absent, and the three neighbors except $(-1,0)$
need witnesses. Each such witness has norm two or four and normal
coordinate at least $-2$. The **endpoint** check tries all 880
triples of witnesses, allowing repetitions. Counting just these
centers, the three forced ones, and the axial exterior site, the
minimum $h^*$ is six. This gives another Rule 3 mark reaching $j$,
the last contradiction.

All $2(m-48)_++2(n-48)_+$ central columns are therefore paid for.
The tariff and (2) give (1).

