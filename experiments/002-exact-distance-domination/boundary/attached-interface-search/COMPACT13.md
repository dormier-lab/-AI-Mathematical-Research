# A compact dual test for an arbitrary-depth return to the bulk

**Status: AI-REVIEWED, not formally verified.** This conditional
certificate is different from the fixed-depth test in FRONT13.md.
Here the transition can have **any finite width**, but only part of
the family of fronts is excluded. It is not a determination of the
optimal boundary coefficient.

## 1. Statement

Use depth $x\ge0$ and tangent $y$. Write
$T=\{(0,0)\}\cup\{z:\|z\|_1=3\}$, so a center $u$ serves $u+T$.
Let $D$ be a dominating set on this half-plane, periodic in $y$
with period $p$ divisible by 46. Suppose that at all depths $x\ge w$
it agrees with either standard lattice of
[Das, Das and Sadhukhan, §4](https://arxiv.org/html/2607.29648v2#S4),
allowing translations and reflections. Representatives are
$ax+(8-a)y\bmod46\in\{0,7,14,21\}$ with $a=1,7$.
Write $K$ for the number of centers at depths $0,\ldots,w-1$
per period and $G=23K-2wp$. The benchmark $K=(4w+10)p/46$
is equivalent to $G=5p$.

For the application take $13\mid p$ as well. In each block of 13
columns use local coordinates with origin $(0,13j)$. The two block
types from the project's edge-charge search, as in FRONT13.md, are
$$
\begin{aligned}
 C&=\{(0,0),(0,1),(0,2),(4,1)\},\\
 A&=C\cup\{(2,7),(2,8),(4,7),(4,8)\},\\
 B&=C\cup\{(3,y):6\le y\le9\}.
\end{aligned}
$$

**Proposition.** Suppose the first five rows consist exactly of
$a_0$ blocks of type A and $b_0$ blocks of type B in arbitrary order,
so $p=13(a_0+b_0)$. Then
$$
 \boxed{26G\ \ge\ 2120a_0+838b_0.}                         \tag{1}
$$
In particular $215a_0\ge426b_0$ rules out any strict improvement.
If at least two thirds are type A, the lower bound is strictly above
the benchmark: $2\cdot2120+838=5078>5070=3\cdot26\cdot65$.
For $p=598$ it suffices to have 31 or more A blocks.
An extra $r$ centers at **arbitrary** sites in the first five rows
cost at most $320r$ on the right of (1). Thus all A blocks with up
to one arbitrary extra center per block on average are excluded too.
There is no constraint on the centers in depths $5,\ldots,w-1$.

The proof gives a linear test of **any** bottom five rows in (4)
below. There are no assumptions about block types in that general
test. One may repeat a period to make it divisible by 13 when
applying it. We do not exclude an arbitrary B-rich front.

## 2. A local allocation of overlap credits

This refines the overlap transfers in the project's split-stability
argument and its
[bulk rederivation](../../../../proofs/002-exact-distance-domination/exact-density-independent-rederivation.md);
see also [Talia, item 8](https://projectdiderot.com/papers/a8559922-da64-455a-a817-3430172cea89).
We give the local proof because the **position** of each allocated
credit, not just its number, matters here.

For a target $t$, put $m(t)=|D\cap(t+T)|$. At any target of
multiplicity at least two, create one token for each of its covering
centers, tagged by that center. There are at most $2(m(t)-1)$ tokens
there; at singly covered targets there are none. Write $h(u)$ for
the number tagged by $u$. Let
$$ H=T\cup\{z:\|z\|_1=2\}. $$
Let $e$ denote a signed coordinate unit and $e^\perp$ either
perpendicular unit.

**Allocation lemma.** For every selected $u$ at depth at least 10
one can simultaneously allocate three tokens, using each tagged token
at most once, whose target displacements from $u$ are either

1. any three **distinct** positions in $H$, or
2. the two positions $e+2e^\perp,e-2e^\perp$, one of them twice.

For centers far enough into either standard tail the allocation can
be chosen with symmetric normal-displacement counts in every layer.

Only centers near a requested allocation are needed in the argument.
All ordinary-neighbor and full-footprint tests below occur away from
the physical boundary: even a donor four steps from the middle of
a triple with a requesting endpoint has depth at least $10-1-4=5$.
A partial set of specified centers gives a lower bound on $h$ by
using just its internal intersections.

### 2.1. Low centers

Call a center bent when it has two perpendicular selected ordinary
neighbors. A center at the origin with $h\le2$ that is not bent
must start a selected chain $0,e,2e$. Indeed every unselected
ordinary neighbor needs a witness in the set $Z$ of offsets of
norm two or four. Each $z\in Z$ forces the overlap
$I(z)=T\cap(z+T)$ of size at least two. The union for two distinct
such witnesses has size at least three. With no witness all four
neighbors are selected. For any one witness with $|I(z)|=2$, the
unserved neighbors must be selected. Either they force a bend or
$z=2e$ and the intermediate $e$ is forced. The checker enumerates
all 24 offsets and all 276 pairs.

In the chain case $h=2$, and the two tokens lie at $e\pm2e^\perp$.
All other norm-two centers are excluded. A selected norm-three
center would add the origin as an overlap, also impossible. Bentness
is excluded, so only $-e$ may also neighbor the origin. These facts
exclude all further ordinary neighbors of the chain and of $-e$
if present. The whole ordinary connected component is a straight
three- or four-bar. In particular a three-bar middle has $h\ge3$.

### 2.2. Bends

A bent center with $h<3$ keeps all its own tokens and requests
one token from each of $3-h$ distinct selected neighbors. When
$h<2$ all four neighbors must be selected, by the witness test.
When $h=2$ only one neighbor is needed.

A donating neighbor is diagonal to another selected neighbor of
the requester, hence has at least six tokens. It can face at most
two such requests: perpendicular requesters would be diagonal
to each other and would each have at least six tokens. Thus it can
keep three of its own. It belongs to a nonstraight component and
is never an isolated donor or a bar member below.

Choose donations at distance two from the requester. The intersection
of the two diagonal neighbors' footprints has three such positions,
and allowing both choices of the other perpendicular neighbor gives
five when all four neighbors are present. These counts are checked
directly. Process the requests successively in the periodic quotient,
for instance by increasing depth. Each donor has at most one already
used donation. When only one token is requested, three choices suffice.
When two or three are requested, five choices suffice even after
avoiding that previous donation and up to two already assigned
positions at this requester. The donated sites are distinct and
cannot coincide with its own tokens at distances zero and three.

### 2.3. Straight bars and isolated donors

In a four-bar the internal token counts in order are $4,2,2,4$.
Each endpoint gives its adjacent inner member one token. For the
bar $(0,0),(1,0),(2,0),(3,0)$ take the token at $(1,2)$ from
the first endpoint and that at $(2,-2)$ from the last. These are
at distance two from the recipients; interchange coordinates for vertical
bars and fix the same choice throughout each orientation. Use only internal tokens, irrespective of other overlaps.

For a three-bar with no low endpoint each member has its own three.
Otherwise normalize the middle to $(0,0)$, the low endpoint to
$(1,0)$ and the other endpoint to $(-1,0)$. If the other endpoint
has $h\ge4$, it can give a token at one of their two shared sites
$(0,\pm2)$ to the low one. This is precisely the allowed repetition
in case 2 of the lemma.

If the other endpoint has $h\le3$, the middle's two lateral neighbors
need witnesses in $Z$ that neither belong to nor are ordinarily
adjacent to the component. Among eight choices on each side, the
only pair giving right-end count at most two and left-end count at
most three is $(0,4),(0,-4)$, checked by all 64 pairs. Thus the
middle has at least four tokens at $(\pm1,\pm2)$. It can give one
of those at distance two to one low endpoint, retaining three.
If **both** endpoints are low, the second gets one from an isolated
donor as follows.

Choose the witness four units from the middle in the **positive
global coordinate direction perpendicular to the bar**, and call
it $v$. The token it donates is tagged by $v$ and lies in the shared
intersection with the middle, on the second endpoint's side, so is
two steps from that endpoint. Choose the middle's own donation on
the first endpoint's side. These use distinct tagged tokens.

* The donor is isolated: adding any one of its four ordinary
  neighbors to the five forced centers raises at least one endpoint
  above two. The checker tests all four additions.
* The donor is asked at most once. A request parallel to the first
  would specify the same middle by the positive-direction rule.
  Perpendicular requests would force two perpendicular triples with
  their middles at negative coordinate offsets four from the donor.
  Their closest endpoints are at mutual distance six and create
  another overlap, contradicting the low count. This configuration
  too is checked.
* Such an isolated donor has $h\ge4$. Move it to zero and the middle
  to $(4,0)$. The latter forces two overlaps. Under a budget of
  three the only possible additional norm-two or norm-four witnesses
  are $(0,\pm2),(1,\pm3),(3,\pm1)$. Each forces a different third
  site, so at most one is present. No one of them together with the
  middle serves all four neighbors. This contradicts isolation.

Thus each donor retains at least three. All other centers with
$h\ge3$ can use their own three distinct positions. If some members
of a relevant component are shallower than depth 10, simply discard
their unneeded allocations. This completes the local construction.

## 3. Integer prices and the deep cut

Use the nonnegative integer prices $f(t)$ in the array Q of
**compact13.py** at depths $0,\ldots,9$, periodic modulo 13 in $y$.
Set $f=52$ at depths at least 10 and zero outside the half-plane.
Put
$$
 F(c)=\sum_{t\in c+T} f(t),\qquad
 L(c)=\min\{\text{total price of the three positions in an allowed packet}\}.
$$
For the first packet type take the three smallest prices in $c+H$;
for the second test eight possibilities. The integer checker gives
$$
\begin{array}{ll}
 F(c)\le598, &5\le x_c<10,\\
 2F(c)-L(c)\le1196,&x_c\ge10.
\end{array}                                                     \tag{2}
$$
Only depths 10 through 12 are nonconstant in the second comparison.
Farther in, $F=13\cdot52$ and $L=3\cdot52$ give equality.

Take a slab $0\le x<R$ of one period, cutting at least 30 layers into
the prescribed tail, beyond the nonconstant prices. Write $M$ for the
number of centers in it and $N=Rp$. In slab sums with an incidence
crossing this deep cut, counting by source or by target gives the
same result:

* For ordinary coverage the counts of each normal displacement and
  its opposite agree in each tail layer, by the symmetry of $T$ and
  the constant layer population $4p/46$.
* For assigned tokens use the four-bar rule above in that tail.
  The four translated footprints together occupy 46 distinct sites
  with all 46 distinct lattice residues, hence tile. The only
  overlaps are internal and have multiplicity two. Each bar position
  occurs $p/46$ times per layer, since the tangential coefficient is
  invertible modulo 46. The chosen transfer rule is symmetric under
  inversion about the midpoint. The checker verifies the displacement
  histograms explicitly for both orientations. Hence the numbers
  of assigned tokens with normal displacement $d$ and $-d$ agree
  in every deep layer.

In each case summing over the $|d|$ layers that can cross the cut
cancels the two fluxes; the price there is uniformly 52. This argument
does not impose a new physical boundary at the cut. In particular,
with sums over the slab and with packet source meaning its **recipient
center**, we have
$$
 \sum_{c\in D} F(c)=\sum_t m(t)f(t),\qquad
 \sum_{\substack{c\in D\\x_c\ge10}} L(c)
 \le 2\sum_t (m(t)-1) f(t).                                   \tag{3}
$$
The second inequality first bounds each packet by its actual
allocated price, then uses the token limit per target. At the physical
edge no assigned packet can reach the exterior; ordinary exterior
incidences have price zero.

## 4. A test of the first five rows

Combining (2) and (3),
$$
 \sum_t f(t)\le
 \sum_{c\in D} F(c)-\tfrac12\sum_{\substack{c\in D\\x_c\ge10}}L(c)
 \le598 M-\sum_{\substack{c\in D\\x_c<5}}(598-F(c)).
$$
The sum of $f-52$ over 13 columns is $-2664$. Also $23M-2N=G$,
as each added tail layer contains exactly $4p/46$ centers. Since
$598=26\cdot23$, the general inequality is
$$
 \boxed{26G\ \ge\ -2664\,p/13+
             \sum_{\substack{c\in D\\x_c<5}}(598-F(c)).}         \tag{4}
$$
The right side only inspects the first five rows. All eight sites
of type A have $F=0$. For type B, six have $F=0$ and the two sites
$(3,7),(3,8)$ have $F=641$ each. Thus the per-block contributions
including the offset are 2120 and 838, respectively. The least
price $598-F$ of any extra site in these rows is $-320$. This proves
all claims in §1.

## Reproduction

See the [independent reviewer’s proof audit and checker](../../../../verification/002-exact-distance-domination/REVIEW-COMPACT13.md).

Run **python -I -S -B compact13.py** and compare standard output with
**compact13.log**. No solver or external file is required. The exact
array has only 130 entries. The optional **discover_compact13.py**
uses SciPy/HiGHS to search for fractional prices maximizing the
two-A, one-B mixture, by expressing the sum of the three smallest
values $q_i$ as $\max_s(3s-\sum_i(s-q_i)_+)$ and separately testing
all repeated-position packets. Its output is rounded after multiplying
by 26. Only the integer prices and the displayed mathematical argument
are used, not LP optimality.
