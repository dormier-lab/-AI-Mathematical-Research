# First and last low windows force a square coefficient above eight

**Status: AI-REVIEWED, not formally verified.** This is an unconditional
computer-assisted lower bound, not a sharpness or priority claim.
No restriction is imposed on the interior of a finite rectangle.
Use [the elementary edge accounting](edge_charge.md) (EC), with
[split stability](split_stability.md) (ST) and
[boundary reserves](boundary_reserve.md) (BR). The starting idea
is [the overlapping-word estimate](overlap_words.md), but the
finite test below is independent of its list stock and numerical
bound. See the [complete C++ checker](first_last.cpp) and
[its run log](first_last.log).

Let $D$ be any exact-distance-three dominating set of an $m\times n$
grid rectangle $R$, $m,n\ge24$. Write
$G=23|D|-2mn$ and $b(t)=\lfloor(t-59)_+/13\rfloor$. We obtain
\[
 48G\ge136(m+n)-391/4+\frac{729}{2}\,[2b(m)+2b(n)].          \tag{1}
\]
Taking $m=n$ and minimizing gives
\[
 \boxed{\displaystyle \liminf_{n\to\infty}\frac{E_n}{n}
                    \ge\frac{2497}{312}=8+\frac{1}{312}.}
\]
The term after $-391/4$ **replaces** the corresponding term of
earlier estimates, since they use the same credits.

The main idea is to examine a batch of 13 consecutive starts of
12-column windows. The **first and last** cheap windows are at most
12 columns apart. Their union therefore reveals every group hitting
any intermediate outer target, even when the intermediate windows
are too expensive to appear in the cheap list stock. This turns the
joint test into a calculation on at most two lists, while recovering
information lost by estimating each window on its own.

## 1. Fixed prices and simultaneous reserves

Use tangent coordinate $j$ and inward depth $d$ on a side of length
$\ell$. A central column satisfies $24\le j\le\ell-25$.
A center $p$ covers $T(p)=p+T$, where
$T=\{0\}\cup\{z:\|z\|_1=3\}$. In the graph on selected centers
with edges at **ordinary** distance one, each straight component
of length three or four forms a group. Every other selected center
is a singleton group. Write $C_P=\bigcup_{p\in P} T(p)$,
$S_P=\{j:(j,0)\in C_P\}$ on the entire unbounded outer line, and
$m_g(x)$ for the number of groups covering $x$. A **top** group
has minimum depth at most three. For $d=4,5,6$, let $c_d(j)$ be
one if $(j,d)$ is selected in a non-top group, and zero otherwise.

Use exactly EC's transfers and claims. Put
\[
 r_P=184|P|+40(B_P+g_0(P))-\sum_{x\in C_P\cap R}f(x),
\]
where $B_P$ counts exterior incidences with multiplicities and $f$
is EC's site weight. Let $u_P$ be the final credit of $P$ above
$3|P|+g_0(P)$. In particular $r_P,u_P\ge0$. Use the actual price
\[
 p'''_j=\sum_{P:j\in S_P}\frac{r_P+40u_P}{|S_P|}
       +152(m_g(j,0)-1)+111c_4(j)+72c_5(j)+21c_6(j).          \tag{2}
\]
A top share always uses **all** outer hits as denominator. The center
fees replace all earlier hole charges, not supplement them.

For a non-top $P$ contributing a center fee at a central column
on the chosen side, let $a_i(P)$ count centers of depth $i$.
The checker recomputes all cases of
\[
       r_P\ge111a_4(P)+72a_5(P)+21a_6(P).                    \tag{3}
\]
Use the straight-edge weights
$(152,0,0,0,0,0,32,25,10,9,16,16)$ and 16 thereafter. For these
non-top groups $B_P=0$ and $g_0(P)$ is one for a singleton or
three-bar, zero for a four-bar. Entries below are slack/required fee.

| Minimum depth | Single | Parallel 3 | Normal 3 | Parallel 4 | Normal 4 |
|---:|---:|---:|---:|---:|---:|
|4|135/111|357/333|204/204|444/444|244/204|
|5|100/72|245/216|164/93|290/288|158/93|
|6|49/21|77/63|64/21|120/84|60/21|

At greater depth all three counts vanish. This budget allows fees
for distinct centers in one group, including across all three layers.

Any top group charged at a central hit has all footprint sites
within nine tangential steps of that hit and depth at most nine.
Any non-top group charged at a central center has all its centers
at depth at most nine and its footprints at depth at most twelve
and tangential distance at least $24-3-3=18$ from the ends.
No corner table applies. Even at width 24, depth twelve has
opposite depth eleven, with the same weight 16. The charged
**groups** are disjoint between sides: their centers have depth
at most nine from the paying side and tangential distance at least
15 from the adjacent sides. Their footprints need not be disjoint.
EC (2), and the fact that $\sum_P u_P$ uses no more than the total
unused credits of that identity, give
\[
 \sum_{\text{central columns on all sides}}p'''_j
             \le48G-136(m+n)+391/4.                           \tag{4}
\]

