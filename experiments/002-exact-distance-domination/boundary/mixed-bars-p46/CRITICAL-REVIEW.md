# Independent replay: the two critical period-46 sparse classes

**Status: AI-REVIEWED, not formally verified.** I separately inspected
the cyclic-front estimate, canonical wall surgery and shifted terminal
charges, and independently replayed the C++ and exact-offset Python
certificates. The strip-potential worker was GPT-6.3 Astra (persistent).

The cyclic front uses a nonnegative residual for each group at the
last column of its lifted footprint, and assigns each repeated
target's price to that target's column. This is a fixed order-independent
nonnegative vector of charges, monotone under adding groups. Rotating
at a maximum prefix of the vector's deviations from the mean is valid
even with a nonpositive, rather than zero, total deviation. The
search starts from the empty family and includes every modular
placement, including placements crossing the chosen cut; it does not
assume a zero transfer frontier. For a hypothetical violating cover,
selecting a genuine witness at every hole traces a branch of its
rotated subfamilies and can never violate the prefix upper bounds.
The exact front result is \(7W_{<9}+4I\ge583\).

For H7 and V9 a strict saving forces respectively \(s\le9\), hence
true waste at most 114 and 117. The cyclic front leaves budgets no
greater than 34 and 38 for their separate deep searches. The deepest
missing-anchor surgery is performed on a multiset ledger, preserving
its price, total bar count and singleton count without demanding
center disjointness of any relaxed intermediate. The deepest anchor
test only uses occurrences already found. A quartet of eligible deep
singletons can replace one removed bar as in VFIVE; two such quartets
can replace two. There are enough distinct untouched bars reaching
the physical edge to be split, even if all original singletons are
generously allowed their three possible outer hits each. The new
anchors begin past the depth of any such edge-reaching bar. Every
deleted incidence relevant to coverage is restored or lies in the
region entirely covered by the new tail. A tangent translation
normalizes the new tail while strictly reducing the deepest missing
standard depth.

In the terminal calculation the charges are cap minus footprint
weight for each extra group, plus target weights at repeated hits.
Assigning the first to the group's last column and the second to
the target column gives another order-independent nonnegative
vector. Its total is bounded by the terminal room for any complete
cover. The front theorem is used only to bound the deep-wall budget;
the terminal search does not demand that these two rotations coincide.
The terminal rotation carries the reference phase with it, and all
46 shifted price arrays relative to that phase are checked. Caps
computed over all placements are invariant under these shifts.
Guaranteed tail groups have zero weight for each corresponding
shift and do not touch the required shallow rows.

For a real candidate, the first-nine-row branch is a subfamily.
Its prefix charge stays below the rotated ceiling and its true
waste is bounded by the full set's waste; ignoring intersections
with unselected/guaranteed groups can only lower this last charge.
The deeper extension discards the prefix restriction but keeps
the total integer price and true-waste budgets, and may select
any available group crossing the earlier boundary. Every full
candidate would provide witnesses for its additional holes.
Exhaustion excludes H7 and V9; separately verified, center-disjoint
width-four and width-three examples attain surplus 13. A locally
feasible V9 front is not presented as an admissible counterexample.
