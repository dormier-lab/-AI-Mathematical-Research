# A cyclic first-nine-row potential at period 46

**Status: AI-REVIEWED, not formally verified.** This is a period-46
front estimate, not the unrestricted side inequality. It has no
bound on the number of singleton groups.

For any period-46 half-plane cover of physical depths $0,\ldots,8$
by straight four-bars (either orientation) and singleton centers, let
$I$ count the singleton groups of depths $0,\ldots,11$ per period.
As in [FRONT14.md](FRONT14.md), let $W_{<9}$ be exterior incidences
plus overcoverage at depths 0 through 8. Count separate group
occurrences even with coincident centers, but use the **union** of
the actual self-or-distance-three hits within a group. Then
$$
                  7W_{<9}+4I\ge583. \tag{1}
$$
In particular $I\le9$ implies $W_{<9}\ge79$, and $I\le7$
implies $W_{<9}\ge80$. The restriction to period 46 is essential
to this verification; it is not an assertion about all multiples.

## 1. An order-independent charge

Write $P=46$ and take $x$ for inward depth and $y$ for tangent.
A V bar runs parallel to the side from $(d,j)$ to $(d,j+3)$;
an H bar runs from $(d,j)$ to $(d+3,j)$; S is a single center.
Form each footprint by translating the centers by
$T=\{(0,0)\}\cup\{(a,b):|a|+|b|=3\}$ and taking the union.
For a group $G$ at anchor depth $0\le d\le11$, let $F_G$ be
this footprint truncated to $x<9$, **including** negative depths.
Groups starting deeper have no such hits and are immaterial.
Put
$$
 z=(27,3,0,7,7,7,7,7,7),\qquad
 r(G)=7|F_G|+4\mathbf1_{G\text{ singleton}}
         -\sum_{(x,y)\in F_G,\ x\ge0}z_x .
$$
These residuals for $d=0,\ldots,11$ are all nonnegative:

|group|residuals|
|---|---|
|V|0, 6, 10, 0, 58, 28, 0, 0, 0, 0, 0, 0|
|H|0, 5, 16, 27, 25, 7, 0, 0, 0, 0, 0, 0|
|S|1, 11, 0, 6, 22, 11, 4, 4, 4, 4, 4, 4|

Assign $r(G)$ to the last column $\ell(G)$ of the **lifted**
truncated footprint: form the offsets at tangent zero before
projection, take their largest tangent $h$, then use
$\ell(G)=(j+h)\bmod46$. Changing the lifted anchor by a multiple
of 46 changes nothing. All offsets are in $[-3,6]$, hence no
distinct hits of a single group at the same depth are identified
by projection. This rule commutes with tangential rotation even
for groups crossing the seam.

For any subfamily $A$ let $\mu_A(x,y)$ count the group occurrences
of $A$ hitting $(x,y)$, and define the column charge
$$
 c_y(A)=\sum_{G\in A:\ell(G)=y}r(G)
       +\sum_{x=0}^8 z_x\max(\mu_A(x,y)-1,0).
$$
**Only the group residual** is charged in its last column.
**All repeated hits are charged where they occur.** In particular,
there is no choice of which covering group counts first. The
formula is independent of enumeration order, componentwise
nondecreasing under addition of groups, and equivariant under
rotation.

For the full family $A$ the targets are covered, so
$\sum_G|F_G|=9P+W_{<9}$ and $\sum_x z_x=72$. Cancelling
the terms $\sum_{x,y}z_x\mu_A(x,y)$ gives
$$
 \sum_y c_y(A)=7(9P+W_{<9})+4I-72P=7W_{<9}+4I-414.
$$

## 2. Choosing a cut before enumerating

If (1) fails the integer total is at most 168. Some rotation then
satisfies
$$
    P\sum_{y=0}^{k-1} c_y(A)\le168k
                  \qquad(1\le k\le P). \tag{2}
$$
Indeed, form the partial sums of $Pc_y(A)-168$ starting with zero.
Choose an index in $0,\ldots,P-1$ where a maximum occurs, and
start at that index. All nonwrapping prefixes have nonpositive sum
(the complete sum is nonpositive), and a wrapping prefix only adds
the nonpositive complete sum to a difference from the maximum.
The full charges are fixed **before** choosing the cut. The
rotated family remains an allowed configuration because the
front estimate does not prescribe a tail phase. Every subfamily
of this rotation satisfies (2) as well.

## 3. Exhausting the rotated families

The [integer checker](cycle.cpp) takes all $3\cdot12\cdot46=1656$
group placements, including their full projected footprints.
It starts with the **empty subfamily**, not a transfer state which
supposes that no groups cross the cut. Every placement can serve
any hole in its footprint. When selected, it writes hits in all
affected columns at once, including both ends of a wrapped
footprint, and pays its residual exactly once. A hit in a previously
covered physical site increases its own column charge by $z_x$;
a first hit costs nothing. At depth two, a zero-weight site must
still be covered.

Choose the least column $j$ with a hole, and the least such depth
$i$ in it. For each placement covering that target, columns less
than $j$ are already full, so its increment in the prefix through
$j$ is exactly
$$
 \sum_{y<j}\bigl(\mathbf1_{\ell(G)=y}r(G)
                 +\sum_{x:(x,y)\in F_G,\ x\ge0}z_x\bigr)
 + \mathbf1_{\ell(G)=j}r(G)
 + \sum_{x:(x,j)\in F_G,\ 0\le x<9,\ \mu(x,j)>0}z_x .
$$
In the last term, restricting to $x<i$ gives a lower bound,
used to sort the list and break when even that bound exceeds
the remaining prefix budget. The code checks the exact increment,
updates the entire projected family and checks (2) for **every**
prefix before recursing. No cache or assumed limit on $I$ is used.

A full hypothetical cover satisfying (2) always contains a witness
for the next hole. Its corresponding branch stays a subfamily and
cannot be cut. Redundant copies need not be selected. The recursion
strictly decreases the number of holes. Failure after 10,258,156
nodes and 97,322,132 branches therefore proves (1).

Run the following and compare [cycle.log](cycle.log):

```sh
g++ -O3 -march=native -std=c++17 -Wall -Wextra -pedantic cycle.cpp -o cycle
./cycle > cycle.replay
cmp cycle.replay cycle.log
```

See also the [separate proof audit and exact replay](CRITICAL-REVIEW.md).

A [second independent review](../../../../verification/002-exact-distance-domination/REVIEW-CRITICAL.md) separately checks residues, geometric replacements, every shifted price array, and the explicit blocked extension.