## 2. What the listed groups force

Work on a contiguous interval $I=[0,q-1]$ of central columns after
translation, $12\le q\le24$. List all groups whose top hits meet
$I$. Let $D_0$ be the union of their centers, $C_0$ the union of
their footprints, and $V$ the half-plane centers whose **individual**
footprint meets $I\times\{0\}$. A point of $V\setminus D_0$ is
unselected. An ordinary neighbor of a listed bar outside that
bar is also unselected. No other unlisted center is presumed absent.

Two distinct groups cannot share a center or be ordinarily adjacent
if one is a bar. If three consecutive depth-zero centers are labeled
as singleton groups and all five remaining ordinary neighbors of
their run belong to $V\setminus D_0$, the list is impossible: the
run would be a whole straight three-point component. The checks do
not require every list to have an extension.

### Forced depth-four centers

Put
\[
 F=\{(j,4):1\le j\le q-2,\ (j,1)\notin C_0\}.
\]
All these are non-top centers. More generally, if $y=1,2,3$ and
$(j,y)$ is at least $y$ columns from either end of $I$, any witness
of depth at most three has an individual top hit in $I$. Indeed
the following entries are the maximum tangential distances from
$j$ to a nearest top hit of such a witness, allowing self-coverage:

| Target depth $y$ | Witness 0 | Witness 1 | Witness 2 | Witness 3 |
|---:|---:|---:|---:|---:|
|1|1|2|1|1|
|2|1|0|2|2|
|3|0|1|1|3|

The only entry larger than $y$ comes from the depth-one witness
$(j,1)$ of itself: it hits both $j-2$ and $j+2$ on the outer line,
so at least one lies in $I$ since $q\ge12$. A different witness of
depth one for $(j,1)$ is three columns away, with a top hit one
step from $j$. For example, a depth-two center covering $(j,3)$ is two columns away
from $j$ and hits the outer line one step to either side of itself.
All entries follow by the offsets $T$. A witness of depth greater
than three has tangential displacement at most $y-1$. If it belonged
to a top group, that group would be a normal bar containing a
depth-three center in the same column, and so would be listed.
For $y=1$ the only deeper possibility is $(j,4)$. This proves the
claim on $F$. Reject a forced center ordinarily adjacent to a
listed bar. Write $A=D_0\cup F$ and $C=\bigcup_{p\in A}T(p)$.

### Additional centers in each twelve-column window

Take any length-12 subwindow $W$ of $I$ and index it locally as
$0,\ldots,11$. Consider the targets
\[
  (j,2)\quad(2\le j\le9),\qquad (j,3)\quad(3\le j\le8)
\]
not in $C$. By the table with $W$ as the interval, their witnesses
must be non-top centers at depths 4 through 6 in $W$, **distinct
from the already paid $F$**. A center covering several such targets
must not be charged several times.

For each of the 36 possible centers $z$ in these three layers of
$W$, use its true hit mask $M_z$ on the fourteen targets and its
fee $a_z=111,72,21$ by depth. For a mask $B$ of missing targets,
the lower price is
\[
 e(\varnothing)=0,\qquad
 e(B)=\min_{z:\min B\in M_z}\big(a_z+e(B\setminus M_z)\big). \tag{5}
\]
This is the minimum cost of covering the mask if all such centers
are allowed: the first uncovered target needs a witness, and one
chosen center removes all its hits. Allowing even impossible
centers can only decrease the minimum. The checker tabulates all
$2^{14}$ masks. The fee $e(B)$ and the $111$ fees for $F$ **in**
$W$ together are a lower bound for the last three terms of (2)
summed on $W$. Centers in $F$ outside $W$ were still allowed to
give information about coverage, but do not earn a fee in $W$.

