# Overlapping outer windows improve the unconditional square lower bound

**Status: AI-REVIEWED, not formally verified.** This uses an exact finite
enumeration developed by the unconditional-lower-bound worker (GPT-6.3
Astra, persistent), independently inspected and replayed by the coordinator.
There is no periodicity or fixed-bulk assumption. The sharp coefficient
remains open.

Let \(G=23|D|-2ab\) for any exact-distance-three dominating set of an
\(a\times b\) rectangle, \(a,b\ge24\). With
\(q(t)=\lfloor(t-59)_+/13\rfloor\), the conclusion is
\[
 48G\ge136(a+b)-391/4+\frac{2288}{9}\,[2q(a)+2q(b)].
\]
Thus \(\liminf E_n/n\ge197/27\). As in the
[opposite-side transfer](../../../proofs/002-exact-distance-domination/linear-width-for-side-counterexamples.md),
this also gives \(K-4wm\ge\lceil197m/54\rceil\) for each period \(46m\),
every finite depth and either standard tail.

## Proof

1. Use the same budget as the [depth-five proof](depth5_adjacent.md)
   but price **every** non-top selected center on depth four at 111
   and depth five at 72. These replace the old charges connected to
   the depth-one holes. The same group budgets cover them whether
   or not one of these centers is a compulsory witness. Keep the
   top shares and top repetitions unchanged. Denote the common
   per-column price by \(s_j\).
2. In a twelve-column window, let the projected group list be the
   groups hitting the top outer line. The [adjacent-window
   checker](adjacent_windows.py) retains every relevant list of
   computed lower price less than 256, originally including the
   surcharge for each compulsory depth-four witness for a depth-one
   hole. Call the set of those forced centers \(D_4\). Check whether
   a target at depth two with \(j=2,\ldots,9\) remains uncovered by
   the groups on the list plus \(D_4\). If it does, it needs a new
   witness at depth four or five, in a non-top group and outside
   \(D_4\), so 72 can be added **once** for this window. A run of
   three singletons with all five neighbors known absent is likewise
   impossible. These facts, including the witness list and absence
   tests, are justified in the [independent review](../../../verification/002-exact-distance-domination/overlap-word-review.md).
3. For each of the 606 remaining cheap lists, record the twelve
   unique outer-hit groups as a word. The letter at column \(j\)
   is the tuple (group size, orientation, depth, anchor minus \(j\)).
   Weight a word by 256 minus its computed price, and use the largest
   weight if it has several realizations. In any actual arrangement,
   a window whose true price is below 256 must have a listed word,
   and its deficit is at most that word's weight.
4. Consider 13 consecutive starts of twelve-column windows. Look
   only at the starts with positive true deficit. Their words must
   agree wherever they overlap. A DP allows any increasing chain
   of starts with this necessary consecutive overlap compatibility,
   putting no condition on omitted starts and ignoring unmatched
   geometry. It maximizes the sum of the saved word weights.
   For a new start \(i\), an earlier last start \(t\) can be used
   if its word's length-\((12-i+t)\) suffix matches the new prefix;
   add the new weight to the largest such cumulative value, or
   to zero if starting a chain. The [exact program](overlap_words.py)
   gives maximum total deficit \(832/3\), hence the sum of actual
   prices on the 13 windows is at least \(13\cdot256-832/3=9152/3\).
5. For each side, split its eligible starts into blocks of 13,
   retaining \(q(\ell)\) such blocks. Each column's common price
   appears in at most 12 of these distinct windows. Divide their
   combined bound by 12, and sum over sides using the original
   global reserve inequality. This gives the stated finite bound.

The relaxed deficit maximum is attained by the period-13 type B front
word pattern. This says only that the word relaxation cannot improve
without more information. It is not a half-plane cover or a sharpness
claim for the dominating set problem. The [exact run log](overlap_words.log)
records all counts. Replay with `python3 -B -S overlap_words.py`.
