# Independent review: compact13 arbitrary-depth front test

**Verdict: AI-REVIEWED, no substantive objection.** This is an
independent AI audit of COMPACT13.md and compact13.py, not a human
review or a machine formalization. Inequality (4) applies to a
tangentially periodic half-plane cover with a standard tail after
**some finite depth**. Use a period divisible by both 46 and 13.
The sharper numerical statement (1) assumes the indicated first
five rows. It is not a bound of $5p$ for all such covers.

## Transfer audit

Use the ordered pair (tagging center, target) as the identity of
each token. Two different tags at the same target are separate and
legal: for multiplicity $m\ge2$ there are $m\le2(m-1)$ tokens.
Demanding three distinct *target sites* at one recipient is stricter
and is needed for the price comparison, except for the explicitly
priced repeated pair.

* An unselected ordinary neighbor of a low center requires a
  norm-two or norm-four witness. Rechecking all neighbor subsets
  with at most two overlaps gives precisely the eight oriented
  non-bent chains, counting both choices for the optional opposite
  neighbor. No further extension of these components is possible.
* For bent requesters each donating neighbor is in that same
  nonstraight ordinary component. It has at least six raw tokens
  and at most two requests. In fact the sets of raw tags available
  for **opposite** requests to the same donor do not intersect:
  a norm-three displacement from the donor that is at distance two
  from one requester points strictly towards it along their axis.
  There are at least three eligible positions per donor. At each
  recipient choose successively, avoiding at most two already used
  positions, all at radius two and thus distinct from its raw ones.
  This also works for the periodic quotient, whose circumference
  exceeds every local comparison.
* A four-bar's two internal transfers use distinct endpoint tags
  and place the new tokens at distance two from the recipients.
  For a three-bar, an endpoint with at least four tokens can donate
  a shared site to the low endpoint. The latter keeps its two tags
  at $e\pm2e^\perp$ and receives another tag at exactly one of
  those sites. Both multiplicity choices are priced. When neither
  endpoint can pay, the 64 lateral pairs leave just the two axial
  witnesses. A middle donation uses one of four raw tokens. If
  both endpoints are low, the second donation uses a different tag
  from the isolated witness, landing at distance two from its
  recipient. Both recipients' raw tokens are at radius three.
* Translate a possible isolated donor to $(0,0)$. The positive
  direction convention permits only middles $(0,-4),(-4,0)$,
  with the bar direction already determined by each middle.
  If both are present, endpoints $(-1,-4)$ and $(-4,-1)$ have
  a shared site $(-1,-1)$, new for the first endpoint whose two
  mandatory overlaps lie at $(0,-2),(0,-6)$. This contradicts
  both endpoints being low in the first bar. Each of the donor's
  four possible ordinary neighbors also raises a low endpoint
  above two. Hence this donor is isolated and cannot participate in
  a bend or a three- or four-bar transfer. Independently choosing
  one witness for each of the isolated donor's remaining three
  neighbors gives 1,728 triples, with raw minimum four. This
  suffices for the unique payment and its own three tokens.
* Only requested components near depth at least ten matter. Their
  witnesses used as donors have depth at least five, so no missing
  ordinary neighbor or physical-edge truncation invalidates the
  tests. Surplus allocations to shallower members may be dropped;
  no center there needs its own packet for (2).

## Truncation and prices

For an assigned packet the directed incidence runs from the
**recipient** $c$ to the target $t$, not from the tagging center.
The difference of source- and target-truncated price sums is exactly
\[
  \sum_{(c,t)} f(t)\bigl(1_{x_c<R}-1_{x_t<R}\bigr).
\]
Only displacements of magnitude at most three meet the deep cut.
In the pure tail take the same four-bar convention everywhere
(interchange axes for the other orientation). Each bar position
has $p/46$ representatives in every layer. For normal shift $d$,
the $|d|$ layers crossing the cut have the same counts as those
for $-d$, and all their target prices are 52. This gives zero net
flux for packets and, separately, for ordinary coverage. On the
target side of the identity, the global tag limit holds even for
tags coming from across the cut. The lower physical edge contributes
no packet crossing and ordinary exterior terms have price zero.
No overlapping boundary claims or assumption of an artificial
second edge is needed.

The independent checker reconstructs connected bars on the
46-cylinder and computes both fluxes on a cut for all eight signed
coefficient pairs. Translation along the tangent supplies every
phase and larger periods are repetitions in the tail. It also
checks all three-element subsets of the 21 allowed sites, both
repeated multiplicities in all directions, and the tariff sum.
The offset is $-2664$, gains are $2120,838$ and the worst extra
site contributes $-320$. Thus $26G-26(5p)\ge430a_0-852b_0$
in the exact two-type case. This excludes the stated mixtures
but not all B-rich fronts or all boundary shapes.

## Reproduction

The original replay matched compact13.log byte for byte:

~~~sh
python3 -I -S -B compact13.py | cmp - compact13.log
~~~

From the audit directory, replace the argument with the path to
the original checker. The audit imports no proof functions and
reads only the literal array Q.

~~~sh
python3 -I -S -B check-compact13.py ../../experiments/002-exact-distance-domination/boundary/attached-interface-search/compact13.py | cmp - check-compact13.log
~~~