## 3. Additional lower bounds for the top shares

Let $H_P$ initially be
\[
 \sum_{p\in P}\left|T(p)\cap
 \left(\{d<0\}\cup\bigcup_{z\in A\setminus\{p\}}T(z)\right)\right|.
\]
This is a lower bound for the group's actual total $h^*$ before
transfers, including all forced depth-four centers in $A$.
For the joint test only, strengthen it as follows. For each
in-rectangle ordinary neighbor $t$ of a member of $P$ not in $C$,
try each $z\in T(t)$ of nonnegative depth, excluding $V\setminus D_0$
and ordinary neighbors of listed bars. No selected bar member
could be a witness here because $t\notin C$. Compute the displayed
partial total with $A\cup\{z\}$ in place of $A$ and minimize over
the surviving candidates. No candidate means the list is impossible.
Take the **maximum**, not sum, of the old lower bound and all these
minima. The actual cover has at least one such witness for each $t$,
so this remains a lower bound. All tested ordinary neighbors other
than those of negative depth lie in the rectangle: listed centers
have depth at most six and tangential displacement at most six
from a central target. Any permitted witness is at most four more
steps from the center. Ignoring any additional physical constraints
would also be safe when minimizing.

Bars have no outgoing transfers. A singleton with the lower bound
$H$ retains at least
\[
             L(H)=\max\{H-2,\min(H-1,6)\}.
\]
Indeed each donor gives at most two units total; one payment is
at most one unit, and two requests require at least eight initial
credits by ST §3 and BR §3. Hence with two requests at least six
remain. If a depth-zero singleton has a **known selected ordinary
neighbor** it is not an isolated donor. As EC §1 shows, any bent
request would require at least nine credits before payments.
We may then use $L(H)=\max\{H-2,\min(H,7)\}$. For bars use
$L(H)=H$. Thus in every case
\[
         u_P\ge\max\{0,L(H_P)-3|P|-g_0(P)\}.                 \tag{6}
\]
No transfer is changed; (6) only bounds the actual unused credit.
It is legitimate to use it for all groups simultaneously.

