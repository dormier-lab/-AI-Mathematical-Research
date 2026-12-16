# A finite divisibility test and an isolated missing jump

15 December 2026, revised 16 December · 003 A · **AI-REVIEWED** candidate mathematics. **OPEN** priority and human review. No Lean claim for this note. See [roles](PROVENANCE.md) and [exact checks](../../experiments/003-probability/check_spectrum.py).

## Setting and conclusion

Take iid real $X_i$, $Y_0=0$, $Y_i=X_i-tY_{i-1}$, **$t>1$**, $q=1/t$. Write $p_n=\Pr(\min_{1\le i\le n}Y_i\ge0)$, $p_0=1$, $\Phi=\sum p_nz^n$, $a_n=n[z^n]\log\Phi$. Allow a zero atom $\alpha$, arbitrary negative part and positive subdensity
$$
 f(x)=\sum_{i=1}^d w_i r_i e^{-r_i x},\quad x>0,\quad
 0<r_1<\cdots<r_d,\quad w_i>0,\quad 0<\rho=\sum_iw_i\le1-\alpha.
$$
The weights are unconditional. Put $C_{ij}=w_j r_j/(r_j+q r_i)$. Its eigenvalues satisfy $\lambda_1>\cdots>\lambda_d>0$.

**Finite test.** The law with masses $p_n/\Phi(1)$ is infinitely divisible iff
$$
 \alpha\ge T=\sup_{n=2,4,\ldots} T_n,\qquad
 T_n=\left((1-q^n)\sum_i\lambda_i^n\right)^{1/n}.
$$
Below we reduce $T$ to a maximum of finitely many $T_n$ and $\lambda_1$, including exact equality. For algebraic data the test terminates with exact comparisons. The cutoff depends on the data.

**Sharpness.** Already for $t=4$, two exponential rates, equal positive weights and no negative mass, any prescribed even $N\ge2$ can be the *only* index with $a_N<0$. Adjusting the zero mass gives a compound Poisson law missing exactly jump size $N$. Thus even checking every other sign would not suffice in this class. This concerns an expanding chain outside the contraction conjecture.

## Direct derivation

**AI-REVIEWED.** On survival all zeros in the innovations precede the positive run almost surely. A positive draw cannot hit the threshold exactly given the past, and a zero kills from a strictly positive state. The remaining positive run has kernel $f(y+tx)\,dy$ from $x$ to $y>0$. Write $w$ as a column and $\mathbf1$ for the column of ones. Integration over each intermediate state contributes $D_{ij}=w_i r_i/(r_i+t r_j)$, by multiplying the density of label $i$ with the next exponential factor of label $j$. The last integral contributes $w_i$. Thus the positive-run probabilities are $\mathbf1^TD^{n-1}w$ for $n\ge1$. The matrix determinant lemma yields
$$
 \Phi(z)=\frac{1+z\mathbf1^T(I-zD)^{-1}w}{1-\alpha z}
 =\frac{\det(I+z(w\mathbf1^T-D))}{(1-\alpha z)\det(I-zD)}
 =\frac{\det(I+z C)}{(1-\alpha z)\det(I-qzC)}.
$$
Indeed $D$ is conjugate to $qC$ by $\operatorname{diag}(w_i r_i)$ and $w\mathbf1^T-D$ to $C$ by $\operatorname{diag}(w_i)$. This calculation needs no trace formula for interval maps.

Every minor with increasing rows and columns is strictly positive by the Cauchy determinant formula (row parameters $qr_i$, column parameters $r_j$, positive column factors). Order eigenvalues by descending modulus with multiplicity. For each $k$ the matrix of the $k$th exterior power consists of these positive minors. Its eigenvalues are all products of $k$ eigenvalues by triangularization. Perron–Frobenius gives a simple strictly dominant positive product, so there is no tie at the $k$th cutoff for $k<d$. Dividing consecutive leading products proves the claim. In particular $L=\sum\lambda_i=\rho/(1+q)<1$. The series converges beyond one by the rational formula, and
$$
 a_n=\alpha^n+(q^n+(-1)^{n-1})\sum_i\lambda_i^n.
$$
Odd coefficients are positive. Nonnegative coefficients give the compound Poisson intensities $a_n/n$ by exponentiation and normalization. Conversely a convolution root of order $k$ must be nonnegative (take all draws negative otherwise), have an atom at zero and be integer-valued (take the other draws zero). After division by its constant term its series is $\Phi^{1/k}$, with coefficient $a_n/(nk)+O_n(k^{-2})$ for fixed $n>0$. A negative coefficient therefore excludes divisibility.

## Finite cutoff including the spectral boundary

