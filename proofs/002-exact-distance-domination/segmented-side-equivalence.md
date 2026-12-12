# Reducing the coefficient-20 question to periodic side replacements

**Status: AI-REVIEWED, not formally verified.** An independent GPT-6.3 Astra worker checked the compactness, flux and extraction arguments; another worker supplied a [second derivation](segmented-side-finite-transfer.md) with finite-transfer accounting. This is an analytic equivalence, not a resolution of the coefficient. It uses the project's finite stability inequality, the earlier bounded-range credit transfer, and the geometric rigidity theorem for arbitrary bar tilings.

For the optimal square count put $E_n=23\gamma_{=3}(G_n)-2n^2$. A better side means an exact-distance-three half-plane cover that agrees with a phase of the standard bulk at depths at least some fixed integer $w$, is periodic along the side with period $p\in46\mathbb N$, and has $K<(4w+10)p/46$ centers in the first $w$ layers per period. Either orientation relative to the bulk is allowed. Then
\[
  \liminf_{n\to\infty} E_n/n<20
  \quad\Longleftrightarrow\quad
  \text{a better side exists}.
\]
In fact if no better side exists, the argument below gives $E_n\ge20n-O(n/\log n)$, so the existing upper bound implies a limit of 20. The converse construction, by placing an improved side and its reflection on opposite edges, is in [the single-phase note](conditional-strip-extraction.md). The new direction uses multiple phases and does not assume a single nearly clean collar.

## 1. Sparse geometric defects and local identification

Let $D$ be an optimal square cover. Decompose it into ordinary straight four-point components and singleton groups for all remaining sites. Define $X$ to be the square sites in a footprint of at least two groups or in any singleton-group footprint. As in the single-phase note,
\[
 |X|\le W+13L,\qquad 2W=E_n+3L,
 \qquad L\le 3E_n.
\]
Use the [finite bar stability inequality](finite-bar-stability.md) for the last bound. Since $E_n=O(n)$, we have $|X|=O(n)$ uniformly. Outside $X$, every square site is covered by exactly one straight-bar footprint.

For every fixed integer $R$ there is an integer $S=S(R)$ with the following property: if the coordinate square of radius $S$ around a site is contained in the board and avoids $X$, then on its concentric radius-$R$ square the selected sites agree with a single perfect bulk pattern, allowing any phase and lattice symmetry. To see this, suppose there are counterexamples with clean radii tending to infinity. Translate their centers to the origin and use diagonal subsequences of the local indicators of all possible bars (each is a finite labelled set). All lattice sites of the resulting configuration lie in exactly one footprint: coverage or overlap for a fixed site is determined by finitely many bars, and holds in all sufficiently large clean boxes. By [geometric bar rigidity](bar-footprint-rigidity.md), which does not assume periodicity, the limiting bars form a perfect bulk pattern. The selected sites on the fixed radius-$R$ square eventually coincide with the corresponding bar centers of the limit: a selected site there cannot be a singleton, since its own footprint contains it. This contradicts the local counterexamples.

Choose $R$ large compared with 46 and the finite radii of the flux rule below. Two such patches centered at adjacent points agree on their intersection, including a full $46\times46$ square. Each perfect pattern has both coordinate periods 46; hence their phases and orientations define the same global set. In particular consecutive good sites along a cut belong to a common bulk pattern, without requiring the same pattern on separate runs or on other sides.

## 2. Interior accounting with zero straight-boundary flux

Extend $D$ outside its square by selecting all exterior sites, giving a full-plane cover $D^+$. On $D^+$ write $m(x)$ for the multiplicity of the **center** footprints, not groups. For each lattice pair put $A(u,x)=1$ when $u$ is selected, $x$ is covered by $u$, and $m(x)\ge2$, and zero otherwise. For selected $u$ put $h(u)=\sum_x A(u,x)$. Define
\[
 b(u,x)=2\,1_{\{u\text{ selected and }x\in T(u)\}}-A(u,x).
\]
Its sum out of a selected $u$ is $26-h(u)$ and its sum into a site $x$ is $2+(m(x)-2)_+$.

Apply the full-plane transfers from the [component proof, sections 3–5](exact-density-independent-rederivation.md). Denote by $t(u,x)$ the total credit sent from center $u$ to center $x$; at other pairs set it to zero. This can be made without choices: split bent-vertex requests equally; both isolated donors supply one half to a deficient triple, shared equally among its members; pool the credit at each indicated bar by each member redistributing its resulting credit uniformly to that bar. These are bounded-range rules, determined by a fixed-radius neighborhood, and commute with translations and central inversion. Indeed every witness used to *identify* the types is within bounded distance; ordinary components that are actually pooled are the prescribed triples or quadruples, and their full type can be checked in a bounded neighborhood. Ordinary adjacency requests and donor payments are explicitly local. The proof of the credit inequalities is local, so it applies to the present nonperiodic plane cover: the final $h'(u)=h(u)+\sum_x t(x,u)-\sum_x t(u,x)$ is at least three. No infinite global sum is needed.

