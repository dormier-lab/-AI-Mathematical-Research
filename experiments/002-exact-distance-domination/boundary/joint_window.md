# Twelve outer columns force 152 units of joint slack

**Status: AI-REVIEWED, not formally verified.** The coordinator independently checked the exhaustive window model, compulsory depth-four witnesses and no-double-payment argument, and replayed all exact cases. This is a local lower-bound certificate
for arbitrary finite covers, with a completely free interior. It builds on
[the five-column edge charge](edge_charge.md) (EC), [the boundary
reserves](boundary_reserve.md) (BR), and [split stability](split_stability.md)
(ST). It is not a determination of the sharp coefficient. No priority claim.

For an exact-distance-three dominating set of $M$ centers in an
$m\times n$ rectangle, $m,n\ge24$, let $G=23M-2mn$. Put
$q(t)=\lfloor(t-48)_+/12\rfloor$. We obtain
\[
 48G\ \ge\ 136(m+n)-391/4+152[2q(m)+2q(n)] . \tag{1}
\]
In particular
\[
 \boxed{\displaystyle \liminf_{n\to\infty} E_n/n\ \ge\ 121/18.}
\]
The term after $-391/4$ **replaces**, not adds to, the corresponding
term of EC. The finite bounds may be combined by taking their maximum.

The main idea is to price the same slack by where it is forced
instead of just counting the occurrences of nonzero slack.
A cheap apparent outer pattern can force a completely separate,
expensive group to supply a witness three steps below a hole in the
next line. Consecutive apparent singletons may in fact have to
belong to a larger ordinary component, and low-credit triples may
require witnesses incompatible with the outer pattern.

## 1. What is available to spend?

Use EC §1 without changing its transfer rules, in particular the
six-credit requirement at depth zero. For each group $P$, let $u_P$
be its final credit **in excess** of $3|P|+g_0(P)$. Use only the
transfers and claims explicitly prescribed in ST, BR and EC. Thus
$u_P\ge0$. If some $J$ credit is unspent then $\sum_P u_P$ can be
strictly less than $U$. By EC (2) we have
\[
  48G-136(m+n)+391/4
  \ \ge\ \sum_P(r_P+40u_P)
       +\sum_{x\in R}(m_g(x)-1)f(x),                         \tag{2}
\]
where $r_P=184|P|+40(B_P+g_0(P))-\sum_{x\in C_P\cap R}f(x)$
is nonnegative. Here $C_P$ is the union of the full 13-point
footprints, $m_g$ counts covering **groups**, $B_P$ counts exterior
incidences with multiplicities, and $f$ is EC's weight, with
straight-side vector $(152,0,0,0,0,0,32,25,10,9,16,16)$.

Use coordinates $(j,d)$, tangent and inward depth, along a physical
side of length $\ell$. Consider central columns
$24\le j\le\ell-25$. A **top group** has minimum depth at most
three. Write $S_P=\{j:(j,0)\in C_P\}$ for its hits on the outer line.
Every such group has a nonempty $S_P$ on the unbounded line.
For each central $j$, define the price
\[
 p_j=\sum_{P:j\in S_P}\frac{r_P+40u_P}{|S_P|}
        +152(m_g(j,0)-1)
        +111\,\mathbf1_{\{\text{no top group covers }(j,1)\}}. \tag{3}
\]
We use the full unbounded-line denominator, even when only some
positions lie in the window being tested.

The last term comes from a distinct pool. If no top group covers
$(j,1)$, a witness must be at $(j,4)$ since this is the only
candidate deeper than three. Its group has minimum depth four.
For such groups, the exact pairs (slack $r_P$, number of centers at
depth four) are
\[
 (135,1),\quad (357,3),\quad(204,1),\quad(444,4),\quad(244,1)
\]
for a singleton, parallel and normal three-bars, then parallel
and normal four-bars. These follow from EC's weight rule and are
checked in **groups**. Each pair allows at least 111 per distinct
depth-four center, even when several holes use the same group.

The sum of (3) over all central columns and all four sides is
therefore at most the right side of (2). In detail, the first sum
never spends more than a group's budget, the second is genuine
outer-line excess coverage, and the third uses groups not counted
in the first. A group used for a side has its footprint within nine
steps of a central hit, or within nine steps of a central depth-one
hole. Thus it stays at tangential distance at least $24-9=15$
from the ends, and at least $24-1-10=13$ from the opposite side.
There are no corner weights or interactions with other physical
sides, and no group can be used on two sides.

## 2. The joint inequality and the window boundary

We claim that on **every** interval of twelve central columns,
translated to $I=\{0,\ldots,11\}$,
\[
                         \sum_{j\in I}p_j\ge152.                \tag{4}
\]
An outer target in this interval covered by two or more groups
already proves (4). Otherwise each target belongs to exactly one
group footprint. List the groups $P$ with $S_P\cap I\ne\varnothing$,
let $D_0$ be the union of their centers and $C_0$ the union of
their footprints. In particular any center whose **own** footprint
meets $I\times\{0\}$ is in $D_0$ if selected. Call the set of
all potential such centers in the half-plane $V$; this is **VISIBLE**
in the checker, computed by symmetry of the offset set. Only $V\setminus D_0$
is declared unselected. The enumeration is allowed to ignore the
unknown extension outside this information.

