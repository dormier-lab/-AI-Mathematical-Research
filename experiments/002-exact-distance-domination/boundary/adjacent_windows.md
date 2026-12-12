# Adjacent outer windows cannot both stay cheap

**Status: AI-REVIEWED, not formally verified.** This strengthens
[the twelve-column certificate](joint_window.md) (JW). It uses the
same credits and prices, not an additional fee on top of JW. It
requires neither a fixed core nor a periodic cover. No priority claim
is made, and the sharp coefficient is not determined.

For any exact-distance-three dominating set of $M$ centers in an
$m\times n$ rectangle with $m,n\ge24$, let $G=23M-2mn$. Put
$b(t)=\lfloor(t-48)_+/24\rfloor$. Then
\[
 48G\ \ge\ 136(m+n)-391/4+408[2b(m)+2b(n)].                  \tag{1}
\]
In particular
\[
 \boxed{\displaystyle \liminf_{n\to\infty} E_n/n\ \ge\ 85/12.}
\]
We also record a separate verification at tariff 384, giving 7 in
place of $85/12$ and not needing the final obstruction in §3.

A [depth-five refinement](depth5_adjacent.md) raises this coefficient to $383/54$. This proof and its own verification remain useful independently.

## 1. Accounting at the seam

Keep JW's definition (3) of $p_j$ on the central columns
$24\le j\le\ell-25$ of each physical side of length $\ell$.
The sum of these prices over all four sides is bounded by the
left side of JW (2). In detail:

* If a group $P$ meets the outermost line, it contributes the
  fixed share $(r_P+40u_P)/|S_P|$ at each outer hit, where $r_P$
  is the original weight slack, $u_P$ is its unused credit and
  $S_P$ is the **full** outer hit set of the group.
* A top target covered by $k$ groups pays $152(k-1)$ extra.
* At every column $j$ the separate term is 111 if no group with
  minimum depth at most three covers $(j,1)$. Such a hole needs
  $(j,4)$; the corresponding group has minimum depth four and
  has enough slack to pay 111 per distinct such center.

The prices are defined on an actual finite-square or rectangle cover
and are nonnegative. They are **not** optimized separately on the two
sides of a seam. Fix two consecutive twelve-column windows, translated
to $I_0=[0,11]$ and $I_1=[12,23]$, all columns central. We prove
\[
        \sum_{j=0}^{23}p_j\ \ge\ 408.                          \tag{2}
\]
Write $P_i=\sum_{j\in I_i}p_j$ (here the subscripted $P_i$ denotes
a price, not a group). JW (4) already gives $P_0,P_1\ge152$.
Thus to disprove (2) **both** $P_i$ would have to be strictly
below $408-152=256$. Likewise to violate the tariff 384 both
would have to be below $384-152=232$.

A group hitting both windows is allowed. In its two local lists it
is charged only according to the number of hits in the respective
window, always with denominator $|S_P|$. Even when the local proofs
use different lower bounds for the same $u_P$, each is a valid lower
bound on that single fixed number, and the fractions sum to at most
one. The local rule for three consecutive singleton groups also
bounds the actual fixed shares within the window, as proved in JW §3.
It does not assume that the window controls the allocation of gifts.
The 111 charges are initially counted only at columns $1,\ldots,10$
and $13,\ldots,22$. In particular neither list spends the depth-one
hole terms at columns **11 and 12**. These two components of the
actual prices can still be counted in the joint test.

## 2. All local lists below 256

Use the [integer checker](adjacent_windows.py) with
[joint_window.py](joint_window.py) and the earlier checkers. It uses
exactly JW's list of 320 group placements, including groups extending
outside the window, and the same scaling $\operatorname{lcm}(1,\ldots,10)=2520$.
A listed group must hit the window's top line at least once. If a
center's individual footprint hits this line then its group must be
listed. This is the only inference of absence from an unlisted
center: we make no assumption that the interior or exterior of a
window is otherwise empty.

A local list represents **all** groups with a top hit in the window,
not just a minimal subcover. Since $2\cdot152>256$, there are only
two cases for a list of price below 256.

1. With no repeated top hit, cover the first uncovered column by
   a group and recurse, excluding any group intersecting the already
   covered positions.