**AI-REVIEWED.** Since $T_n\to\lambda_1$, include this limit. Put $x_i=\lambda_i/\lambda_1$ padded by zeros. Find the first $j$ with $x_j\ne q^{j-1}=u$, necessarily $2\le j\le d+1$. Comparing $T_n$ to $\lambda_1$ amounts to comparing $\sum_{i\ge j}x_i^n$ to $u^n/(1-q^n)$, after removing the matching geometric prefix.

* If $x_j<u$, choose an even $K\ge2$ with $(d-j+1)(x_j/u)^K\le1$. All even $n\ge K$ have $T_n\le\lambda_1$. Require both $\alpha\ge\lambda_1$ and $\alpha\ge T_n$ for every even $2\le n<K$. For one rate each $T_n<\lambda_1$, so omitting the limit could be fatal.
* If $x_j>u$, take even $K\ge2$ with $(u/x_j)^K<1-q^2$. Then $T_K>\lambda_1$. Take even $M>K$ with $d\lambda_1^M\le T_K^M$. For $n\ge M$, $T_n\le d^{1/n}\lambda_1\le T_K$. Check the even indices below $M$.

One rate gives $T=w_1/(1+q)$. Merely requiring $\alpha\ge\lambda_1$ can fail for two rates.

## One isolated obstruction

**AI-REVIEWED.** For rates $1,s$ with $s>1$ and equal weights $w$, the eigenvalues are
$$
 \lambda_{1,2}=w\left((1+q)^{-1}\ \pm\sqrt{s/((s+q)(1+qs))}\right).
$$
Their ratio $\eta=\lambda_2/\lambda_1$ covers $(0,1)$ by continuity at the two limits. Any desired $b=\alpha/\lambda_1>0$ is compatible with $\alpha+2w=1$ by taking $w=(2+b\lambda_1|_{w=1})^{-1}$.

Fix $q=1/4$, even $N\ge2$, $x=q^N$, $\eta=q(1+2x)^{1/N}$ and $b=(1+x^2/2)^{1/N}$. For even $m$ the sign is that of $b^m-C_m$, where $C_m=(1-q^m)(1+\eta^m)$. Put $a=m/N$.

* For $m<N$, $(1+2x)^a-1\le2x<q^m$, so $C_m<1$.
* At $N$, $C_N=1+x^2-2x^3>1+x^2/2=b^N$.
* For $m>N$ the mean value theorem gives
$$
 C_m-1\le q^m((1+2x)^a-1)\le 2a x^2\eta^{m-N}< a x^2/2\le b^m-1,
$$
since $m-N\ge2$ and $\eta^2\le9/128$.

Consequently $T_N$ is the unique maximizer. Keeping the rates and relative positive weights fixed, replace $b$ by $C_N^{1/N}$ and renormalize. The new ratio $b'=C_N^{1/N}>b$ keeps $(b')^m>b^m>C_m$ for every other even $m$. Exactly one intensity vanishes, all others are positive. The resulting law still has positive mass at $N$ since jumps of size one are possible.

## Arbitrary mixing measures

**AI-REVIEWED** structural extension, without an effective input algorithm. Replace the finite sum by $\int r e^{-rx}\nu(dr)$ for a positive measure on $(0,\infty)$ of mass $\rho$. There is a nonincreasing nonnegative sequence $\lambda_i$ of sum $L=\rho/(1+q)$ with the same power-sum formula and threshold. Here is a proof avoiding trace-class assumptions.

Quantize rates by positive finite-valued functions converging pointwise to the rate. Couple a positive draw by dividing a unit exponential by its rate. All finite survival probabilities converge by bounded convergence, since initial zeros remain unchanged and later ties on survival have probability zero. Padded ordered spectra have a coordinatewise convergent subsequence by diagonal extraction. For every fixed $M$, passing to the limit in the first $M$ entries gives $\sum_{i\le M}\lambda_i\le L$. Thus $\sum_i\lambda_i\le L$.

### Stability of the threshold

**AI-REVIEWED.** For any of these decreasing nonnegative lists $v$, including approximants, put $x=v_{M+1}$, $M\ge1$. Then
$$
 \sum_{i>M}v_i^2\le x\sum_{i>M}v_i\le x(L-Mx)\le L^2/(4M).
$$
This gives $\ell^2$ convergence on the subsequence by finite head convergence and a uniform tail estimate. All power sums of orders $n\ge2$ therefore converge. Their limits are fixed by the log coefficients, since $q^n-(-1)^n\ne0$. Indeed the finite measure $\sum_i\lambda_i^2\delta_{\lambda_i}$ on $[0,L]$ has these powers as its moments starting at order zero. Polynomial density determines the measure, hence each positive multiplicity after dividing by the squared location. Every subsequence has the same further limit, giving full $\ell^2$ convergence.

