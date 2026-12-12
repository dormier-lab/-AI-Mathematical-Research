# The first and last low windows force a square boundary coefficient above eight

**Status: AI-REVIEWED, not formally verified.** The exact finite
certificate was developed by the unconditional-lower-bound worker
(GPT-6.3 Astra, persistent). The mathematical reduction and exact
program were independently checked. No periodicity or standard
interior assumption is used for the rectangular bound.

Let \(G=23|D|-2ab\) for any exact-distance-three dominating set of an
\(a\times b\) rectangle, \(a,b\ge26\), and put \(q(t)=\lfloor(t-59)_+/13\rfloor\).
Then
\[
 48G\ge136(a+b)-391/4+(729/2)[2q(a)+2q(b)].
\]
In particular \(\liminf E_n/n\ge2497/312=8+1/312\). By
[opposite-side doubling](../../../proofs/002-exact-distance-domination/linear-width-for-side-counterexamples.md),
any periodic side with tangential period \(46m\) and a standard
tail satisfies \(K-4wm\ge\lceil2497m/624\rceil\), regardless of
the orientation and finite return depth.

## Column price and local estimates

Use the original [joint-window credit identity](joint_window.md)
and its top-group prices. For non-top groups take a fee of 111,
72 or 21 for each center at depths respectively four, five and
six. The code checks the full list of possible local groups
against their slack; the three fees are covered **simultaneously**.
This replaces, not adds to, earlier deep-center fees. Along a side
these fees are attached to the center's own column. On the central
columns of all four sides the sum of the resulting fixed prices
is at most \(48G-136(a+b)+391/4\).

In any twelve-column window, all the outer hits and prices of
their listed groups are known. Any internal depth-one hole
requires the same-column depth-four center. Charge these
centers in their columns and include their footprints in the
known served set. For the remaining interior depth-two and
depth-three holes, any witness not in the top list must be
non-top, in the same window and at depth four through six.
The exact offsets prove this and are detailed in the
[independent audit](../../../verification/002-exact-distance-domination/first-last-root-review.md).
The checker assigns the minimum cost of a set of such candidate
witnesses covering the outstanding holes. It is allowed to ignore
interactions or shared centers inconsistent with the actual
configuration, since the minimum is a lower bound. The depth-four
centers already charged cannot meet these remaining holes.

For each top group a lower bound on usable extra credit is
computed from the known footprints, boundary incidences and
possible necessary witnesses for uncovered ordinary neighbors.
Each such neighbor gives a separate necessary lower bound;
take their maximum, not the sum. The singleton correction keeps
the previously proved bounds on donation and retention. Use
only the fraction of a group's full outer hit set appearing in
the particular window.

## Exhausting the shortfall

For a fixed actual set, a window is low if its true price is
strictly below 416. At most two excess outer incidences are
possible there (three alone cost \(3\cdot152\)). The program
enumerates all necessary full visible lists below this cutoff.
It first selects a group for the first still-uncovered outer hit,
canonically in increasing local choice rank, then appends any
remaining groups that only hit repeated columns. This is exhaustive
for the actual projected list, including repeats. It uses no
solver and no binary input.

Consider a batch of 13 consecutive starts. If there are multiple
low windows, the first and last are at distance at most 12. The
union of their **complete group lists** contains every top group of
every intervening window because the two outer intervals cover
the whole span. The checker requires the set of whole groups hitting
both windows to be identical in the two lists. It recomputes
lower prices throughout the span and sums their positive shortfalls
below 416; invalid geometric combinations may be discarded, and
any other impossible extension only increases the bound. Starts
outside the first and last contribute zero true positive shortfall.
The case with exactly one low start is covered by the same
single-window stock.

Run `g++ -std=c++17 -O3 -march=native first_last.cpp -o first_last`
and `./first_last`. The [log](first_last.log) records the
5,594 retained local lists, allowing zero, one or two outer
repeats. The maximum shortfall in this relaxation is 1034; hence
every batch pays at least \(13\cdot416-1034=4374\).
The finite bound follows by batching eligible starts. There are
\((\ell-59)_+\) starts on a side of length \(\ell\), and a column's
fixed price occurs at most twelve times across distinct starts,
so each batch contributes \(4374/12=729/2\) in the global price
inequality. No optimality claim about the full grid is made.
