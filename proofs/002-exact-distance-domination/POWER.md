# Power-saving extraction loss and a conditional exact inner phase

**Status: UNVERIFIED candidate.** This is separate from the direct
harmonic-averaging reduction. It depends on the clipped defect estimate
in [ORIENTATION.md](ORIENTATION.md), the [side reduction](segmented-side-finite-transfer.md),
and for the last assertion only, the [collar rigidity argument](six-layer-collar.md).
The hypothesis about the absence of an improving side pattern remains
open.

Let $\sigma=\min(\sigma_1,\sigma_7)$ as in the orientation note. There
exists an absolute $\eta>0$ such that
\[
                        E_n\ge4\sigma n-O(n^{1-\eta}).         \tag{1}
\]
If **no** finite-width, periodic side pattern has slope below five,
then $\sigma=5$ and every exact square minimizer for large $n$ agrees
with a single reference phase on a concentric square obtained by
discarding $O(n^{1-\eta})$ layers. This last result is conditional.
Neither a practical exponent nor a uniform finite cutoff for testing
the original coefficient is asserted.

## 1. Localizing the cost of the cut

Retain the set $Y$ of singleton centers, three-bar middles and
multiple-group coverage sites, with $Y_t=|Y\cap\{r\ge t\}|$.
Let $R=132$. Radius-$R$ agreement tests use these particular marks
as explained in the orientation note, not the larger original defect
set. Write $b_w$ for the number of bad central side columns at depth
$w$ across all four sides. The depth function $r$ is 1-Lipschitz also
for the sup metric, since changing both coordinates by at most $R$
changes each of the four distances by at most $R$. Hence
\[
 b_w\le4(2R+1)\big(Y_{w-R}-Y_{w+R+1}\big).                    \tag{2}
\]
Indeed each relevant mark lies in this depth interval and can affect
at most $2R+1$ tangential columns per side. The $+1$ is important
because both ends of a radius-$R$ window are included.

For **each** $w\ge140$ with $w\le n/4$ and $n$ large, write
$Q=\{r\ge w\}$ and $E_Q=23|D\cap Q|-2|Q|$. The local split-credit
and group-area flux bounds of the orientation note give
$Y_w\le4E_Q+O(b_w+1)$. The unsplit extraction in the side reduction
gives
\[
 E(D)\ge \sigma P_*+E_Q-O(w^2+w(b_w+1)),\quad
      0\le4n-P_*\le O(w+b_w+1).
\]
These estimates hold before choosing any harmonic cut. In particular
the constants are uniform even when few or no good columns remain.
Since $\sigma\le5$, increasing the absolute constant $C_1$ if necessary
gives
\[
 Y_w+4(4\sigma n-E(D))\le C_1(w^2+w b_w).                    \tag{3}
\]

## 2. A discrete decay inequality

Consider any such covers with $E(D)\le4\sigma n+A$ for fixed
$A\ge0$. Put $\delta=\max(4\sigma n-E(D),0)$. Replacing the signed
difference by $\delta$ in (3) costs at most $4A$ on the right.
Set $h=2R+1$, $w_j=hj$ and
\[
                       F_j=Y_{w_j-R}+4\delta,\qquad j\ge1.
\]
At consecutive sampled cuts, $w_j+R+1=w_{j+1}-R$, so the mark
difference in (2) is **exactly** $F_j-F_{j+1}$. Also
$F_{j+1}\le Y_{w_j}+4\delta$. Combining these inequalities with (3)
gives constants $C\ge1$ independent of $A$ and $C_A$ independent of
$n,j$ such that
\[
          (1+Cj)F_{j+1}\le CjF_j+C_Aj^2,
                     \qquad 1\le j\le n/(4h).                \tag{4}
\]
In particular, for $\alpha=1/(C+1)$,
\[
               F_{j+1}\le(1-\alpha/j)F_j+(C_A/C)j .
\]
The product of the first $j-1$ factors is bounded by
$\exp(-\alpha\sum_{k<j}1/k)\le j^{-\alpha}$. Dropping all intervening
factors on the nonnegative inhomogeneous terms gives
\[
                 F_j\le j^{-\alpha} F_1+O_A(j^2).
\]
By the global estimate $|Y|\le4E(D)$, the known linear upper bound and
nonnegativity of $E(D)$, $F_1=O_A(n)$. Choose
$j=\lfloor n^{1/(2+\alpha)}\rfloor$; for large $n$ these cuts are
in the required range. With $\beta=2/(2+\alpha)<1$ we get
\[
            \delta=O_A(n^\beta),\qquad
            Y_{w_j-R}=O_A(n^\beta).                           \tag{5}
\]
For (1) take $D$ optimal and $A=0$ on sizes where $E_n\le4\sigma n$.
The bound is automatic on every other size. This proves (1) with
$\eta=1-\beta$. No assumption that the infimum of side costs is
attained was made.

## 3. From mostly good lines to a closed matching frame

Suppose now that $D$ is a minimum cover and $E_n\le4\sigma n+A$ for
an absolute $A$. This is guaranteed in particular if no side slope is
below five, since the width-three constructions give $E_n\le20n+O(1)$.
Define $t=w_j-R$ for the choice in (5), and consider the inner squares
$Q_t=\{r\ge t\}$ and $Q'=\{r\ge t+R\}$. Every radius-$R$ test around
a point of $Q'$ lies entirely inside $Q_t$.

Discard, from the lines of constant first coordinate crossing $Q'$,
each line whose coordinate differs by at most $R$ from the first
coordinate of a mark in $Y\cap Q_t$. Discard lines of constant second
coordinate analogously. At most $(2R+1)Y_t=O_A(n^\beta)$ lines of
either family are discarded, and all sites along each retained line
segment in $Q'$ have clean radius-$R$ tests. Consecutive sites on one
segment agree on their reference phase by their overlapping radius-60
patches; every retained horizontal segment intersects every retained
vertical one. Thus **one common phase** $B$ works on all the retained
segments and their radius-60 neighborhoods.

For large $n$, at least two retained lines of each family exist. Take
the two extremes of each family. Their rectangle $P$ has four edges
within $t+R+O_A(n^\beta)=O_A(n^\beta)$ of the respective physical
sides. Every point of the six inner layers of $P$, including all
corners, is in the certified neighborhood of one of these four
segments. The match there is exact.

Let $I$ be $P$ with these six layers removed. Its whole distance-six
neighborhood is in $P$. The collar lemma's proof works for a rectangular
patch of arbitrary placement: replacing $B$ on $I$ by $D\cap I$
gives a plane cover, because targets within distance three of the
patch use only witnesses in its distance-six neighborhood. Repeating
this modification at a spacing greater than $n+46$ divisible by 46
and applying the density bound gives $|D\cap I|\ge|B\cap I|$.
Restoring $B$ on $I$ in the finite square is also feasible by the
same neighborhood argument. Exact optimality forces equality of the
two counts. The periodic equality classification and the untouched
$46\times46$ square in the period cell then force equality of the
two sets, as in Part II of the collar lemma. Thus $D$ agrees with
$B$ throughout $P$, which contains the asserted concentric square.

The last step needs exact optimality; an arbitrary near-minimizer is
not asserted to have a defect-free interior. The dependency on the
side-slope condition cannot be dropped merely because every currently
tested width has the expected cost.

