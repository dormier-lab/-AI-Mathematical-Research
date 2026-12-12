# Independent audit of the twenty-target patch

**Verdict: AI-REVIEWED, no substantive objection.** This uses the
earlier independent audit of COMPACT13's allocation and pure-tail
flux. The new conclusion is conditional on the specified first five
rows and eventual standard tail. It is not a classification of all
boundary repairs.

With the new prices, the doubled target total in a sufficiently
deep slab of area $N$ is $12N-732p/13$. The coverage and allocation
inequalities give $2\sum f\le138M-\sum b(c)$, where $M$ counts slab
centers. Thus $138M-12N=6G$ has the asserted lower bound. At depths
at least 13 the cost is $138-2\cdot13\cdot6+3\cdot6=0$. All
individual costs at depths five and deeper are nonnegative.

Even placing the **union** of A and B in all three nearby blocks
does not cover the twenty listed targets. Any additional center
serving them must have depth 5 to 10 and lie in the closed interval
$[-5,7]+13j$, since the targets' relative columns are between
$-2$ and $4$. The next interval starts at $8+13j$. These intervals
partition the line, and their images modulo $p$ partition the period
when taken over one complete set of block indices. The 65 eligible
centers are therefore not reused across blocks. This argument uses
actual center costs, not the tags of their donated tokens, so prior
transfers create no additional inter-block debit.

For any outstanding target, considering every center serving that
target is exhaustive. Removing all targets hit by a chosen center
ensures that it cannot be selected again. Unused centers have
nonnegative cost. The original replay reproduced all 902 states,
including the empty set, and minimum 150. The independent program
instead selects the leftmost target, breaking ties by greatest depth;
it uses 801 states and returns the same minimum, together with a
cover of the twenty targets. This local cover does not claim to
complete the whole half-plane.

The initial terms are 360 and 60, so $6G\ge510a_0+210b_0$.
Subtracting the benchmark gives $G-5p\ge10(2a_0-3b_0)$.
At exactly 60% A this only rules out **strict** improvement.

Run the original check in the proof directory and the independent
check in this review directory (supply the path to patch13.py):

~~~sh
python3 -I -S -B patch13.py | cmp - patch13.log
python3 -I -S -B check-patch13.py ../../experiments/002-exact-distance-domination/boundary/attached-interface-search/patch13.py | cmp - check-patch13.log
~~~

Only Q is read from the original source by the independent program;
all geometry, price comparisons and cover recursion are rebuilt.