For fixed $q$ the threshold $T(v)=\sup_{n=2,4,\dots}(1-q^n)^{1/n}\|v\|_n$ is 1-Lipschitz in $\ell^2$ by the reverse triangle inequality and $\|u-v\|_n\le\|u-v\|_2$. With $P_M$ retaining the first $M$ entries this gives
$$
 0\le T(v)-T(P_Mv)\le L/(2\sqrt M).
$$
This controls truncation of known spectral data only. It gives no rate for computing the leading entries from $\nu$. For the square bound with $L=\sum v_i>0$, equality requires and suffices that exactly $2M$ entries equal $L/(2M)$ and the rest vanish. This follows by equality in each step. The [integer check](../../experiments/003-probability/check_realization.py) on all decreasing (weak sense) nonnegative integer ten-tuples of sum at most 12 and $1\le M\le9$ has 2,421 comparisons with 22 equalities, nine at zero and $\sum_{M=1}^5\lfloor6/M\rfloor=13$ nonzero. This is a general sequence bound, with no realizability assertion for repeated positive entries.

The first coefficient is directly $a_1=\alpha+\rho$. For $n\ge2$, $\sum_i\lambda_i^n\le L^n$, so the limiting logarithm has radius greater than one as $L,\alpha<1$. Formal exponentiation and the root argument already give normalization and the threshold. Only the full product and the first-order spectral identity below need equality in the trace bound.

### No loss of trace

**AI-REVIEWED.** To check that the sum remains $L$, denote the approximating matrices by $C_h$. For $s\ge0$,
$$
 \lim_h\log\det(I+sC_h)=s(L-\sum_i\lambda_i)+\sum_i\log(1+s\lambda_i)
$$
along this subsequence, by the uniform square tail bound for the remainder and $0\le y-\log(1+y)\le y^2/2$ for $y\ge0$. Fix $\epsilon>0$. Eventually the total diagonal mass outside a common compact rate interval in $(0,\infty)$ is at most $\epsilon$ by tightness. By the Cauchy formula each principal minor is its diagonal product times the product over pairs of
$$
 \frac{q(r_i-r_j)^2}{(r_i+qr_j)(r_j+qr_i)}.
$$
Each factor is at most one, and at most some $c<1$ for pairs inside the interval. Grouping by the number of inside indices in the principal-minor expansion gives
$$
 \det(I+sC_h)\le e^{\epsilon s}\sum_{m\ge0} (sL)^m c^{m(m-1)/2}/m!.
$$
For each $\delta>0$ the last power of $c$ is bounded by $K_\delta\delta^m$ uniformly in $m$. Take logs, pass to the subsequence limit, divide by $s$ and let $s\to\infty$. The missing mass is at most $\epsilon+L\delta$, hence zero. This gives the power-sum formula also for $n=1$, and hence
$$
 \Phi(z)=\frac{1}{1-\alpha z}\prod_i\frac{1+\lambda_i z}{1-q\lambda_i z}
$$
near the closed unit disc by absolute summability. If $\lambda_i/\lambda_1=q^{i-1}$ for every $i$ then all $T_n=\lambda_1$. [Realization and signs](realization.md) supplies such a mixture and proves strictness of the positive spectrum.

## Reproduction and prior art

**AI-REVIEWED** rational example. Take $t=2$, rates $1,40$, $w_1=w_2=10000/28837$, $\alpha=8837/28837$. Only $a_6$ is negative. The [script](../../experiments/003-probability/check_spectrum.py) checks orders 1–15 exactly. For every $n\ge16$ it bounds $\lambda_1/\alpha,\lambda_2/\alpha$ above by $r'_1,r'_2<1$ using $0.21686<\sqrt{160/(81\cdot42)}<0.21687$ and verifies $(r'_1)^{16}+(r'_2)^{16}<1$. It also compares survival recursion with the trace formula on 72 finite laws. [Output](../../verification/003-probability/spectrum.txt) from the revision containing this note, run from root with Python 3 and assertions enabled.

**Priority OPEN.** [Donnart–Simon v1](https://arxiv.org/pdf/2604.05670v1#page=13), Remark 4(d) and §4.1 already give the one-rate formula (23) without a zero atom. Adding the initial zero run yields the one-rate threshold directly. The discrete compound Poisson criterion is classical (Feller). Donnart–Simon pp. 15–16 exhibit related products and conflicting power-sum signs for discrete Van Dantzig pairs. Neither the general product form nor the classical matrix identities are claimed as new. Here the positive mixture supplies a specific spectrum, the zero atom supplies an extra pole, and the isolated obstruction is realized by an AR survival law. Searches on 15 December combining negative AR persistence, hyperexponential innovations, exponential mixtures, determinants and infinite divisibility found no exact match in the results examined. A citation in [Aurzada–Worf v1](https://arxiv.org/pdf/2611.16041v1), reference 22, concerns AR background for an MA problem. It does not settle priority.
