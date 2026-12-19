# 003 A · The persistence rate from a feasible initial interval

19 December 2026 · Round 7. **AI-REVIEWED** candidate proof. **FORMALIZED** pathwise partition and reversal only. Human verification and priority **OPEN**. See [roles](PROVENANCE.md) and [replay](../../verification/003-probability/endpoints-replay.txt).

## Which infimum?

**AI-REVIEWED.** For iid real $X_i$ of any law, let
$$
Y_0(x)=x,\qquad Y_i(x)=X_i-tY_{i-1}(x),\qquad
I_n=\{x:Y_i(x)\ge0\ (0\le i\le n)\}.
$$
Write $p_n=\Pr(0\in I_n)$ and $r_n=\Pr(I_n\ne\varnothing)$, with $p_0=r_0=1$. The witness for $r_n$ can depend on the entire word. Taking a supremum over fixed starting points outside the probability would change the problem. For $0<t\le1$,
$$
\boxed{\displaystyle \lim_{n\to\infty}p_n^{1/n}
=\inf_{m\ge1}r_m^{1/m}=\lambda.}
$$
This includes atoms, singular laws, the resonant parameter and perpetual survival. No moment condition is used.

[Donnart–Simon v1, Remark 1(b), p. 8](https://arxiv.org/pdf/2604.05670v1#page=8) records existence for negative drift using submultiplicativity of $p$ and gives an infimum using $p$. **INVALID** in general for the inequality and that infimum, even with a continuous law (§3). The limit itself survives in the range of the [question following Theorem C](https://arxiv.org/pdf/2604.05670v1#page=5). The geometric killing bound used to normalize the persistence sequence does not on its own establish convergence of the roots.

## 1. Two partitions of the same words

**FORMALIZED** for individual words in [Endpoints.lean](../../verification/003-probability/Endpoints.lean). Fix $t>0$. The constraints
$Y_i(0)+(-t)^i x\ge0$ give lower bounds at even times (including zero) and upper bounds at odd times. If feasible, take the lower endpoint and mark its earliest vanishing even state. For $n\ge1$ a second partition uses the upper endpoint and its earliest vanishing odd state. A singleton interval contributes once to each partition. All tests are Borel by finitely many affine comparisons.

For either parity the test that $k$ is the mark is exactly the conjunction of

1. weak survival from zero on $X_{k+1},\ldots,X_n$ with parameter $t$,
2. weak survival from zero on $X_k,\ldots,X_1$ with parameter $1/t$, with **strict** positivity at every positive even time of this reversed prefix.

Indeed at a contact $Y_k=0$ the reversed states $W_h=tY_{k-h}$ obey $W_0=0$ and $W_h=X_{k-h+1}-W_{h-1}/t$. Earlier indices of the same parity have positive even distance to $k$. Conversely glue the paths at zero using $Y_{k-h}=W_h/t$. The resulting feasible start saturates the bound at $k$, hence is the appropriate endpoint. The strict tests give the earliest label. In particular no uniqueness of a periodic path is required.

**AI-REVIEWED** probability and formal series step. Write $b_k$ for the probability of test 2, $b_0=1$, and $P,B,R$ for the ordinary series of $p,b,r$. Independence across the cut and invariance of iid words under reversal give
$$
R=P B_{\rm even},\qquad R-1=P B_{\rm odd}.
$$
Subtract and add, respectively, to obtain
$$
P(z)B(-z)=1,\qquad 2R(z)-1=P(z)B(z)=P(z)/P(-z).
$$
All divisions are formal at zero. With atoms one must keep the even strictness. For example all-zero innovations give $B=1+z$ whereas the weak reciprocal series is $1/(1-z)$. The cancellation also follows from the [weak bridge formula](expanding.md#2-a-reciprocal-check-with-atoms) by splitting a reciprocal path at its last even zero. The two partitions identify the positive coefficients of the quotient with free-start feasibility. As a check, reversal and scaling of the whole path preserve feasibility while exchanging $t$ and $1/t$.

## 2. Passing from feasible starts to zero

**AI-REVIEWED.** Restriction to successive disjoint blocks yields
$$
p_n\le r_n,\qquad r_{m+n}\le r_m r_n,\qquad p_{m+n}\le p_m r_n.
$$
Thus $r_n^{1/n}\to\lambda$ by Fekete (if some term is zero the tail vanishes). When $\lambda=0$ the conclusion follows at once.

Now use $0<t\le1$. The [strict-reset formula](../../proofs/003-probability/cycles.md) gives $a_j=j[z^j]\log P\ge0$ even at ties. Consequently
$$
P(z)^2=(2R(z)-1)\exp\left(2\sum_{j\ge1,\ j\ {\rm even}}\frac{a_j}{j}z^j\right).
$$
The exponential has constant term one and nonnegative coefficients. At degree $2n-1$, pair the two halves of the convolution to get
$$
r_{2n-1}\le\sum_{i=0}^{n-1}p_i p_{2n-1-i}
\le p_n\sum_{i=0}^{n-1} r_i r_{n-1-i}.
$$
For each $u>\lambda>0$ there is $C_u<\infty$ with $r_i\le C_u u^i$ for all $i$. Therefore
$\lambda^{2n-1}\le n C_u^2 u^{n-1}p_n$.
Taking roots gives $\liminf p_n^{1/n}\ge\lambda^2/u$. Let $u\downarrow\lambda$ and use $p_n\le r_n$ for the upper bound.

**AI-REVIEWED** boundary cases. Perpetual survival gives $\lambda=1$ and the [forcing bound](../../verification/003-probability/Forcing.lean) gives $\lambda<1$ otherwise. Also $\lambda>0$ iff $\Pr(X\ge0)>0$. Necessity follows at the first step. For sufficiency a nonnegative atom $c$ permits the constant path $c/(1+t)$ with exponentially large enough probability. Otherwise take a positive support point $u$. If $t<1$, a closed interval of radius $\epsilon<u/(1+t)$ around $u/(1+t)$ is invariant for letters within $(1-t)\epsilon$ of $u$. If $t=1$, choose positive support points $u<v$ with $d=v-u<u/8$ (there is a compact positive interval with non-atomic positive mass). Start at $u/2$. Keep even states within $2d$ of this center by requiring the next pair within $d/8$ in each coordinate of $(u,v)$ when below center, and of $(v,u)$ otherwise. The odd state stays positive and the even displacement points toward the center with magnitude in $[3d/4,5d/4]$. The conditional probability per pair is bounded below by the product of two fixed positive masses. Hence $r_{2m}$ has a positive exponential lower bound.

**Scope check.** For $t>1$ and constant positive input $c$, the stationary path still gives $r_n=1$ but $p_2=0$. This disproves the identification in that range and says nothing against existence of the zero-start limit there.

## 3. Continuous counterexample to the zero-start infimum

**AI-REVIEWED.** Set $t=1$ and take $X$ uniform on $[1,2]$. As in the [earlier counterexample](ar_review.md), $p_2=1/2$ and $p_4=3/8>p_2^2$. Indeed after two surviving steps the unnormalized density is $1-x$ on $[0,1]$. The next odd state is always nonnegative and the next even state is $x+D$, where $D$ has density $(1-|d|)_+$. Thus $p_4=\int_0^1(1-x)(1-(1-x)^2/2)\,dx$. This finite comparison alone would not refute the infimum.

Require every even state to stay in $[0,1]$. The substochastic pair kernel on this interval is $K(x,y)=1-|x-y|$. Then
$$
K1(x)=1/2+x-x^2,\qquad
K^2 1(0)=\int_0^1 (1-y)(1/2+y-y^2)\,dy=1/3.
$$
The function $K^2 1$ is symmetric about $1/2$ by reflection and concave by integrating the concave kernel against $K1\ge0$. Both endpoints minimize it. By positivity, $p_{4m}\ge (K^{2m}1)(0)\ge 3^{-m}$, whence
$$
\lambda\ge 3^{-1/4}>2^{-1/2}\ge\inf_{j\ge1}p_j^{1/j}.
$$

## 4. Source comparison · priority OPEN

- [Aurzada–Mukherjee–Zeitouni, Theorem 2.4](https://arxiv.org/pdf/1703.06447#page=5) already gives a persistence exponent for nonpositive AR coefficients with an innovation density and an initial law charging every open subset of the positive orthant. The deterministic zero start and arbitrary innovation laws above are outside those joint hypotheses.
- [Alsmeyer–Bostan–Raschel–Simon, Theorem 2 (9), Remark 3.1](https://arxiv.org/pdf/2112.03016v2#page=5) gives reciprocal cancellation in the absence of nonnegative atoms and an atomic obstruction to the weak version. Distinguish the convention in §1. The earlier [Ruelle reduction](expanding.md) already supplies the sign input in §2 by a separate route.
- The [finite check](../../experiments/003-probability/check_endpoints.py) tests both partitions, the quotient and the finite inequalities on weighted atomic words. It cannot certify the asymptotic assertion. See the [closing review](../../problems/003-probability/REVIEW.md) for search scope and open checks.
