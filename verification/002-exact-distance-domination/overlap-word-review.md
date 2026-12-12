# Independent replay of the sliding-window certificate

**Status: AI-REVIEWED, not formally verified.** The unconditional lower-bound
worker (GPT-6.3 Astra, persistent) developed the sliding-window argument.
I independently replayed the full run with standard-library Python 3:
`python3 -B -S overlap_words.py` matches the archived output byte for byte.
I also independently checked the witness visibility, pricing and aggregation.

Let the true common price at a column include 111 for every selected
non-top center at depth four and 72 for every such center at depth five,
in addition to the prior top-group terms. The already verified
\(111a_4+72a_5\) reserve is enough; these charges replace, not add to,
the earlier 111 charge on a depth-one hole. For a 12-column window
the prior lower price already accounts for exactly its forced list
\(D_4\) of depth-four witnesses at the ten strictly interior columns.
If a target \((j,2)\), \(2\le j\le9\), is not covered by the top lists
or this known list \(D_4\), any depth-\(\le3\) candidate would have its
individual footprint meet the outer window (I verified all eight cases
using the true offsets), so it cannot be selected. The only other
candidates are \((j\pm1,4),(j,5)\); if any one were in a top group, that
same-column normal group would contain depth three, hit the outer
window, and already cover the target. Thus there is at least one
further non-top center not in \(D_4\), worth at least 72. Charge it
only once within the window, whatever the number of unserved targets.
This is a lower bound on shares of a single common price.

Every deficient window (true price below 256) has a stored low list
of the 24-column certificate and exactly one group per outer target.
Its word records that actual group by its type, orientation, depth and
anchor relative to the target. Two physically overlapping deficient
windows necessarily give the same label at every shared target.
Ignoring nondeficient windows and not propagating their constraints
can only increase the allowed shortfall. In the increasing chain of
deficient starts, matching every consecutive suffix/prefix is necessary.
The integer DP maximizes an upper bound on this chain's total shortfall
across a block of 13 starts. It may keep impossible configurations,
which cannot invalidate the lower bound. No claim is made that the
type B word pattern extends to a legitimate optimal cover.

For a physical side of length \(\ell\), there are
\((\ell-59)_+\) starts for whole twelve-column windows entirely within
its \((\ell-48)_+\) central columns. Group these starts into blocks
of 13; different resulting 24-column spans may overlap. The sum of
their window costs is at most 12 times the sum of the common column
prices, because each fixed column is in at most twelve of the
distinct windows. Thus one may add \((9152/36)\lfloor
(\ell-59)_+/13\rfloor\) to the base accounting per physical side,
giving \(176/9\) extra price per length asymptotically. This is
why summing the word certificates does not spend the original
group reserve more than once.
