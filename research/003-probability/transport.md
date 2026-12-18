# A sharp cycle bound for log-concave positive innovations

18 December 2026 · 003 A · **AI-REVIEWED** candidate mathematics. [Roles](PROVENANCE.md). **OPEN** priority and human review. The transport argument is not formalized.

## The threshold

**AI-REVIEWED.** Let $0<q<1$, $t=1/q$. Let the positive part of the iid innovation law have a log-concave density $g$ on $(0,\infty)$ of mass $G>0$. It may vanish off an interval. Write $s$ for the mass at zero and allow any remaining law on the negative half-line. Use unconditional weights throughout. For $r>0$ start $Y_0=0$ and put $Y_i=X_i-rY_{i-1}$. Let $P_r$ be the generating series of survival through time $n$ (all states nonnegative) using only positive letters with measure $g(x)dx$, including the empty word. Let $\Phi_r$ use the whole law. Define
$$
 W_n=\int {\bf1}\{\exists y_0=y_n,\ y_i=x_i-qy_{i-1}\ge0,\ 1\le i\le n\}
              \prod_{i=1}^n g(x_i)\,dx_i.
$$
There is a number $\lambda\in[G/(1+q),G]$ satisfying, for all $n\ge1$,
$$
 0\le b_n:=(-1)^n(\lambda^n-W_n)\le(q\lambda)^n. \tag{1}
$$
In particular $\lambda=\lim W_n^{1/n}=\lim([z^n]P_q)^{1/n}$. The normalized persistence law at drift $-t<-1$ with masses $[z^n]\Phi_t/\Phi_t(1)$ is infinitely divisible **if and only if $s\ge\lambda$**. At the threshold every even logarithmic coefficient is strictly positive unless the support endpoints $a,b$ of the positive part satisfy $a\ge qb$. In that exceptional case all even coefficients vanish. Below threshold all sufficiently late even coefficients are negative. Above it every positive-degree logarithmic coefficient is strictly positive.

Thus no [oscillation as in round 5](oscillation.md) occurs here. The [exponential mixture class](realization.md) generally has log-convex density, so its arbitrary finite sign patterns impose no conflict. Each even $n$ gives an enclosure
$$
 W_n^{1/n}\le\lambda\le (W_n/(1-q^n))^{1/n}.
$$
The endpoints in (1) are sharp. When $a\ge qb$ every positive word survives at $q$, so $P_q=1/(1-Gz)$ and $W_n=G^n$ by the contraction identity. For $g(x)=G c e^{-cx}$ with $c>0$, the substitution below gives $W_n=(1-(-q)^n)(G/(1+q))^n$.

## 1. Cyclic quantiles

**AI-REVIEWED.** First take $g$ smooth and strictly positive on $[0,\infty)$. Restrict the states to $[0,R]$ for $0<R<\infty$ and call the resulting mass $W_n^R$. The linear change $x_i=y_i+q y_{i-1}$ with cyclic indices has determinant $1-(-q)^n>0$, including at $n=1$. Hence
$$
 W_n^R=(1-(-q)^n)\int_{[0,R]^n}\prod_i g(y_i+q y_{i-1})\,d^ny .
$$
For $Th(x)=\int_0^R g(y+qx)h(y)\,dy$ take a positive continuous eigenfunction $Th=\lambda_R h$. To see existence, normalize $Tf$ by its integral on nonnegative continuous functions of integral one. The continuous positive kernel on the square has a positive minimum and a finite maximum, so the image is uniformly bounded and equicontinuous. Schauder's fixed point theorem applies. Set
$$
 K(x,y)=\frac{g(y+qx)h(y)}{\lambda_R h(x)},\qquad
 F_x(y)=\int_0^y K(x,v)\,dv .
