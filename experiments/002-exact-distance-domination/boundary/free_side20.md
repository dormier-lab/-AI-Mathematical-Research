# A twenty-row side certificate with free inner data

**Status: AI-REVIEWED, not formally verified.** The coordinator reviewed the inequality, independently enumerated all 72 depth/shape cases, and reproduced the complete standalone output. This uses the [existing finite stability
inequality](../../../proofs/002-exact-distance-domination/finite-bar-stability.md)
and extends the [four-bar weights](four_bar_weights.md). No phase,
period, fixed core or other restriction is imposed.

For a dominating set of $M$ points in an $m$-by-$n$ rectangle with
$m,n\ge49$, write $G=23M-2mn$. Then
\[
 13500G\ \ge\ 10194(2m+2n-192)-4\cdot24^2\cdot2700.
\]
In particular $\liminf E_n/n\ge3398/1125>3$.

Use the same grouping as the four-bar certificate, namely whole
ordinary four-point straight components and the remaining singleton
groups. The integer weight on a site is normally 2700. Set it to zero
in the four $24\times24$ corner squares. On any remaining site of
depth $d=0,\ldots,19$ from a side, give it weight
\[
 (23625,0,0,0,0,0,7425,4422,236,1440,2513,2792,3429,2551,
 2265,2757,2448,3143,2578,2570)_d .
\]
An active strip is the length-$s-48$ part of a side of length $s$,
across those twenty depths. Two active strips are at Manhattan
distance at least ten: adjacent strips have separation at least
$2(24-19)$; opposite ones are separated by at least $49-39$.

Write $C_P$ for the union of the full 13-point footprints of a group
$P$, and $B_P$ for the number of exterior incidences (not distinct
exterior sites). Each $C_P$ has diameter at most nine, hence can meet
at most one active strip. With none, all weights are at most 2700.
With one, compare to the unbounded half-plane with that side only:
corner zeros, extra truncations and the absence of other active strips
ensure every contribution is no larger, and exterior incidences are
no fewer. In that half-plane, for each of the three shapes (singleton,
parallel and perpendicular four-point bar) we have
\[
 \sum_{x\in C_P\cap R} f(x)\ \le\ 2700|C_P|+12150 B_P .
\]
The accompanying `free_side20.py` checks the inequality by integer
arithmetic at all minimum center depths $0,\ldots,23$; any larger
depth gives only base weights, since footprints extend three steps.
The 20 weights are explicit inputs, found with a numerical linear
program whose validity or optimality is not used.

The vector has excess $10194$ over $20\cdot2700$. All weights are
nonnegative, so by coverage, $L\le3(G-B)$, and
$|C_P|=13,46$ respectively,
\[
\begin{aligned}
2700mn+10194(2m+2n-192)-4\cdot24^2\cdot2700
 &\le \sum_P\bigl(2700|C_P|+12150B_P\bigr)\\
 &=2700mn+1350G+4050L+12150B\\
 &\le2700mn+13500G .
\end{aligned}
\]
This proves the claim. The corner loss is deliberately crude; use the
earlier bound when stronger at a given finite size.