For $1\le j\le10$ the only possible witness for $(j,1)$ outside $V$
is $(j,4)$, checked directly in **preliminaries**. In particular,
if $(j,1)\notin C_0$, the center $(j,4)$ is forced and cannot lie
in any top group. Indeed, any straight group extending to depth
four from a minimum depth at most three would have to be normal
and include $(j,3)$, hence would be listed. If an already listed
normal bar itself covers $(j,1)$ from depth four then $(j,1)\in C_0$,
and there is no separate charge. We use 111 per such missing
interior-column target and ignore possible gains from the two
end columns of the window.

## 3. Other necessary local charges

For a listed bar, use
\[
 H_0(P)=\sum_{u\in P}
 \left| T(u)\cap\left(\{d<0\}\cup
           \bigcup_{z\in D_0\setminus\{u\}}T(z)\right)\right|.
\]
This is a lower bound on the actual total $h^*$ for the bar.
Bars never pay credits **out** to other groups, so
\[
 u_P\ge \max(0,H_0(P)-3|P|-g_0(P)).
\]
For a vertical (normal) three-bar with middle $(x,2)$ we may replace
$H_0(P)$ by $\max(H_0(P),14)$ if either $(x-4,2)$ or $(x+4,2)$
belongs to $V\setminus D_0$. To see this, the two lateral neighbors
of the middle need witnesses not on or ordinarily adjacent to the
bar. Among the 49 possible witness pairs in the half-plane only
the pair $(x\pm4,2)$ gives a partial credit below 14. The check
**preliminaries** allows repetitions and counts the exterior sites.
If a candidate lies outside $V$ and is not known to be absent,
we do not use its absence.

For singleton groups, just one additional rule suffices. Three
consecutive depth-zero centers that are each their own group
cannot form an entire ordinary component, as that would instead
be a single three-bar. At least one of the five other positions
ordinarily adjacent to this run is selected. Each possibility gives
at least one of the three points $h^*\ge7$, tested in **preliminaries**.
The point is not isolated. If it donates to a bent point, EC §1
gives at least nine credits before paying at most two, so in any
case it retains at least seven. This leaves an extra unit beyond
six. Each listed depth-zero singleton has three outer hits and at
least one in the interval, so the three together give an extra
$40/3$ or more to this window. We take disjoint runs greedily,
without specifying which individual member supplies the unit.
Using this reasoning on different windows does not double spend:
(4) bounds the sum of the **fixed shares** (3) on the window,
and we ultimately sum over disjoint windows only.

## 4. Finite exhaustion

The [integer checker](joint_window.py) generates all singleton groups
and all three- and four-bars in either orientation, with minimum
depth from zero to three. If their unshifted top hits form a set $S$,
the tangential anchor ranges over $-\max S,\ldots,11-\min S$;
placements with no actual hit in $I$ are removed. A group may lie
partly or wholly outside the twelve columns. There are 320 placements.

Recursively cover the first uncovered outer position. Reject overlaps
of top hits **inside** the window, shared centers, and ordinary
adjacency between two groups when at least one is a bar. These
are necessary tests. Adjacencies of singleton groups are allowed.
All legitimate ordered lists in the no-repeat case are thus covered.
An initial cost of at least 152 from the shares of $r_P$ alone
allows immediate pruning because all remaining charges are
nonnegative. On every other completed list the checker adds the
depth-four charge and the two types of charges of §3. Every
result is at least 152. Prices are scaled by
$\operatorname{lcm}(1,\ldots,10)=2520$; all comparisons are integral.

Run **python3 joint_window.py** in the directory containing the
three previous checkers. The [log](joint_window.log) records 310190
search nodes and $221803+203+19086=241092$ completed lists below the
initial threshold, classified by which additional test certified the
inequality. No optimality claim about the relaxation is needed.

This proves (4). On each side take $q(\ell)$ disjoint such intervals.
Summing (4) and using (2) gives (1). The asymptotic surplus per
column on one side is at least $(68+152/12)/48=121/72$, giving
the asserted square coefficient.

## 5. A cheap-looking period-13 front and its next obligation

As a separate construction lead, take consecutive blocks of 13
columns. In local coordinates on each block put a horizontal triple
at $(0,0),(1,0),(2,0)$ and add one of two types of front:

* Type A: depth two, columns 7 and 8.
* Type B: depth three, columns 6 through 9.

These labels are local to this example, not EC's A/B notation.
Take no other centers in depths zero through three. The outer line
is covered once by groups. At depth one, the uncovered columns
are $1,7,8$ for type A and $1$ for type B. Hence those same columns
at depth four are compulsory. With exactly those additions the
front costs eight per block, below the five-layer comparison
$(4\cdot5+10)13/46=195/23$. However, depth three still has holes
$4,7,8,11$ for A, and depth four has holes $0,2,3,12$ in both types.
The [probe](period13_probe.py) checks all eight possible triples
of neighboring block types by direct distances, sufficient since
the radius is three. See its [output](period13_probe.log).
This is a prefix test, **not** a half-plane cover or an upper bound;
a pure period 13 is also not a permitted bulk-matched period on its
own.

If the first five layers are kept exactly as displayed, each complete
central block contributes at least $184+3\cdot111=517$ (A) or
$184+111=295$ (B) to (2), counted by whole-group budgets. The triple
at the physical edge supplies 184; the new groups at depth four
pay per compulsory center as above. These costs apply simultaneously,
even across different block types. The pricing explains why the
low initial count alone is not evidence that an extension can save
over the standard side. No impossibility of such an extension is
claimed here.

See the [independently checked depth-sixteen obstruction](attached-interface-search/FRONT13.md) for using this front or a mixture of its two types against an unchanged tail.
