**Status: AI-REVIEWED.** Corollary of the [component stability inequality](bar-stability.md) and the [rigid bar tiling proposition](bar-footprint-rigidity.md). No ergodicity assumption is made in the lower bound.

# Minimum-density invariant laws

Let $\mu$ be a translation-invariant probability law on subsets $D$ of
$\mathbb Z^2$ that dominate at exact distance three almost surely. Set
$p=\Pr_\mu(0\in D)$ and $\varepsilon=23p-2$.

**Claim.** One has $\varepsilon\ge0$. At equality $\mu$ is a convex
combination of four laws: for each choice of bar orientation and
handedness, choose a uniform translate of the periodic construction of
[Das, Das and Sadhukhan, §4](https://arxiv.org/html/2607.29648v2#S4).
The four individual uniform laws are exactly the ergodic minimizers.

**Proof.** Call a selected site exceptional if its ordinary adjacency
component is not a straight bar of four points. Let $\ell$ be the
probability that the origin is exceptional.

First transfer the periodic stability inequality $L\le3(23M-2N)$ to the
law. In an $n\times n$ square retain the original selections, add its
whole inner boundary strip of width three, and periodically repeat.
Every unselected site has its original witness inside the square, so the
repetition dominates. Its expected period count is at most $pn^2+12n$.
Exceptionality is determined within distance four: list the possible
four-point bars through the site, checking their members and all ordinary
neighbours. Thus sites of boundary depth at least seven have unchanged
status. For $n>14$, stability gives
$$
 (n-14)^2\ell\le3\bigl(23(pn^2+12n)-2n^2\bigr).
$$
Divide by $n^2$ and let $n$ tend to infinity. This proves
$0\le\ell\le3\varepsilon$.

Merge each four-point component into its 46-site footprint; keep each
exceptional site as its own 13-site footprint. Let $q(x)$ count those
objects covering $x$. Then $q(x)\ge1$. Send one unit from each exceptional
site to each of its footprint sites, and one quarter unit from each member
of a four-point bar to each site of the bar's footprint. Incoming mass at
$x$ is $q(x)$. By translation invariance the expected incoming and outgoing
masses at the origin coincide: sum over the finitely many displacements
and translate each term. Therefore
$$
 \mathbb E_\mu(q(0)-1)=13\ell+\frac{46}{4}(p-\ell)-1
 =\frac{\varepsilon}{2}+\frac32\ell\le5\varepsilon.
$$

At equality, neither exceptionality nor $q(x)>1$ is possible at any site
almost surely, by a countable union. The rigid bar tiling proposition now
applies sample by sample. For vertical bars the two hands have bottom
points forming a coset of the kernel of $x+7y$ or $x-7y$ modulo 46.
The horizontal types exchange the coordinates. Each translation orbit
has 46 elements: the ordinary components recover the bar starts uniquely
and translating the start coset preserves it exactly for translations in
the kernel. The two orientations are distinguishable from the components
and the hands from the shift of the neighbouring parallel bar. Translation
invariance forces equal weights on the elements of each orbit. Conversely
each uniform orbit law is invariant, ergodic by transitivity, and has
density $4/46$. Any mixture involving two or more orbits is not ergodic.
$\square$

This is a statement about invariant probability laws, not a classification
of all deterministic sets of limiting density $2/23$. For instance adding
one previously unselected site to a periodic optimum preserves domination
and limiting density without preserving periodicity.