$$
The Markov kernel $K$ has a common uniform component of weight $\epsilon>0$ since it too has a positive minimum. Thus $K^k(1/h)$ has oscillation at most $(1-\epsilon)^k\operatorname{osc}(1/h)$ and converges uniformly to a positive constant by nesting the extrema. Now $\lambda_R^{-k}T^k1=hK^k(1/h)$. Each iterate is log-concave by [Prékopa's marginal theorem](https://arxiv.org/pdf/1404.5886#page=13) applied with the interval indicators. Therefore $h$ is log-concave.

For $0<u<1$ put $Q_x(u)=F_x^{-1}(u)$. If $x$ increases, the output $Y$ with density $K(x,\cdot)$ decreases stochastically, since the ratio of the new density to the old is nonincreasing by log-concavity of $g$. Meanwhile $Y+qx$ increases stochastically. Its density is proportional to $g(z)h(z-qx)$ on $[qx,R+qx]$, an interval shifting to the right with a nondecreasing ratio on the overlap by log-concavity of $h$. Both comparisons follow by integrating across the single crossing of the densities. This is also the two-variable [Efron monotonicity](https://arxiv.org/abs/1707.04472) argument applied to independent variables of densities proportional to $g(z)$ and $h(-v){\bf1}_{[-R,0]}(v)$ given $z+v=qx$. Hence
$$
 -q\le A(x,y):=\left.\partial_x Q_x(u)\right|_{u=F_x(y)}\le0 .
$$
Differentiability in the interior follows from $h=Th/\lambda_R$ and $K>0$.

Set $u_i=F_{y_{i-1}}(y_i)$ cyclically. This map between the open cubes is bijective. For prescribed $u_i$ compose the maps $x\mapsto Q_x(u_i)$ around the circle. Their composition contracts the closed interval by at most $q^n$, so has a unique fixed point, with every output interior. The Jacobian determinant is
$$
 \prod_i K(y_{i-1},y_i)\left(1-\prod_i A(y_{i-1},y_i)\right).
$$
Indeed, the differential in row $i$ is $K_i(dy_i-A_i\,dy_{i-1})$, also giving $K_1(1-A_1)$ when $n=1$. The determinant is positive and integrates to one. The $h$ factors telescope in $\prod K_i$. For even $n$ the parenthesis lies in $[1-q^n,1]$, for odd $n$ in $[1,1+q^n]$. This proves (1) for $W_n^R,\lambda_R$.

Extend general $g$ by zero to the line, convolve with centered Gaussian densities of variance $1/j$ and restrict to the positive half-line, taking $R_j=j$. The resulting $g_j$ are log-concave by the same marginal theorem and converge in $L^1$ to $g$. For fixed $n$, replacing product densities costs at most $nG^{n-1}\|g_j-g\|_1$ and the state restriction disappears by monotone convergence for $g$. At $n=1$ the truncated mass is $\int_0^{(1+q)R_j}g_j\to G$. Thus any cluster point of the bounded eigenvalues lies in $[G/(1+q),G]$ and satisfies (1). Taking $n$th roots identifies it uniquely.

## 2. Equality at even orders

**AI-REVIEWED.** Suppose $a<qb$, allowing $b=\infty$. We show $W_n<\lambda^n$ for every even $n$. Strict inequality at each finite approximation alone would not suffice.

Normalize the preceding $h_j$ to have maximum one. On $[0,R_j]$, $\lambda_j h_j(x)\le\int_{qx}^\infty g_j$ and
$$
 \lambda_j|h_j(x)-h_j(x')|\le
 \|g_j(\cdot+q(x-x'))-g_j\|_{L^1(\mathbb R)}
$$
using zero extensions after restriction. The tails vanish uniformly as $x\to\infty$ and translations are uniformly continuous in $L^1$ across this convergent sequence. Local uniform subsequential convergence follows by compactness, with the maxima in a common compact set. The nonzero continuous limit $h$ satisfies
$\lambda h(x)=\int_0^\infty g(y+qx)h(y)dy$
by $L^1$ convergence and dominated convergence.

We need $h(0)>0$. Some point in $(0,b)$ has positive $h$ by the eigenrelation. Starting at zero, states reachable by strictly positive paths with letters in $(a,b)$ form open intervals $(l_k,r_k)$, initially $(a,b)$. Their next endpoints are $\max(0,a-qr_k)$ and $b-ql_k$, by taking the union over the preceding interval. For finite $b$ this endpoint map contracts in sup norm and fixes $(0,b)$ as an endpoint pair. For infinite $b$ the second interval is already $(0,\infty)$. Thus a finite path reaches a neighborhood of positivity, and integrating on an open set of such paths gives $h(0)>0$.

For a finite approximation temporarily suppress $j$. For small $\delta>0$ the law of the shifted output at $x+\delta$ dominates the law at $x$ conditioned to be above $q(x+\delta)$, by the same increasing ratio argument on the overlap. At $z=qx+y$ this says
$$
 F_{x+\delta}(y-q\delta)\le\frac{F_x(y)-F_x(q\delta)}{1-F_x(q\delta)}.
$$
Differentiate from the right at zero to obtain
$$
 q+A(x,y)\ge
 q\,\frac{g(qx)h(0)}{g(qx+y)h(y)}(1-F_x(y)). \tag{2}
$$
Choose a small closed interval $I$ about a point in $(a/q,b)$ and $\eta>0$ so $qx+y,x+qy$ lie in a compact subset of $(a,b)$ for $x\in I$, $0\le y\le\eta$, and the limiting $h$ is positive on $[0,\eta]$. Gaussian smoothing converges uniformly on those interior compact sets by continuity there and the Gaussian tail bound against $\|g\|_1$. For $y\in J=[\eta/4,\eta/2]$, $1-F_x(y)$ stays bounded below uniformly along the subsequence by integrating over $[3\eta/4,\eta]$ and using $\lambda_j h_j(x)\le G$. Thus (2) bounds $|A|$ by $q-c$ for a fixed $c>0$ on $I\times J$.

For even $n$ subtract the scaled cycle integral from the Jacobian integral. This gives
$$
 1-W_n^{R_j}(g_j)/\lambda_j^n
 =\int \prod_i K_i\left(q^n-\prod_i A_i\right)d^ny .
$$
On the fixed box alternating $I,J$ the first factor is bounded below by a positive constant by telescoping. The second is at least $q^n-(q-c)^{n/2}q^{n/2}>0$. The integrand elsewhere is nonnegative. This proves strictness in the limit.

## 3. Generating functions and rates

**AI-REVIEWED.** Write $B(z)=\sum_{n\ge1} b_n z^n/n$. By [the contracting log identity](../../proofs/003-probability/cycles.md) applied after division by $G$, then rescaling the argument by $G$, and by [Alsmeyer–Bostan–Raschel–Simon, Theorem 2 (9)](https://arxiv.org/pdf/2112.03016v2#page=5) on that same atomless law,
$$
 P_q(z)=\frac{e^{-B(-z)}}{1-\lambda z},\qquad
 P_t(z)=1/P_q(-z)=(1+\lambda z)e^{B(z)}.
$$
The second equality uses reciprocal drifts. All identities hold first as formal series. By (1), $e^{B(z)}$ is coefficientwise bounded by $(1-q\lambda z)^{-1}$ and majorizes the absolute coefficients of $e^{-B(-z)}$. Hence
$$
 \left|\lambda^{-n}[z^n]P_q-e^{-B(-1/\lambda)}\right|
 \le\frac{q^{n+1}}{1-q},\qquad
 [z^n]P_t\le (1+q)q^{n-1}\lambda^n\quad(n\ge1).
$$
The first estimate identifies the rate, including the case $\lambda=1$. The second is exact for an exponential positive part.

A negative draw always kills on survival. A positive draw hits zero with probability zero conditional on the past, so all zero letters on survival are initial, almost surely. Therefore $\Phi_t=P_t/(1-sz)$ with $\Phi_t(1)<\infty$ since $s<1$ and $q\lambda<1$. Its positive-degree logarithmic coefficients multiplied by $n$ are $s^n-(-1)^nW_n$. Odd orders are positive. Even orders have the asserted signs by (1), §2 and $W_n^{1/n}\to\lambda$. The [discrete divisibility criterion](expanding.md#3-how-late-can-a-negative-coefficient-occur) proves the threshold. In particular the critical case $s=\lambda$ uses the finite-order inequalities, beyond the limit of roots.

## 4. Reproducible checks and prior work

**Finite evidence.** The [Python check](../../experiments/003-probability/check_transport.py) uses exact fractions for $g(x)=(d+1)x^d$ on $(0,1)$, $d=0,1,2$ and $q=1/4,1/2,3/4$. For each of nine parameter pairs, iterate
$$
 h_0=1,\qquad h_{k+1}(x)=\int_{qx}^1 (d+1)z^d h_k(z-qx)\,dz
$$
on $[0,1]$. Compute $W_n$ through order 12 by the logarithmic recurrence on $p_k=h_k(0)$. The check uses the contraction identity for $W_n$. The value $W_2=1-q^{d+1}$ also follows by excluding the two disjoint events in which one letter is less than $q$ times the other. To enclose $\lambda$ independently of the cycle bounds, expand $h_{19},h_{20}$ in a common Bernstein basis of degree $\deg h_{20}$. The denominator coefficients are positive. The extreme coefficient ratios $l,u$ give $l h_{19}\le h_{20}\le u h_{19}$. Iterating the positive operator bounds the lower and upper growth rates at zero by $l,u$. Check (1) at both extremes, hence throughout this interval. Using only $h_{11},h_{12}$ gave an interval too wide, for example at $d=0,q=1/4,n=11$. The additional eight iterates concern the enclosure only. All 108 checks passed with Python 3.12.16 and assertions enabled. [Output and replay instructions](../../verification/003-probability/README.md#finite-checks).

**Priority OPEN.** On 18 December the [arXiv record](https://arxiv.org/abs/2604.05670) listed v1. The [paragraph after Theorem C, p. 5](https://arxiv.org/pdf/2604.05670v1#page=5) asks about normalized survival probabilities at drifts in $[-1,0)$ under the atomless assumption. Its expanding obstruction is consistent with $s=0$ here. The log-convex density hypothesis inside Theorem C concerns a different sequence. The [20 November seminar abstract](https://lama-umr8050.fr/evenements/seminaire_cool/quelques_resultats_sur_la_persistance_de_suites_auto_regressives) describes quasi-infinite divisibility at negative drift.

- **Known ingredients.** [Aurzada–Mukherjee–Zeitouni, Theorem 2.4](https://arxiv.org/pdf/1703.06447#page=5) treats the persistence exponent and eigenvalue for nonpositive AR coefficients with an innovation density and an initial law charging every open subset of the positive orthant. The deterministic start here requires care. Their log-concavity monotonicity theorem 2.7 concerns nonnegative coefficients. Prékopa marginalization, Efron monotonicity, the fixed point argument and the atomless reciprocal identity are prior tools.
- **Consequence with application steps.** The [Ruelle reduction](expanding.md) of the contraction identity requires a finite-alphabet determinant evaluation and a passage to general laws, with a renewal correction for ties. Rechecking the [printed formulas, pp. 66–67](https://www.ihes.fr/~ruelle/PUBLICATIONS/%5B112%5D.pdf#page=4) gives the forward operator in the endpoint resolvent and a half right-minus-left difference in the matrix. Its determinant in the two-endpoint specialization is $G_{\rm germ}((1-z/2)(1+z/2)+z^2/4)=G_{\rm germ}$ with the alternating strict/weak convention of that note. Theorem C(a) there multiplies the forward and orientation-weighted inverse zetas. The [circular counting antecedent](circular_codes.md) is separate. The [Lean proof](../../verification/003-probability/README.md) uses strict resets.
- **Exact overlap not established.** Indexed web and arXiv full-text searches used the paper ID, authors, normalized persistence, infinite divisibility, negative autoregressive drift, log-concavity, cyclic trace and quantile contractions, including French seminar and GitHub searches. No explicit matching treatment of the contraction conjecture with or without atoms, or of (1) and the threshold above, was identified in the results inspected. The proposed increment here is the cyclic Jacobian estimate with its equality case and its use for the expanding law. The threshold follows from the estimate and known identities. No priority inference follows from these searches.
