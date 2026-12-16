# 003 A · The endpoint convention and an expanding three-point family

14 December 2026 · Round 2, revised 16 December 2026 · Baseline [326fbe6](https://github.com/huyueyang095-lab/-AI-Mathematical-Research/commit/326fbe6ef60405af7f6fd492938be698b7540269). **AI-REVIEWED** arguments below, with scope in the [work record](PROVENANCE.md). **OPEN** human review and priority. The Lean proof follows the [strict-reset route](../../verification/003-probability/README.md) for $0<t\le1$. It does not formalize the reductions or expanding examples below.

## Question and revised attribution

Let $X_i$ be iid real innovations, $Y_0=0$, $Y_i=X_i-tY_{i-1}$, $t>0$. Write
$$
p_0=1,\quad p_n=\Pr(Y_1,\ldots,Y_n\ge0),\quad
\Phi_t(z)=\sum_{n\ge0}p_nz^n,\qquad a_n(t)=n[z^n]\log\Phi_t(z).
$$
All series identities are formal until normalization. For $n\ge1$, let $E_n$ mean the same word admits a **nonnegative periodic solution** with a freely chosen initial state. Let $S_n$ mean there is a strictly positive one. Let $D_n$ mean there is a nonnegative periodic solution with zeros of both index parities in its doubly infinite periodic lift. Thus for odd $n$ a single zero suffices. Each is an existence event.

- **Source.** [Donnart–Simon v1](https://arxiv.org/pdf/2604.05670v1#page=5), p. 5 after Theorem C, ask about infinite divisibility of $p_n/\Phi_t(1)$ for $0<t\le1$ with atomless innovations, excluding perpetual survival. Their discussion already gives the obstruction beyond one in the nontrivial atomless case. This is a question about the normalized sequence, distinct from the first failure time.
- **Known theorem with application steps.** [Ruelle, Commun. Math. Phys. 175 (1996), 63–88](https://www.ihes.fr/~ruelle/PUBLICATIONS/%5B112%5D.pdf#page=2), §§1.1–1.4, Theorem A, gives the atomless log identity by the two-endpoint computation below and a finite-alphabet reduction. This substantially narrows the interpretation of the earlier [search](ar_review.md). Even for arbitrary atoms the **signs needed for divisibility** follow with one elementary renewal correction. Do not claim a new general trace principle or a new general counting formula. See also the [Manning overlap](circular_codes.md).
- **Additional application steps.** The exact identification at ties uses a parity argument. The expanding family in §3 illustrates how slowly a sign obstruction can appear. The explicit AR application and priority of these refinements remain unverified. A targeted search for the paper and its authors, normalized persistence and infinite divisibility, AR persistence with kneading determinants or dynamical zeta functions, and atomic reciprocal factorization found no explicit identical AR statement. This limited search on 14 December cannot exclude an earlier proof. The 1996 result is a mathematical antecedent regardless of citation links.

## 1. From Ruelle's determinant to the weak survival convention

**AI-REVIEWED.** For arbitrary innovations,
$$
a_n(t)=
\begin{cases}
\Pr(E_n),&(-t)^n\le1,\\
\Pr(D_n)-\Pr(S_n),&(-t)^n>1 .
\end{cases}
$$
This gives an independent route to the boundary term in [the finite-rank calculation](../../proofs/003-probability/finite_rank.md). That draft's other extensions are outside this review.

### Applying Theorem A by an explicit kneading determinant and finite-alphabet approximation

Take finitely many letters $u$ with weights $w_u$ summing to one. Use the same open domain $(0,R)$ for every decreasing branch $x\mapsto u-tx$, with $R>\max_u(0,u,u/t)$ and weights $zw_u$. A common increasing affine change puts all domains and images inside $(-1,1)$ as in §1.2. The image of each branch is below $R$. For a word of length $n$, its composition $F$ has domain given by $0<x_j<R$ for $0\le j<n$, **without** a condition on the last image. Let $L$ be Ruelle's Lefschetz number from §1.1, zero for an empty domain.

Put $g_0=1$ and let $g_m$ be the probability of survival through $m$ with **strict** positivity at odd times and weak positivity at even times. Set $G=\sum g_mz^m$. At a start $\varepsilon\downarrow0$ the state at step $j$ is $Y_j+(-t)^j\varepsilon$. Thus the one-sided germ imposes exactly these inequalities. In §1.3 the two endpoint sign functions are the signs relative to $0,R$. In the notation of p. 66, the row index selects branches starting ($+$) or ending ($-$) at the endpoint. The column $j$ selects the test $\alpha_j(x)=\operatorname{sgn}(x-a_j)$ after one branch and $m-1$ forward iterates. Here $a_1=0,a_2=R$ are endpoint labels only. The matrix adds half the right-minus-left contribution to the identity, with unsigned forward weights. More explicitly, writing $\mathcal M$ for the forward weighted composition operator, the test on each branch is the one-sided limit of $[(1-\mathcal M)^{-1}\alpha_j](u-tx)$ as $x$ approaches the indicated endpoint from inside. Its prefactor is $zw_u$ before the row sign and halving. At order $m\ge1$ a surviving prefix of length $m-1$ contributes $-1$ at the upper endpoint test, and at the lower test it contributes $+1$ on success and $-1$ on failure. Before halving, the lower row contribution is therefore $(2g_m-g_{m-1},-g_{m-1})$. From $R^-$ the first image is strictly negative. Its contribution before subtraction is $(-1,-1)$ at order one and zero thereafter. Hence the matrix and its determinant are
$$
\begin{pmatrix}
(1-z/2)G&-zG/2\\
z/2&1+z/2
\end{pmatrix},\qquad \det=G.
$$
Theorem A gives $n[z^n]\log G=\mathbb E L$. If $0<t\le1$, $F(x)-x$ is nonincreasing, so $L$ cannot be negative. With atomless innovations $G=\Phi_t$ after the empirical passage below, since no coordinate started at zero has an atom at zero.

### Restoring ties

Let $h_m$ be the probability of surviving through the **first odd time of equality to zero**, with that time equal to $m$. Put $H=\sum_{m\ge1}h_mz^m$. Restart at this zero with fresh letters. Then
$$
\Phi_t=G+H\Phi_t,\qquad \log\Phi_t=\log G+\sum_{k\ge1}H^k/k .
$$
This already proves coefficient nonnegativity in the contraction range. For the exact term, consider $k$ cuts on a labelled circle, each cut at a zero followed by an $H$-block. Mark a cut. There are $n$ choices of its label and the successive block lengths form an ordered composition of $n$. Independence on the disjoint blocks and removal of the mark give expected count $n[z^n]H^k/k$. There is no quotient by word symmetries.

Concatenation produces a periodic nonnegative path. In its lift each next cut is the first zero of opposite parity to the current cut. Thus cuts are precisely the first zeros of the maximal runs of equal parity in the ordered zero list. Conversely these runs give a parsing whenever both parities occur. Translation by $n$ preserves run starts even if it interchanges the parities. The periodic solution is unique unless $(-t)^n=1$. In that case a change of initial value shifts even and odd coordinates in opposite directions, so a solution with both types of zeros is still unique. The total correction to $n[z^n]\log G$ is exactly $\Pr(D_n)$.

For clarity, apply §1.1 on a nonempty open domain $(a,b)$.

- Odd $n$ gives a decreasing composition. Only a fixed point in the open domain contributes, with value $+1$. Every other surviving cycle has a zero and is counted by the correction.
- For even $n$, two zero parities force opposite constraints on the start and an empty open domain. A cycle with zeros of only one parity admits a small one-sided perturbation making the first $n$ states strictly positive. Its fixed point is on the boundary of the domain. For an increasing composition the value is $+1$ when $F(a)\ge a$ and $F(b)\le b$, $-1$ when $F(a)<a$ and $F(b)>b$, and zero otherwise. Consequently a boundary fixed point contributes $+1$ for $t\le1$ and zero for $t>1$. An interior one contributes $+1$ for $t\le1$ and $-1$ for $t>1$. When $t=1$ a fixed point forces the affine identity and the nonempty domain contributes only once. If there is no weak cycle the endpoint tests give zero.

Here the closure of a nonempty open domain is the weak feasible interval for the first $n$ states. The upper bound is harmless at any cycle because every image from nonnegative input is below $R$. In the expanding even case, zeros of both parities are exactly the pinching constraints giving a singleton feasible interval at the fixed point.

**General laws.** Apply the finite identities conditionally to the empirical law of $M$ independent samples and average. Each product of word probabilities at total degree $n$ uses $n$ independent uniform indices with replacement. Conditional on distinct indices the letters are iid under the original law. The error for each such term is at most $\binom n2/M$ before multiplication by its fixed coefficient. All events are Borel by affine inequalities and elimination of one initial variable. Thus each identity passes to arbitrary laws without a continuity assumption at the boundary. In the atomless case and $(-t)^n\ne1$, the unique solution has no zero coordinate almost surely by conditioning on one letter. At resonance closure requires a nontrivial alternating sum to vanish, again a null event.

## 2. A reciprocal check with atoms

**AI-REVIEWED.** [Alsmeyer–Bostan–Raschel–Simon v2](https://arxiv.org/pdf/2112.03016v2#page=5), Theorem 2, (9), prove the reciprocal cancellation without nonnegative atoms. Remark 3.1, p. 26, gives an atomic failure. For all $t>0$ the correction is
$$
\Phi_t(z)\Phi_{1/t}(-z)=
\sum_{m\ge0}\Pr(Y_1,\ldots,Y_{2m}\ge0,\ Y_{2m}=0)z^{2m}.
$$
For each word set $F_0=B_n=0$, $F_i=u_i-tF_{i-1}$, $B_{i-1}=(u_i-B_i)/t$. Reversing the word, $tB_{n-j}$ follows the reciprocal recurrence. A cut at $k$ is admissible when $F_0,\ldots,F_k$ and $B_k,\ldots,B_n$ are nonnegative. Its sign is $(-1)^{n-k}$. Independence gives the product on averaging. Admissible cuts form an interval of integers, possibly empty.

An empty interval contributes zero. Otherwise, unless the paths coincide, $F_i-B_i=-t(F_{i-1}-B_{i-1})$ alternates strictly. At the leftmost admissible cut it is negative, since either $F_0=0$ or $B_{k-1}<0\le F_{k-1}$. At the rightmost it is positive by $B_n=0$ or $F_{k+1}<0\le B_{k+1}$. The signs cancel in pairs. Coincident paths contribute exactly on nonnegative bridges of even length. This proves the formula including the constant term.

### Distinguishing two bridge corrections (15 December)

**AI-REVIEWED.** Let $A,B$ be the even and odd parts of the generating series of nonnegative first returns from zero (strictly positive interior). Reading a bridge backwards and multiplying states by $t$ gives the reciprocal recurrence, so $A,B$ are unchanged. The weak bridge series above is the even part of $1/(1-A-B)$. The two formulas are
$$
 G_t(z)G_{1/t}(-z)=\frac1{1-A},\qquad
 \Phi_t(z)\Phi_{1/t}(-z)=\frac{1-A}{(1-A)^2-B^2}.
$$
The weak product exceeds the first coefficientwise by $B^2/((1-A)((1-A)^2-B^2))$, which vanishes exactly for $B=0$. To verify the first product, repeat the cut proof requiring strict positivity at odd distance from each respective end. Admissible cuts still form an interval. At its left boundary failure one step earlier now gives $B_{k-1}\le0$ in the backward-path notation, but noncoincidence rules out equality of the paths. The endpoint signs and cancellation therefore persist, also on the right. For coincident nonnegative paths of even length, every cut works exactly when all zeros are even, otherwise none works. For odd length, valid cuts lie strictly between the last even zero and the first odd zero, hence their count is even or zero. The surviving even bridges concatenate even first returns only. This proof works for arbitrary laws without approximation.

For a finite alphabet the first product is the endpoint factor $\zeta_0$ of Ruelle, Theorem C(a), pp. 65–67. Indeed Theorem A gives $G_t$ as above. The inverse branches, after scaling states by $t$, are $x\mapsto u-x/t$ on the domains where the output lies in $(0,tR)$. For an inverse word, this imposes the open condition on states 1 through $n$ instead of 0 through $n-1$. Rotating the first branch to the end conjugates the composed map by that branch on the corresponding open intervals (the new start is the old state at time 1, and its next n−1 states are the old states 2 through n). The conjugacy exchanges left and right endpoints and reverses the signs of both displacements. The endpoint tests are therefore invariant. Thus after summing words the inverse zeta with orientation weights is $G_{1/t}(-z)$, since each step reverses orientation. The bound $tR$ suffices for the reciprocal forward computation. Pass the probability identities to empirical limits as above. With only letters $0,-1$ and zero mass $\alpha>0$, $A=0,B=\alpha z$, so the weak product differs from the endpoint factor, as is also seen from the example in Remark 3.1 of the cited reciprocal paper.

## 3. How late can a negative coefficient occur?

**AI-REVIEWED.** Fix $t>1$, let $\alpha=\Pr(X=0)$ and $\rho=\Pr(X>0)$, and exclude $p_n\equiv1$. The sum $\Phi_t(1)$ is finite. Negative letters give a geometric bound. Otherwise let $c,M$ be the essential infimum and supremum. If $M<tc$, survival through step two is impossible. At equality it requires $(c,M)$ and restarts at zero, with probability less than one unless all inputs are zero. If $M>tc$, choose nonnegative levels $L,U$ with $U>tL$ and both tails of positive probability. One low letter puts any surviving state in $[0,L]$. Each high-low pair then decreases that state by at least $t(U-tL)>0$ on survival. A sufficiently long such word kills every starting state, giving an independent block bound.

Use the standard discrete divisibility test. If every $a_n\ge0$, expand $\Phi_t=\exp(\sum a_nz^n/n)$ formally and sum nonnegative coefficients to obtain $\sum a_n/n=\log\Phi_t(1)<\infty$ and a compound Poisson law. Conversely a probability convolution root of order $k$ has positive mass at zero and is supported on the nonnegative integers. Even for a real root, negative mass locations are excluded by taking all $k$ draws negative, and a noninteger draw together with $k-1$ zeros would violate the support. After division by the constant coefficient its series must be $\Phi_t^{1/k}$. At fixed $n>0$ its coefficient is $a_n/(nk)+O_n(k^{-2})$, ruling out a negative $a_n$ for arbitrarily large $k$.

### A uniform guarantee and its limits

Section 1 gives
$$
a_n(t)\ge\alpha^n-\mathbf1_{\{n\ {\rm even}\}}\rho^n .
$$
The all-zero word supplies a weak cycle with both zero parities and strict cycles require all innovations positive. Thus $\alpha\ge\rho$ guarantees divisibility. This is sharp as a guarantee using only these masses. On $(-1,0,1)$ with masses $(1-\alpha-\rho,\alpha,\rho)$ only zeros followed by at most one final 1 survive, giving $\Phi_t=(1+\rho z)/(1-\alpha z)$.

In fact
$$
a_2=2p_2-p_1^2=\alpha^2-\Pr(X_1>0,\ X_1/t<X_2<tX_1).
$$
On nonnegative pairs add the indicators of survival in the two orders and subtract one. Only the double zero contributes $+1$ and only the open band contributes $-1$. For $\rho>0$ the band has positive probability by choosing both letters in a small interval around a positive support point. Thus $\rho>0$ and $\alpha=0$ imply $a_2<0$, even with other atoms. When $\rho=0$ and $\alpha<1$ the tail sequence is $\alpha^n$, including the point mass at zero when $\alpha=0$.

For any odd $n$ and $t>0$, $\rho>0$ also implies $a_n>0$. At a positive support point $u$ the constant word has the strictly positive solution $u/(1+t)$. The periodic system is nonsingular and the conclusion persists in a neighborhood of positive probability. The same support argument gives strict positivity at every length for $0<t<1$. At $t=1$ with atomless innovations, $A=B=0$ by conditioning on the last letter. Taking formal logs in $\Phi_1(z)\Phi_1(-z)=1$ gives $a_{2m}=0$ for every $m\ge1$. With atoms the nonnegativity in §1 still applies. Hence under the atomless assumption with $\rho>0$, $\theta=-t<0$ and some $p_n<1$, the normalized tail law is infinitely divisible iff $\theta\ge-1$. The necessity is already in Donnart–Simon p. 5. This covers the signs asked about in Remark 4(e), pp. 13–14. The atomless version was already in the [earlier argument](../../proofs/003-probability/Cyclic_resets.tex).

### Exact threshold on fixed support

Give $0,1,t+1$ respective positive masses $\alpha,a,b$. After initial zeros a surviving word is empty, the single letter $t+1$, or a 1 followed by any number of copies of $t+1$ (the state stays at 1). Define $R=(a+\sqrt{a^2+4b^2})/2$ and $S=R-a=b^2/R$. Then $0<S<b<R$ and
$$
\Phi_t=\frac{1+bz+az/(1-bz)}{1-\alpha z}
=\frac{(1+Rz)(1-Sz)}{(1-\alpha z)(1-bz)},\qquad
a_n=\alpha^n+b^n-S^n-(-R)^n.
$$
Hence divisibility holds **exactly when** $\alpha\ge R$. At equality all coefficients $a_n$ are strictly positive. Below it all sufficiently high even coefficients are negative. Weights $7:4:4$ give divisibility despite $\alpha<\rho$, while $3:2:2$ give $a_2=1/49$ and $a_4=-15/2401$.

For weights $r:1:1$ let $\varphi=(1+\sqrt5)/2$. The sign of $a_{2k}$ is that of $r-r_k$ where
$$
r_k=(\varphi^{2k}+\varphi^{-2k}-1)^{1/(2k)}
=\varphi(1-x_k+x_k^2)^{1/(2k)},\qquad x_k=\varphi^{-2k}.
$$
These thresholds strictly increase to $\varphi$ since $x_k$ decreases in $(0,1/2)$ and the base in parentheses increases to one from below. For **any** $m\ge2$ choose $r_{m-1}<r<r_m$. All earlier coefficients are positive and the first negative is $a_{2m}$. No fixed finite prefix of coefficient **signs** decides divisibility even on this fixed support. This does not preclude a test using the numerical coefficients.

The delay persists with a single atom at zero and a smooth density on the positive half-line. Keep zero unchanged and replace each positive letter by a smooth probability bump of the same mass supported in a sufficiently small neighborhood. Through step $2m$ every path after the initial zeros has strict signs up to and including its first failure, if any. Finitely many words and continuity allow common neighborhoods preserving those signs, so all survival probabilities through that step are unchanged.

[Exact finite checks and replay](../../verification/003-probability/README.md#finite-checks) · [AI roles](PROVENANCE.md)
