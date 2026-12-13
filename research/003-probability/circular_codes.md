# 003 A · Circular codes, extreme resets and mixed laws

13 December 2026 · round 1, starting at c04bf1bbd627ce8e85ea890ca417d2ffb77ecfa0.
[Definitions and pathwise argument](../../proofs/003-probability/cycles.md) · [Lean scope](../../verification/003-probability/README.md).

## What was already known

**Priority OPEN.** [Donnart–Simon v1, p. 5](https://arxiv.org/pdf/2604.05670#page=5) asks about infinite divisibility of the normalized tail immediately after Theorem C, for $-1\le\theta<0$. The source assumes atomless innovations there and excludes (10). The [version history](https://arxiv.org/abs/2604.05670) still showed v1. The target has mass $p_n/P(1)$ starting at zero. The first-failure mass is a different law.

**Direct overlap in the counting argument.** D. Perrin and A. Restivo, [Enumerative Combinatorics on Words, §1.3.3, pp. 18–20](https://www-igm.univ-mlv.fr/~perrin/Recherche/Publications/BookChapters/enhandbook.pdf#page=23), Theorem 1.3.1 (Manning), (1.3.16)–(1.3.17), gives exactly the circular-code count. For a circular code $C$ and the nonempty words $S$ having a rotation in $C^*$, their length series satisfy
$$
f_S(z)=z f_C'(z)/(1-f_C(z)).
$$
Their proof already splits a codeword at the distinguished position and gets its length as multiplicity. This sharpens the earlier [renewal comparison](ar_review.md). Neither the count nor this marking device should be presented as original. The theorem applies to a *unique* circular parsing. Outside the contraction regime the draft counts trajectories with multiplicity, so the set formula alone does not justify that generalization.

**Application.** Let $C$ consist of words causing their first strictly negative update from zero at their last letter. A circular parsing glues to a clipped trajectory whose strict resets are exactly the block ends. Conversely the strict resets of any such trajectory recover its cuts. For $0<t\le1$ the nonexpansive argument forces uniqueness, even for labelled repetitions and ties. Thus $C$ is circular. Existence of a clipped cycle then identifies $S$ with the complement of periodic survival $E_n$. For uniform input on $m$ indexed symbols, substituting $z/m$ gives $f_C(z/m)=Q(z)$ and $[z^n] f_S(z/m)=1-\Pr(E_n)$. Manning's formula and $1-Q=(1-z)P$ now give $n[z^n]\log P=\Pr(E_n)$.

**UNVERIFIED alternative passage to general laws.** Take $m$ independent samples from the desired law and condition on them to make a uniform indexed alphabet, retaining duplicate values. Average the finite identity at fixed degree $n$. Every product of empirical block probabilities of total length $n$ uses $n$ independent uniform index draws. Given distinct indices, after averaging the samples these letters have the original product law. The error for each product is at most $\binom n2/m$, including for indicator tests involving equalities. There are finitely many monomials at fixed degree. Let $m$ tend to infinity. The direct two-block proof below needs no approximation.

Targeted follow-up searches combined the arXiv identifier and authors with infinite divisibility, negative autoregressive persistence, circular codes, renewal sequences, regenerative tails and random maps. No exact source was located for the AR circularity argument together with the periodic probability identity or the full normalized-law conclusion with atoms. This does not exclude equivalent formulations, unindexed papers or unpublished work.

## A partition by two indices

**AI-REVIEWED** distinguished edge argument. The following explicit form uses one-based labels. Let $a,b$ be the first and last strict reset labels, $1\le a\le b\le n$. From zero read
$$
(b+1,\ldots,n,1,\ldots,a)
$$
and require first failure at its end. Independently read $(a+1,\ldots,b)$ from zero with clipping, requiring a strict hit at the end if nonempty. The middle may have earlier hits. Concatenation closes because each nonempty piece ends at zero. Conversely any such cycle has precisely these two extreme labels. The raw input must be negative for a hit. Even a long run of exact zeros introduces no cuts.

Put $u_0=1$, and let $u_j$ be the probability of a strict hit at step $j$ in the clipped process from zero for $j>0$. Splitting at the first hit gives $u_j=\sum_{\ell=1}^j q_\ell u_{j-\ell}$ by independence of disjoint coordinates, so $U=1/(1-Q)$. With $k=n-b+a$ and $c=n-b$, the inverse is $a=k-c,b=n-c$, $0\le c<k$. The wrap uses $k$ distinct coordinates and the middle uses the other $n-k$. Distinct pairs are disjoint by uniqueness. Therefore
$$
1-\Pr(E_n)=\sum_{a\le b}q_{n-b+a}u_{b-a}=\sum_{k=1}^n kq_ku_{n-k}.
$$
The case $a=b$ gives an empty middle, $a=1$ allows the distinguished label to be the final hit, and $b=n$ allows an empty suffix. Lean uses $i=a-1,j=b-a,c=n-b$, with $n=i+1+j+c$.

## Separating the atomic component

**AI-REVIEWED conditional corollary**, given the candidate identity and $P(1)<\infty$, $0<t\le1$. This uses the classical primitive necklace product, cf. Perrin–Restivo (1.3.19)–(1.3.20). No separate novelty claim.

Let $A$ be the at most countable set of atoms of the innovation law $\mu$. Range over rotation classes $c$ of primitive words on $A$ admitting a nonnegative periodic solution. Primitive means not a proper power. Let $d_c$ be the length and $w_c$ the product of the letter masses, with multiplicity. Define
$$
\lambda_n=\Pr(E_n,\ \exists i\le n:X_i\notin A)/n .
$$
Then the normalized tail variable has the representation
$$
\widehat T\ \stackrel d=\ \sum_c d_c G_c+\sum_{n\ge1} n N_n,\qquad
\Pr(G_c=j)=(1-w_c)w_c^j\ (j\ge0),\qquad N_n\sim\mathrm{Poisson}(\lambda_n)
$$
with all variables independent.

Indeed a periodic solution on a word repeats on any power. Conversely, average a solution on a power over the copies at each corresponding position. By affinity the averages solve the base word and are nonnegative, even at $t=1$. At length $n=kd_c$ each primitive class contributes exactly $d_c$ distinct labelled rotations, each of mass $w_c^k$. Thus its contribution to $\Pr(E_n)/n$ is $w_c^k/k$. Tonelli gives
$$
\sum_c -\log(1-w_c)+\sum_n\lambda_n=\log P(1)<\infty .
$$
In particular all $w_c<1$ and $\sum_c w_c<\infty$. Only finitely many summands are nonzero almost surely by the first Borel–Cantelli lemma. Expanding each geometric log generating function proves the formula. For a purely atomic law the Poisson remainder vanishes. For a diffuse law only the Poisson term remains. At $t=1$ all even $\lambda_n$ vanish because closure requires the alternating sum to be zero, a null event when any specified letter is outside $A$, by conditioning on the others and taking a finite union. This last assertion concerns the remainder only.

## Work record

At the revision above, the coordinating AI checked the source and Manning formula, developed the mixed decomposition and wrote the Lean changes. Separate AI workers reporting to the coordinator reviewed the distinguished edge proof and suggested the extreme-label partition, located the circular-code antecedent and proposed the empirical reduction and atomic product, and independently reviewed the mixed decomposition and supplied the averaging proof. Model snapshots and effort levels for all four roles are unattested. No human check, public model event or priority certification is asserted.
