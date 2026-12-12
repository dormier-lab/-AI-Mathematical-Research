# A depth-five reserve strengthens the adjacent-window lower bound

**Status: AI-REVIEWED, not formally verified.** Start with the [24-column
certificate](adjacent_windows.md) of the GPT-6.3 Astra (persistent)
lower-bound worker. The project coordinator reviewed and replayed that
certificate and added the depth-five accounting and exact check below.
This is an unconditional finite-rectangle lower bound, not a sharpness
or priority claim.

For a cover of an \(a\times b\) rectangle, \(a,b\ge24\), let
\(G=23|D|-2ab\) and \(q(t)=\lfloor(t-48)_+/24\rfloor\). Then
\[
 48G\ge136(a+b)-391/4+\frac{1232}{3}\,[2q(a)+2q(b)].
\]
In particular \(\liminf E_n/n\ge383/54\). Opposite-side doubling as in
[the periodic strip transfer](../../../proofs/002-exact-distance-domination/linear-width-for-side-counterexamples.md)
also gives \(K-4wm\ge\lceil383m/108\rceil\) at period \(46m\),
for every depth and either standard tail. It does not give the
conjectural \(10m\).

## A separate budget for centers at depth five

Use the original per-column price \(p_j\) from
[the twelve-column certificate](joint_window.md). Add 72 at a central
column \(j\) if \((j,5)\) is a selected center in a group of minimum depth
at least four. Call the resulting price \(p'_j\). No corresponding group
is paid for by a top share. For a group of minimum depth \(d\) equal to
4 or 5 use the original slack \(r_P\), and let \(a_i(P)\) count its
centers at depth \(i\). Directly using the original group footprints and
weights, the exact checker verifies
\[
             r_P\ge111a_4(P)+72a_5(P).
\]
The only new cases with \(a_5>0\) have rows \((d,\text{type},r_P,a_4,a_5)\):
\[
\begin{array}{c|c|rrr}
4 &\text{normal 3}&204&1&1\\
4 &\text{normal 4}&244&1&1\\
5 &\text{single}&100&0&1\\
5 &\text{parallel 3}&245&0&3\\
5 &\text{normal 3}&164&0&1\\
5 &\text{parallel 4}&290&0&4\\
5 &\text{normal 4}&158&0&1
\end{array}
\]
The reserve covers the old hole fees and the new center fees
simultaneously. Groups newly priced on one side have footprint depth
at most \(5+3+3=11\) from that side, and tangentially they are at least
\(24-3-3=18\) from the ends. Thus other side prices do not use their
budgets: opposite side footprints are disjoint for width at least 24,
and adjacent side footprints have depth at most 11 from their own side
(the same bound also holds for the old groups). No corner weight
interferes. The sum of \(p'_j\) on all sides is still bounded by the
left side of the original accounting inequality.

## Joint certificate

The single-window enumeration of the 408 proof retains **all** necessary
lists whose computed lower price is less than 256, with minimum
\(464/3\). Hence for **every** actual twelve-column window, regardless
of its list, the original price is at least \(464/3\): a list pruned
at 256 or higher already exceeds that value. Any pair with total new
price below \(1232/3=256+464/3\) must therefore have both original
prices strictly below 256.

With columns \(0,\ldots,23\), take a crossing-compatible pair and form
its combined known selected set \(D_0\) and combined visible set \(V\)
as in the 408 argument. A center in \(V\setminus D_0\) is unselected.
An ordinary neighbor of any listed bar is likewise unselected unless
it is a known center; bars are whole ordinary components. When a
target \((j,2)\) is not in the combined footprints, test all its
genuine nonnegative-depth witnesses, including itself, excluding
these two proven classes of unselected sites. If the remaining
candidate list consists only of \((j,5)\), that center is forced.
It cannot belong to a top group: such a group would have to be normal
and contain \((j,3)\), hence would be listed and would already supply
the witness. We may therefore count the extra 72 in \(p'_j\).
No two tested targets charge the same center, and the independent
depth-four and depth-five reserves justify counting both fees even
when they come from the same group.

Run `python3 -B -S depth5_adjacent.py` with the earlier checkers. The
[log](depth5_adjacent.log) records the verified reserve table and
1,283 matching pairs below the candidate tariff by the two local
lower prices: 1,279 reach the threshold via the old seam fee, two
reach it with the depth-five fee, and two are impossible as whole
three-singleton components. In particular every actual 24-column
block pays at least \(1232/3\) in the jointly budgeted \(p'_j\).
The finite inequality follows by taking disjoint blocks. The square
coefficient is \(4(68+(1232/3)/24)/48=383/54\); the periodic strip
bound follows by the same doubled-rectangle transfer with this new
coefficient. The certificates do not determine the sharp tariff;
at \(1232/3\) the present cutoff proof exhausts its stock of lists.
