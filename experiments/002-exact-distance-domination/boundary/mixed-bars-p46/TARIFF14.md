# A conserved exterior tariff for the fourteen-column front

**Status: AI-REVIEWED, not formally verified.** This strengthens
[FRONT14.md](FRONT14.md). It bounds group waste, not the center
excess with an unbounded number of exceptional centers.

Use the same physical depths, tangential coordinates, groups and
multiplicities as there. For any tangent period $p=46m$ and any
number of singleton groups, coverage of depths 0 through 8 alone
implies
$$
          98W_{<9}\ge132p,\qquad
          W_{<9}\ge\lceil 66p/49\rceil.
$$
In particular the bound is **62** at period 46. No tail assumption
or disjointness of centers is required.

## Moving only exterior charges

Index a group by its type $o\in\{V,H,S\}$, depth $d$ and tangent
anchor at the minimum-coordinate endpoint. Let $e(o,d)$ be the
number of sites of its full footprint at negative depth. At depths
$d=0,1,2$ the values are respectively $(18,10,4)$ for V,
$(9,4,1)$ for H and $(5,3,1)$ for S; all others are zero.

For a window in columns $a,\ldots,a+13$ let $j$ be the anchor
tangent relative to $a$ on the periodic lift. The role set is
$J_V=[-6,16]\cap\mathbb Z$ or $J_H=J_S=[-3,16]\cap\mathbb Z$;
all other roles have zero cost and cannot witness a target.
The nine arrays in [tariff14.py](tariff14.py) give nonnegative
integers $c(o,d,j)$ in ascending order of $j$, with zero prices
for $d\ge3$. The code verifies
$$
                 \sum_{j\in J_o} c(o,d,j)=98e(o,d).
$$
Charge every such group occurrence its role price, **instead of**
its exterior hits in the window. Keep a charge of seven per hit
above the first on the physical targets of this window. These
prices do not have to bound an individual group's local exterior
count; they conserve the sum over shifts.

Indeed, summing over the $p$ window starts modulo $p$, an occurrence
at tangent $y$ appears in role $j$ exactly once, in the window
$a\equiv y-j\pmod p$. This uses the appropriate lifted copy across
the seam. There are 23 or 20 roles per group, **not** merely 14.
Thus its total exterior price is $98e(o,d)$, while every physical
target lies in exactly 14 windows, with multiplicity unchanged
on the lift. The combined cost of all windows is exactly $98W_{<9}$.

## Local certificate

For one 14-by-9 window, the [integer checker](tariff14.py)
uses the true self-or-exact-distance-three offsets and all 720
placements hitting a target. Depths $0\le d\le11$ and roles $J_o$
are exhaustive. The recursion of FRONT14 has increment
$$
             c(o,d,j)+7|M\setminus U|
$$
for the footprint target mask $M$ and remaining holes $U$. Every
increment is nonnegative. At any first hole, a real covering family
contains at least one branch witness. An unused occurrence has
nonnegative cost and can be omitted. Sorted lists allow stopping
when the role price alone exceeds the remaining budget. There are
no caches, count bounds, overlap bans or other prunings.

The checker excludes budget 131 in 207,233 nodes and 9,191,280
branches and directly verifies a local family of cost 132. This
is a local minimum only. Summing the lower bound proves the claim.

Run `python -I -S -B tariff14.py` and compare
[tariff14.log](tariff14.log). The array was found by numerical
cut generation with an LP over role prices and local covers,
then integer rounding preserving the displayed sums. Verification
uses only the listed integer array, not the LP or a solver's status.

See also the [separate proof audit and exact replay](VFIVE-REVIEW.md).