For a finite set $I$ in the board, summing over vertices and rearranging finite sums gives
\[
 23|D\cap I|-2|I|
 = \sum_{u\in D\cap I}(h'(u)-3)+\sum_{x\in I}(m(x)-2)_+
   +\Phi(I), \qquad
 \Phi(I)=\sum_{u,x}(1_I(u)-1_I(x))\, (b(u,x)+t(u,x)).
\]
In particular the left side is at least the signed flux. Every nonzero term has bounded displacement and bounded magnitude; its weight is determined locally.

A straight cut through a perfect pattern has zero flux per whole 46 tangential sites. Here is a verification that is independent of the actual phase, orientation and normal position. Write $c=b+t$ and use normal/tangential coordinates $(i,j)$. For any displacement $z$ let $P_z(i)=\sum_{j=0}^{45}c((i,j),(i,j)+z)$ for this perfect pattern. This is independent of $i$, since the pattern has a lattice translation with normal coordinate 1 (the tangential coefficient is a unit modulo 46). It is equal to $P_{-z}$: central inversion preserves the pattern after composing with a translation, because $21-\{0,7,14,21\}=\{0,7,14,21\}$. The rules obey the same symmetry. For a fixed $z$ the signed contributions across a cut have precisely $|z_{\mathrm{normal}}|$ consecutive tail layers, with one sign; for $-z$ these signs reverse. Tangential sums may be indexed by the coordinate of the **inside** endpoint rather than the tail, since this only shifts the summation interval for each displacement. Pairing $z$ with $-z$ proves zero flux.

Apply this to $I=\{r\ge w\}$, where $r$ is depth from the physical square boundary. Away from the four corners, assign each crossing term to the tangential coordinate of its inside endpoint on the unique relevant side. When a bond can cross two sides, it is within bounded distance of a corner; all such terms total $O(1)$. Choose the patch radius $R$ to contain the entire region on which the terms assigned to any one cut column depend. Declare a cut column bad if its radius-$S$ square meets $X$ or fails to lie in the board; let $b_w$ be the number of bad columns across the four cuts. Every good run uses a single perfect pattern by Section 1. On a run each complete group of 46 flux columns cancels, leaving bounded cost at an end; there are at most $b_w+4$ runs. Bad columns cost $O(b_w)$, so
\[
 |D\cap I|\ \ge\ 2(n-2w)^2/23-O(b_w+1).
\]
This holds with different phases and orientations on different runs.

## 3. Choosing a shallow cut and closing each side run

Use integers $n^{1/8}\le w\le n^{1/4}$, disregarding rounding. For large $n$, every cut-column patch is within the board except a uniformly bounded number of possible corner exceptions. Each defective site can make at most $O_S(1)$ columns bad **in total** across these widths and four sides: for one side both its normal and tangential coordinates must be within $S$ of the cut column. Thus $\sum_w b_w=O(n)$. Harmonic weighting gives a choice with $wb_w=O(n/\log n)$, because $\sum_w1/w$ has order $\log n$. At this width, also $w^2=o(n/\log n)$ and $w=o(n/\log n)$.

For each good run on each side, take a central interval of length $p$ divisible by 46, with six columns to spare at both ends, choosing the largest such interval. A short run may supply no interval. The total discarded length across the four sides is $O(b_w+1)$, including bad columns. In a retained interval, take the centers of $D$ at depths $0,\ldots,w-1$ and continue beyond $w-1$ with the perfect backing pattern of that run. Any target of depth up to $w+2$ at tangential distance at least three from the ends keeps its original witness: the possible witnesses in the backing are at depths from $w$ to $w+5$ in the certified patches. Remaining deeper targets have their bulk witnesses. Close the interval periodically, filling the outer five columns at each end in the free layers. This costs at most $10w$ and repairs targets within two columns of either end, by the explicit depth-$w-1$ witnesses of [the single-phase note](conditional-strip-extraction.md). Backings may vary between intervals; there is no attempt to sew them together. Each period is a separate admissible half-plane certificate.

If no better side exists, every one of these intervals had at least $(4w+10)p/46-10w$ centers **before** its end repair. The free strips used for the four sides are disjoint, excluding corner squares. Summing and using the interior estimate gives
\[
\begin{aligned}
 |D| &\ge
 \frac{2(n-2w)^2}{23}+
 \frac{(4w+10)4(n-2w)}{46}
 -O\bigl(w(b_w+1)\bigr)\\
 &=\frac{2n^2+20n}{23}-O\bigl(w^2+w(b_w+1)\bigr).
\end{aligned}
\]
The error is $O(n/\log n)$ by the chosen width. Conversely if $E_n\le(20-\varepsilon)n$ along a subsequence, for all sufficiently large squares on it at least one of the separately sealed intervals violates the ten-per-46 surplus bound. This establishes the equivalence. Neither direction claims that there is a uniform bound on the width of all potential witness strips.
