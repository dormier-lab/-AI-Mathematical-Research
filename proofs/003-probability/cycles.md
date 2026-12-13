# Persistence tails via cyclic resets

**AI-REVIEWED** for the main mathematical argument. Priority and human review remain open. See [Donnart and Simon, v1, pp. 3, 5, 8, 13–14](https://arxiv.org/pdf/2604.05670v1) and the [source comparison](../../research/003-probability/ar_review.md).

Let $X_i$ be i.i.d. finite real innovations. Put $Z_0=0$, $Z_j=X_j-tZ_{j-1}$, $0<t\le1$, $p_0=1$, $p_n=\Pr(Z_1,\ldots,Z_n\ge0)$ and $P(z)=\sum_{n\ge0}p_nz^n$. For $n\ge1$ let $E_n$ be existence of a nonnegative solution of $x_j=X_j-tx_{j-1}$ with $x_n=x_0$. Labels on this circle are fixed. The proposed formula is

$$
a_n=n[z^n]\log P(z)=\Pr(E_n).
$$

## Pathwise step

Fix the innovations. Each update $H_i(x)=\max(X_i-tx,0)$ is nonexpansive. A **strict reset** means a negative value before clipping. Equality to zero counts as survival. The composition maps $[0,\max(X_n,0)]$ continuously to itself and has a fixed point. Distances between two cyclic trajectories cannot increase, hence stay constant. If one trajectory resets strictly and the inputs differ, clipping strictly decreases that distance. Thus a cycle with a strict reset, if present, is unique. It exists precisely on $E_n^c$, even if there are several surviving cycles. The resetting event is a finite union of measurable events obtained by starting at zero just after a prescribed reset.

## A distinguished edge instead of a distinguished reset

**AI-REVIEWED** alternative to the marked-reset argument in the [main note](Cyclic_resets.tex). For the circular-code antecedent (Manning) and an equivalent partition by extreme labels, see the [round 1 comparison](../../research/003-probability/circular_codes.md). Write $q_k=p_{k-1}-p_k$ for $k\ge1$, $Q=\sum q_k z^k$ and $U=1/(1-Q)$. Partition resetting cycles into blocks starting just after a strict reset and ending with the next one. A block of size $k$ has probability $q_k$ when run from zero. For any prescribed reset pattern the block events use disjoint innovations, and their occurrence constructs the required cycle.

Distinguish the fixed update labelled 1. Its containing block has length $k$, and the update can occupy any of the $k$ positions, including the final reset. For each such choice the remaining $n-k$ updates form an ordered linear sequence of complete blocks. The empty sequence contributes one. The choices recover the labelled reset set uniquely, including for $k=n$. Thus the expected number of resetting cycles is

$$
\sum_{k=1}^n k q_k [z^{n-k}] U=[z^{n-1}]Q'U.
$$

By uniqueness this equals $1-\Pr(E_n)$. Now $1-Q=(1-z)P$, so $P'/P+Q'U=1/(1-z)$. Comparing coefficients proves the formula. The renewal transform itself is classical, see [Kolesnik, Lemma 8](https://doi.org/10.1007/s00493-023-00037-4) and [Lawler–Limic, Lemma 9.3.2](https://www.math.uchicago.edu/~lawler/srwbook.pdf#page=203). Here its upper bound comes from the common innovation word.

## Normalization

Negative inputs give $p_n\le\Pr(X_1\ge0)^n$. Otherwise, if $p_2=1$ all adjacent pairs satisfy $X_{j+1}\ge tX_j$ almost surely. Induction gives $0\le Z_j\le X_j$ forever. In this degenerate case $P(1)=\infty$ and there is no normalized tail distribution.

For nonnegative inputs with $p_2<1$, choose positive-probability thresholds $X\le L$ and $X\ge H$ with $tH-L=\delta>0$. A countable union over rational thresholds ensures existence. A low observation followed by more than $L/\delta$ high–low pairs forces strict failure from every nonnegative start. The first state, if surviving, is at most $L$, and each surviving pair maps $y$ to at most $t^2 y-\delta\le y-\delta$. This extends the alternating-block method of [Vlasiou, p. 5](https://arxiv.org/pdf/1404.5531#page=5). Disjoint blocks give exponential decay.

Since $0\le a_n\le1$, the formal identity $P(z)=\exp(\sum a_n z^n/n)$ holds analytically for $|z|<1$. Monotone convergence at 1 now gives $\sum a_n/n=\log P(1)<\infty$. The mass function $p_n/P(1)$ therefore has compound Poisson generating function

$$
\exp\left(\sum_{n\ge1}\frac{\Pr(E_n)}{n}(z^n-1)\right).
$$

## Counterexample to a subsidiary assertion

**AI-REVIEWED.** The submultiplicativity assertion in [1, Remark 1(b)](https://arxiv.org/pdf/2604.05670#page=8) fails for $t=1$ and uniform inputs on $[1,2]$. Here $p_2=1/2$. On two-step survival, $d=X_2-X_1$ has unnormalized density $1-d$ on $[0,1]$. Step three survives and step four requires $X_4\ge X_3-d$, giving $p_4=\int_0^1(1-d)(1-(1-d)^2/2)\,dd=3/8>p_2^2$. This does not refute existence of the exponential rate.
