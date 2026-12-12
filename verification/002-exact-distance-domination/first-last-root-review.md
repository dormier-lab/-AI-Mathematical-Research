# Coordinator audit: first and last deficient windows

**Status: AI-REVIEWED, not formally verified.** I independently built
the exact C++ program with assertions enabled and replayed the full
integer enumeration. This is separate from the additional research
worker's audit. The author of the certificate is the unconditional
lower-bound worker (GPT-6.3 Astra, persistent).

* The depth-four, -five and -six tolls belong to non-top groups and
  use the same explicitly checked slack, not a second copy of it.
  I independently generated all true witness offsets for the
  24 strictly internal shallow targets. Every possible witness at
  depth at most three is visible on the outer row. Every deeper
  candidate has depth 4 through 6 and an interior column. If such a
  center belongs to a top group, that group contains its depth-three
  position in the same column and must be listed.
* The forced depth-four centers from depth-one holes are charged
  once in their columns. Their footprints are put into the known
  covered set before testing depth-two and -three holes. The finite
  set-cover pricing ignores further constraints on deeper witnesses,
  so it cannot overestimate the unused deeper tolls. Two different
  sliding windows may price the same center, but they are bounding
  different sums of the **same fixed column prices**; global
  averaging divides by the maximum window multiplicity of 12.
* An actual outer group list is retained by the first-hit recursion
  followed by extra groups. The canonical first available group
  meeting the first unfilled target may be used for any actual list.
  Groups not chosen at a given step that precede this canonical
  choice are absent from this actual list. Any remaining groups
  after the last first-hit choice meet only filled targets and can
  be appended in index order. Pruning during enumeration uses only
  base shares and irrevocable repeated-hit costs; it does not prune
  further possible groups merely because the current list has
  costly holes.
* The first and last low windows have start distance at most 12.
  Their outer intervals cover the entire span of intervening
  windows. Therefore their combined *whole-group* lists contain
  every group any intervening outer target can see. Using identical
  crossing-group identities is necessary, independently of whether
  the two outer intervals overlap. The estimate recomputes each
  intervening price from the union. The upper bound on the sum of
  positive shortfalls also allows expensive intervening windows,
  so no claim is needed that each of them is low.
* A possible witness chosen for a missing ordinary neighbor just
  supplies an individual lower bound on overlap credit. Taking the
  maximum of these necessary bounds, never their sum, avoids
  assuming different neighbors have independently available
  additional contributions. The singleton retained-credit formula
  follows the existing at-most-two-donation and donor-credit
  estimates; it does not assume that a nonisolated group has no
  outgoing transfers.
* In the global accounting the four strips have disjoint group
  budgets: central columns are at least 24 from each end, and the
  largest priced depth-six-group footprint reaches at most
  depth 12. Dimensions at least 26 are used. Distinct starts
  yield at most 12 charges per physical column before division.

The exact maximum shortfall is 1034 in the finite relaxation,
at endpoint separation nine. Consequently 13 windows have total
price at least \(13\cdot416-1034=4374\). With 13 starting indices
per batch and at most 12 hits per column, this gives the extra
asymptotic tariff \(4374/(13\cdot12)\) per length, and the square
coefficient \(4(68+4374/(13\cdot12))/48=2497/312\). Opposite-side
doubling gives a surplus of at least \(\lceil2497m/624\rceil\)
per period \(46m\), including at least five at period 46.
