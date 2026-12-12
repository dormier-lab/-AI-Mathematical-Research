# Independent AI review: widths seven and eight

**Status: AI-REVIEWED for the restricted width-7/8 result only.** This is
a mathematical/code review plus a changed-order rerun, not a human review,
a formal proof or a statement about unrestricted domination.

Reviewed on 2026-12-12: the **DEEPER.md** argument and **deeper.cpp**
(SHA-256 **1460bcdde762c5879d49290c58b2bc0d987d50135b59b8fba904424b0a07ac31**)
with **deeper.log** (SHA-256
**d8f82993a0d65f25f8a8d51b3286a68b567623997692d3ac2c16bbeec9ac7c66**).
The original log reports full normalized-vector equality at the third pass
and increments 38 and 42, not merely two equal scalar differences.
I found no substantive defect.

## Review of the reductions

1. **Singletons.** A due singleton forces its own event. For any due
   clause touching a forced event, that event is either inside the scan
   or to its left, never to its right. Charging all in-scan forced
   centers and removing their incident clauses is therefore valid even
   with the free-cut convention.
2. **Implication.** For two unmet clauses with nonempty future lists
   $X\subseteq Y$, replacing both by $X$ is safe. If $Y$ must be
   checked before the cut then $\max X\le\max Y$ makes $X$ due as well;
   any witness in $X$ also hits $Y$. Sequential deletions preserve
   equivalence. Equal lists are oriented by a strict tie-break. All
   inclusions compare actual time offsets, not just residues.
3. **Deferral.** A skipped purchase is justified by one common later
   witness to **all currently unmet clauses it would hit**, not separate
   later witnesses. Replacing the purchase by that single later
   purchase cannot increase cost. If the time is beyond the cut then
   none of those clauses is due. This is a finite-horizon argument
   about an unrestricted continuation after the one choice; backward
   induction justifies repeated pruning. It does not purport to
   preserve exact minima for every prescribed terminal mask.
4. **Representation.** Greedy coloring excludes the closed lifetime
   of every colliding orbit at every phase before bit reuse. The code
   recomputes positive remaining offsets from unwrapped lists. One
   wording detail: the original extra collision assertion in the
   second pass runs only for *non-forced* events, since forced events
   are skipped. The earlier coloring loop already checks all phases;
   the variant below performs the extra check at forced events too.
   The sparse map uses full mask comparison, full-cost equality, and
   checked bounds on table cardinality. Hash collisions therefore do
   not constitute state equality.
5. **Passes and squares.** The same reduced event sequence is used at
   every horizon. Adding a common scalar to a cost map commutes with
   each transition. Equality of whole normalized maps thus certifies
   every later increment for the relaxed free-terminal objective.
   Trimming six columns at each side-band end protects both the target
   and each possible witness of each due clause. The deeper fixed
   square is counted separately and no corner is counted twice.
   The explicit width-three witnesses in **frontier.py**, independently
   checked using true lattice offsets, supply the matching upper bound
   for all the larger widths.

## Changed-order run

**alternate.cpp** derives from the reviewed checker. It replaces the event
time $wj+d$ by $w(j-3)+(w-1-d)$, sorts each resulting list, and extends
the redundant collision check to forced phases. Thus the starting
column, within-column order, live intervals, coloring and state sets
change. The reductions and sparse-map implementation are shared; this
is not an independently written second C++ verifier. For widths 3–6
the unreduced independent Python computation gives an additional check.

With GCC 14.2.0, using assertions and no external solver:
~~~sh
g++ -std=c++17 -Wall -Wextra -Wpedantic -O3 alternate.cpp -o alternate
./alternate 3 4 5 6 7 8 > replay.log
cmp replay.log alternate.log
~~~

Both orientations gave minima 37, 75, 113 at width seven and 41, 83,
125 at width eight, with exact normalized-vector equality between passes
two and three. The new key counts on the final pass were 9,135 and
69,418 at width seven, 9,135 and 147,003 at width eight. The observed
increments agree in every case with $4w+10$. The different minima, as
compared with the original cut, are expected and do not affect the
asymptotic conclusion.

