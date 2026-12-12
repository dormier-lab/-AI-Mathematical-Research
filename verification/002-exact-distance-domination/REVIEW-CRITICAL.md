# Independent audit of CYCLE and CRITICAL

**Verdict: AI-REVIEWED, no substantive objection.** This is an
independent AI audit of a computer-assisted argument, not human or
formal verification. The first-nine-row inequality is restricted to
period 46. The sharp minima $K-4w=13$ require a periodic partition
into straight four-bars of either orientation and exactly seven
singleton groups with an H tail, or nine with a V tail. The lower
bounds survive the stated relaxation to multisets. They do not prove
the unrestricted side inequality.

## Cyclic prefix selection

The nine-row weights total 72. For the truncated footprints, charging
seven per site including exterior positions, four per singleton and
subtracting the physical weights gives the displayed nonnegative
residuals. Exterior sites count separately for every group, never
via a physical overlap term. Summing the full column charge gives
$7W_{<9}+4I-414$ because each physical target is covered at least
once. A failure of the claimed bound therefore has total at most 168.

For any fixed total budget $D$, take a maximum among the first 46
partial sums (including the initial zero, excluding the final sum)
of $46c_j-D$. A wrapped prefix starting there is the full sum plus
a difference from this maximum, hence nonpositive. This is a choice
made from the **complete** family. Residuals are assigned via a
lifted last column before reduction; multiplicity costs are located
at the actual target, not at an enumerated group's last column.
Both are nonnegative and monotone under taking superfamilies.
Consequently the chosen cut works for every subfamily of the same
cover, independently of selection order. Even identical occurrences
cause no difficulty.

In the first search every earlier column is fully covered through
depth eight, and all smaller depths in the current column are full.
Thus the sorted lower bound uses only guaranteed overlaps. A zero
price does not delete a target. Moving across a completed column
includes the next column's already paid bill, and additions write
every affected column before checking every prefix. Wrapped groups
are available from the empty state. A redundant copy cannot witness
a remaining hole, so not selecting it never excludes a true cover.

## Wall and two quartets

For an offset $(u,v)$ in a standard bar of slope $a$, the 46
residues $v-au$ are distinct. This verifies the completed pure tail
and its uniqueness of coverage. The center and footprint fluxes
are respectively $(6,69)$ in H and $(0,0)$ in V. The integral bounds
under $s<10$ are $W\le114$, $W_{<9}\ge80$
in H7, and $W\le117,\ W_{<9}\ge79$ in V9. The wall starts at
physical depth at least 10. A singleton may contribute to both
regions, but no charged **site** occurs in both. The wall allows
the full singleton stock, not just those outside the front.

The rows from $L+1$ to 15 are full using fixed anchors 1 through
18. At a deepest hole the precomputed fee is exactly the number
of new footprint hits in strictly deeper charged rows. The loop
over the current and shallower rows then charges only prior hits
there. The only omitted witnesses are the absent standard group
and copies of the already reserved groups, which cannot fill holes.
The two endpoint exchanges retain the deeper reserved groups; in
particular the inward-shifted H at $(1,0)$ is not the prescribed
H at $(1,-7)$.

The phase count excludes the depth-eligible bars already counted.
With at most nine singletons the code's floor term gives exactly
zero, one or two quartets. A positive test exhibits $k+1-q$ bars
and $4q$ singleton occurrences, $0\le q\le2$. The new tail starts
at physical depth at least four and covers all relative depths
from $L-k$ onwards, including all sites hit by the deleted deep
groups and old reserved copies. Shallower deleted common-phase
bars are restored in place; one copy per position suffices.

There are always two untouched edge-reaching bars: even nine
singletons cover at most 27 of 46 sites, and the largest number
of edge hits of a single V or H bar is respectively 10 or 7.
All anchor depths of edge-reaching groups are at most three.
Splitting $q$ such bars preserves coverage and restores the
singleton stock. The finite change to the bar count is zero
because $(k+1-q)+(N-d-1)+q=N-d+k$. The new normalized tail
strictly decreases the deepest missing depth. No step requires
the previous front singleton count to be preserved. The same
edge argument permits the missing-bar quartet regrouping.

## Terminal rotation and extension

For any subfamily of the nonreserved groups the total charge is
the sum of caps minus the price of the footprint union. Its
increment is the standalone cap loss plus the previously covered
weight in the added footprint. Each term is nonnegative. Every
positive-price site is covered without the reserved groups, since
those have zero price and all site prices are nonnegative. This
gives the complete-family upper budget from the stock caps even
when some stock is unused.

This application of the prefix argument is independent of the
front argument. If old column $y+h$ is new column $y$, the table
is read at $y+h$ and a reserved anchor is at $ax-h$. The caps are
unchanged, since the shift permutes each tangent orbit. All 46
shifts are tested, including their corresponding reserved tails.
The loss uses the full lifted footprint's last column, unlike
CYCLE's truncated one. The sorted bound uses known overlaps in
the first nine depths only. The actual debit covers all represented
depths, including earlier columns and columns across the seam.

All candidates for physical depths 0 through 17 start by depth 20
and end by depth 26. The 27-bit representation therefore accounts
for every nonnegative hit of every selected group. On finishing
the first nine rows the running prefix bill includes all 46
columns. The extension search may discard individual prefix
conditions: it retains total price, stocks and unweighted waste.
Exterior hits are billed separately on every occurrence, physical
overlaps once per new incidence. Waste is a second necessary test,
not added to the price or reduced by the earlier wall tests.
Coverage in the relevant rotation would supply an available
witness on every branch along some root-to-leaf path.

## Independent checks

The coordinator's replays of the three integer searches and the
two Python checks matched the original logs byte for byte. I
audited the proof and code, replayed the attainment and obstruction
scripts, and wrote a separate lightweight verifier. It reconstructs
the front residuals, 2,438 wall parameter/phase checks, terminal
caps and rotated zero-weight tails, and examines all rotations of
the V9 short-front obstruction. All 105 choices at its missing
target exceed the remaining price. This obstruction is not an
attaining example. The attaining disjoint constructions instead
give $(w,K)=(4,29)$ and $(3,25)$.

The independent program reads only the integer table, not proof
code. It does not duplicate the three exhaustive C++ searches.
Supply the directory containing the critical price table:

~~~sh
python3 -I -S -B check-critical.py /path/to/strip-potential | cmp - check-critical.log
~~~