2. With one excess incidence there is exactly one column $j$ hit
   twice, and all others are hit once. First enumerate $j$ and an
   **unordered pair** of distinct placements covering $j$. Their hit
   masks within the window must have intersection exactly $\{j\}$.
   Preselect **both**, charge 152 and both base shares, remove the
   union of the masks, and apply the no-repeat recursion to the
   rest. In particular this includes the case where a group hits
   only $j$ and would never be chosen by an unmodified first-hole
   recursion.

As in JW, selected centers cannot be shared between groups, and
ordinary adjacency is forbidden when at least one group is a bar.
All further pruning is by nonnegative lower prices: base shares,
depth-one holes at the ten strictly interior columns, the three-
singleton rule, and local bar credits. The last three rules of
JW §§2–3 still hold in the one-repeat case. They use the full list
of selected groups, not uniqueness of the top cover. In particular
the known selected set, the test for an absent potential witness in
the visible set, and the charge for a depth-one hole all remain valid.
The program stores each list whose computed lower price is below 256,
not just one representative of an apparent optimum. It does not need
each stored list to admit a global extension.

## 3. Necessary joint tests

Translate the right list by 12. If a group is in both windows, its
whole set of centers appears in both lists. Conversely, every group
on one list whose top hits meet the opposite window must be present
on the other list. Thus we match the lists by **the set of complete
groups crossing the seam**, represented by their absolute center
coordinates, not just by the positions hit. Within a matched bucket
it suffices to check pairs whose two local lower prices add to less
than the target. For each such pair:

1. Form the union of the lists, identifying identical crossing
   groups. Check the same center-disjointness and ordinary bar
   adjacency rules across the two lists.
2. At $j=11,12$, if no group in the union covers $(j,1)$, add 111.
   Justification: any possible witness of depth at most three for
   this target has an individual top hit in $[0,23]$, by JW's
   interior-column argument. A deeper witness must be $(j,4)$.
   If it belongs to a group reaching depth three, this group must
   be normal and contain $(j,3)$, so it too would be listed. Thus
   this is a genuine missing top-group hit, and we are spending
   exactly one previously uncounted component of $p_j$. These
   charges do not overlap each other or the earlier 20 hole tests.
3. Finally, if three consecutive selected positions
   $(x,0),(x+1,0),(x+2,0)$ are labeled as three singleton groups,
   at least one of the five other ordinary neighbors of the run
   must be selected. Otherwise this is a whole ordinary straight
   component of length three and was wrongly labeled. Reject a
   pair for this reason **only** when all five sites belong to
   the combined visible set but are absent from the known centers.
   No further credit is charged for this test.

The [run log](adjacent_windows.log) gives the complete count:

| Single-window branch | Nodes | Kept below 256 |
|---|---:|---:|
| No repeat | 3,614,875 | 2,817 |
| Exactly one excess incidence | 840,605 | 0 |

The smallest retained lower price is $464/3$. For the 384 target,
691 lists survive the 232 cutoff. Exactly 265 ordered pairs match
their crossing groups and have local prices summing below 384;
all 265 are ruled out by the two seam-hole terms alone. For the
408 target, all 2,817 lists are considered, yielding 990 matched
pairs below the target. The seam test eliminates 988, and the last
two are ruled out by the forced whole three-bar. This proves (2).
Run **python3 adjacent_windows.py** with no arguments to replay
both checks. The validity of JW's 152 bound is a prerequisite.

## 4. Finite and asymptotic consequences

Take $b(\ell)$ disjoint blocks of 24 central columns on each side.
Unused columns have nonnegative prices. JW §1 proves that groups
used on distinct sides cannot coincide and that the full sum
of their prices is covered by the available slack. Summing (2)
therefore gives (1). For a square $b(n)=n/24+O(1)$ and the new
coefficient is
\[
 \frac{4}{48}\left(68+\frac{408}{24}\right)=\frac{85}{12}.
\]
Taking the maximum with earlier bounds is legitimate at every
finite size. Adding their extra terms would spend the same credit
twice. The calculation does not identify any arrangement attaining
the tariff or rule out every larger value.