Substitute these bounds for $u_P$ in the first term of (2), use
the true top repeat counts in its second term, and the fees of
§2 for the remaining terms. This gives a lower price $\lambda_W$
for the actual $P_W=\sum_{j\in W}p'''_j$, with all top shares taken
only over their hits in $W$. Lower prices on overlapping windows
are **separate inequalities on the same fixed prices**, not a
claim that one may spend multiple copies of a group's budget.

## 4. Exhaustive low-list stock

Call a window low if $P_W<416$. First use only its own twelve
columns to generate all lists with lower price below 416, omitting
the optional neighbor strengthening in §3. In particular every
actual low window is represented.

The checker generates all possible top groups by size $1,3,4$,
orientation, and minimum depth 0 through 3. The reserve $g_0$ is
EC's: for a singleton $1+\mathbf1_{d\le2}+\mathbf1_{d=0}$;
for a parallel three-bar $10,7,4,1$ and a normal three-bar
$8,3,1,1$ in depth order; for a four-bar the number of exterior
sites covered just once by this bar. For unshifted outer hits $S$
use every anchor $-\max S,\ldots,11-\min S$ with a nonempty
translated hit mask in the window. This gives 320 placements,
including groups outside or straddling a window endpoint.

The base price of a partial list is the sum of its shares of $r_P$
and 152 for each incidence on an already covered column. This is
nondecreasing under addition, unlike charges inferred from missing
witnesses. Since $3\cdot152>416$, at most two excess incidences
are possible and at most fourteen groups are needed.

1. In **visit**, take the first uncovered target and try its
   compatible groups, ordered by base share. Allow repeated hits
   on other already covered targets and charge each of them.
   Within a branch block earlier alternatives for the same target:
   any actual eventual list has a first still-available member
   in that order covering the target. Choosing that member never
   blocks any other member of the list. Geometric conflicts and
   base price at least 416 are also pruned.
2. On full coverage, **append** tests the current list and also
   tries every compatible subset of further groups in increasing
   index order, charging 152 per hit in addition to base shares.
   These are precisely the groups which would be missed by stopping
   when no uncovered target remains. An extra group is tried even
   if the current list failed a hole, credit or component test.
   Only the monotone base and geometric incompatibility can prune
   extensions.

This covers a target hit by three groups as well as two separate
double hits. The checker evaluates 73,049,377 complete lists below
the base cutoff. The stock contains 5,594 lists: 5,277 with no
excess incidence, 308 with one, and 9 with two.

## 5. The first and last low windows

Consider 13 consecutive starting indices for twelve-column windows.
If none is low the total positive shortfall $\sum_W(416-P_W)_+$
is zero. With only one low start, its stock lower price gives a
bound; the largest single-window shortfall estimate is $669760/2520$.

Otherwise let the first and last low starts have separation
$h\in\{1,\ldots,12\}$. Translate them to 0 and $h$. Their
windows cover the entire interval $I=[0,11+h]$ without a gap.
Match a left and a translated right stock list by equality of the
**sets of complete groups hitting both windows**, indexed by size,
orientation and absolute anchor. Even when $h=12$, shared groups
can exist although the two target intervals are disjoint. Both
lists of an actual cover pass this test. Merge by taking all the
left groups and the nonshared right groups, checking center conflicts
and bar adjacency again across the union.

Every group hitting a target in $I$ appears in this union, exactly
once after merging. Consequently it determines the full top
multiplicities and the visible-center information for **every**
intermediate window, whether or not that window is low. Apply
§§2–3 to the union and recompute $\lambda_W$ for all starts
$0,\ldots,h$. Discard the pair if either endpoint has
$\lambda_W\ge416$. All other starts in the batch outside
$[0,h]$ have zero positive shortfall by definition of first and
last. The actual total shortfall is therefore bounded above by
\[
             \sum_{i=0}^h (416-\lambda_{[i,i+11]})_+ .         \tag{7}
\]
There is no assumption of a match through unspecified expensive
windows: the two endpoint lists already force all the top labels
there. Conversely, for an upper bound we need not prove that the
merged list extends to an actual cover.

All shares are integral in units of $1/2520$, since the full
outer hit counts are between 1 and 10. The [log](first_last.log)
gives the exact maxima of (7) in these units at each separation,
with the number of matched pairs before and after the joint tests.
The maximum is $2605680/2520=1034$ at separation nine. Thus
\[
     \sum_{\text{13 starts}} P_W\ge13\cdot416-1034=4374.      \tag{8}
\]

## 6. Counting starts and reproduction

On each side take $b(\ell)$ disjoint batches of thirteen **starting
indices** among the $(\ell-59)_+$ eligible starts. Distinct physical
windows may overlap; each central column is counted at most twelve
times because all starts are distinct. All prices are nonnegative,
so (8) gives $\sum_j p'''_j\ge4374b(\ell)/12=(729/2)b(\ell)$.
Now (4) proves (1), and the square coefficient is
$4(68+729/26)/48=2497/312$.

Build and run the [standalone checker](first_last.cpp) in a directory
with a C++17 compiler:

    g++ -std=c++17 -O3 -march=native first_last.cpp -o first_last
    ./first_last

It constructs all data internally, without a solver, random seed
or floating-point comparisons. The sites use a checked, injective
index (no periodic reduction). The price totals are signed 64-bit
integers; the top masks have at most 24 bits, the fee masks 14.
The list capacity is 14 per endpoint and 28 after joining. All
necessary assertions use explicit checks independent of NDEBUG.
The checker tests this new local inequality; its global interpretation
still uses the preceding ST, BR and EC arguments. No extension
achieving the computed loss or proof of the conjectural coefficient
20 is asserted.


See also the [independently implemented enumeration and audit](../../../verification/002-exact-distance-domination/REVIEW-FIRST-LAST.md). Opposite-side doubling as in the [side transfer](../../../proofs/002-exact-distance-domination/linear-width-for-side-counterexamples.md) gives $K-4wm\ge\lceil2497m/624\rceil$ for any finite return depth and either tail at period $46m$.
