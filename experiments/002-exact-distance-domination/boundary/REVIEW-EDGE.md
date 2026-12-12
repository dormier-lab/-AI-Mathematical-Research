# Independent review: five-column edge charge

**Verdict: AI-REVIEWED, no substantive objection.** This is an independent
AI mathematical and computational check of the conditional chain
split stability → boundary reserve → five-column edge charge, not human
review or formal verification. The bound is unconditional on the
configuration: $\liminf E_n/n\ge199/33$, not a proof of 20.

## Accounting audit

* The new reserve adds one **once per boundary singleton**, including
  at corners. At depth zero, a missing existing ordinary neighbor
  forces at least a sixth credit (23 neighbor/witness choices in the
  half-plane). Otherwise all existing neighbors are selected, with
  two perpendicular ones even at a corner. A new requester with five
  credits is still below six. Two perpendicular requesters are thus
  impossible, just as in the original transfer rule. Any bent request
  at a donor on this side forces a selected diagonal whose normal
  coordinate relative to the donor is $+1$: the outward choice is
  outside. Either inward diagonal gives at least nine credits before
  at most two payments. Isolated three-bar donors are separate and
  keep six on the edge by the previous reserve bound.
* Fix the original simultaneous payment scheme with those additional
  requests. If $a_P$ is total credit received by group $P$ after
  transfers, including its assigned triple claims, and $J_0$ is
  unclaimed triple credit, then
  \[
  U=J_0+\sum_P(a_P-3|P|-g_0(P)).
  \]
  All summands are nonnegative. Every distinguished A or B in the
  contradiction retains a whole **net** extra unit. Hence the number
  of distinct such groups is at most $U$. Overlaps credited at two
  different centers count separate incidences in the identity;
  nothing requires disjoint witness sets. Pay only once for the union
  of each group's marks. Multiple markings of a column can only
  overpay. The other two kinds of charge in (2) are separate.
* A paying outer hit has tangential distance at least 22 from either
  end. Its entire group footprint is at least 13 from adjacent sides
  and at most 9 in depth, hence at least 14 from the opposite side.
  A second side cannot spend the same group, and the corner table
  is never used in this charge. If the side length is at most 48
  it has no central columns to charge.

## Five-column audit

A four-bar meeting the center of the window leaves a nearest outside
target within two steps. The only possible cheap group next to its
end is an A at tangential distance two from that end. Its selected
site gives the end a new overlap, not one forced internally. The
bar has no external payments.

In the A case, reflecting the tangent as needed gives two selected
A sites at $e-1,e$, with the window center $j=e$ or $e+1$.
Thus $e-1$ through $e+2$ all lie in the window. A B covering $e+2$
would have to begin there and meet the contact rule; an A covering
it must be at $e+3$. Depth-one centers over $e-1,e$ would hit
$e+1,e+2$ respectively; depth-three centers would hit their own
columns. The former are not cheap and the latter cannot belong to
a four-bar at ordinary distance one from an A. Further depth-two
centers at $e-2,e+1$ duplicate hits at $e-1,e$. The endpoint is
therefore not isolated and its only neighbor is not bent. It pays
nothing. Choosing a witness for each missing neighbor, allowing
repetitions, gives minimum credit six over 880 triples, with 11
minimizers.

As a check independent of that case split, **check-edge.py** generates
every exact cover of the five outer targets by the seven possible
A placements and eight possible B placements meeting the window.
It excludes a touching or overlapping B and imposes no extra
component constraints on A. Any other center hitting a target in
the window is absent by uniqueness of the covering group. This
relaxation has 12 covers. In eight the selected centers alone force
a surplus on a B. In the remaining four, a pair with all other
neighbors excluded has an endpoint with at least six credits for
every possible witness triple. No assertion of global realizability
of the 12 covers is needed.

## Reproduction

The following three original replays matched their logs byte for byte
in the proof directory:

~~~sh
python3 -B split_stability.py | cmp - split_stability.log
python3 -B boundary_reserve.py | cmp - boundary_reserve.log
python3 -B edge_charge.py | cmp - edge_charge.log
~~~

Independent run from the review directory, Python 3 (assertions on):

~~~sh
python3 -I -S -B check-edge.py | cmp - check-edge.log
~~~

This second checker imports no proof code. It reconstructs witness
spheres, all 20 tariff entries, the 12 local covers and
$4(68+48/11)/48=199/33$ exactly. The simultaneous-accounting and
geometric scope arguments above remain mathematical obligations,
not conclusions inferred from sampling or from finite box optima.

