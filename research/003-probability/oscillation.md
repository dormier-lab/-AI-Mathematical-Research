# Oscillating even logarithmic coefficients for every expanding parameter

17 December 2026 · 003 A · **AI-REVIEWED** candidate proofs. [Roles](PROVENANCE.md). **OPEN** priority and human review. The only formal input used here is the earlier contracting coefficient identity. No Lean verification of the oscillation argument.

## Result and boundary of the earlier classification

**AI-REVIEWED.** Fix any $t>1$. Let $Y_0=0$, $Y_n=X_n-tY_{n-1}$ for iid real innovations, $p_n=\Pr(Y_1,\ldots,Y_n\ge0)$, $p_0=1$, $\Phi_t(z)=\sum p_nz^n$, $a_n=n[z^n]\log\Phi_t$. There is an innovation law with just one atom at zero and a smooth strictly positive density on $(0,\infty)$, no negative mass, for which
$$
 \lim_{M\to\infty}\frac{\#\{1\le m\le M:a_{2m}>0\}}M
 =\lim_{M\to\infty}\frac{\#\{1\le m\le M:a_{2m}<0\}}M=\frac12 .
$$
No even coefficient vanishes, and both densities also hold along every infinite arithmetic progression of the index $m$. All odd coefficients are positive. In particular [eventual strict sign or identical zero](realization.md) for positive exponential mixtures fails for general smooth positive parts. These examples are outside the $0<t\le1$ question. Normalizing by $\Phi_t(1)$ leaves the log coefficients of positive degree unchanged. The resulting law fails the standard discrete divisibility test by any single negative coefficient. The infinite oscillation concerns its signed coefficients.

### A direct rational example for $t>2$

**AI-REVIEWED.** Put $q=1/t$, and assign weights $6,4,3$ to $0,L=q-q^2/2,H=1$, respectively, dividing by 13. The positive words surviving from zero are exactly the empty word, $L,H,LH,LHH$. Indeed at step two only $LH$ survives, with state $q/2$. Next $L$ fails and $H$ gives $1/2$. Even $H$ then fails. Every surviving positive word ends strictly above zero, so zeros occur only in an initial run. The same test applies to arbitrary smooth bumps of these masses about the two positive centers with half-width $\eta=q^2(1-2q)/16$. At update $j\le4$ the error is bounded by $\eta\sum_{i=0}^{j-1}q^{-i}<2\eta q^{1-j}$. The failed pairs have states at most $-(1-q)(1-q/2)$, the failed triple at most $-1/8$, and the largest fourth state is $-(1-2q)/(2q)$. These margins and the positive states dominate the errors.

Writing $x=z/13$ gives
$$
 \Phi_t(z)=\frac{1+7x+12x^2+36x^3}{1-6x}
 =\frac{(1+6x)(1+x+6x^2)}{1-6x}.
$$
For $\beta=(1+i\sqrt{23})/2$, $\theta=\arg\beta$,
$$
 13^{2m}a_{2m}=-2\cdot6^m\cos(2m\theta).
$$
Since $2\cos(2\theta)=-11/6$ is rational and not integral, $e^{2i\theta}$ cannot be a root of unity by algebraic integrality. Thus there are no even zeros and the two densities follow by equidistribution. See the [exact check](../../experiments/003-probability/check_oscillation.py) at $t=4$. The next construction drops the restriction $t>2$ and fills all positive density gaps.

## 1. Contracting cycles give a determinant

**AI-REVIEWED.** Take $q=1/t\in(0,1)$ throughout. Use a smooth positive-part weight $g$ on the half-line with $0\le g(x)\le C_0 e^{-x}$ and total $G>0$. Let $W_n$ be the mass under $\prod_i g(x_i)\,dx_i$ of words admitting a nonnegative cycle $y_i=x_i-qy_{i-1}$, $y_0=y_n$. Add an atom at zero of weight $\lambda>0$ and normalize the combined measure by $G+\lambda$. Then
$$
 (G+\lambda)^n a_n=\lambda^n-(-1)^n W_n. \tag{1}
$$
Indeed, for the conditional positive law $g/G$ let $P_s(z)$ be its survival series for coefficient $-s$, evaluated at $Gz$. The [contracting identity](../../verification/003-probability/Persistence.lean) gives $n[z^n]\log P_q=W_n$. [Alsmeyer–Bostan–Raschel–Simon, Theorem 2 (9)](https://arxiv.org/pdf/2112.03016v2#page=5) gives $P_t(z)P_q(-z)=1$ for this atomless law. A positive draw hits the threshold with probability zero conditional on the past, so the only allowed zeros are initial. Thus $\Phi_t((G+\lambda)z)=P_t(z)/(1-\lambda z)$. The extra atom is introduced **after** applying the reciprocal identity. If $g$ is strictly positive, two consecutive positive draws with the second less than $t$ times the first have positive probability, so our mixture cannot survive perpetually. For a uniform geometric bound, any surviving first letter in $[0,1]$ leaves state at most one, a following letter above $t+1$ leaves state above one, and a final zero kills. Independent such blocks give summability.

Introduce the ordinary Fredholm series
$$
 D(z)=1+\sum_{k\ge1}\frac{(-z)^k}{k!}
 \int_{[0,\infty)^k}\det[g(y_j+qy_i)]_{i,j=1}^k\,d^ky .
$$
For the polynomial family $g_\varepsilon$ below, on each compact set of complex parameters use a common exponential envelope for its absolute value. Factoring $e^{-qy_i}$ from rows and $e^{-y_j}$ from columns and using Hadamard gives an absolute term bound $k^{k/2} (|z|C_0/(1+q))^k/k!$. Thus $D_\varepsilon$ is entire in both variables. As a germ at zero,
$$
 -\log D(z)=\sum_{n\ge1}\frac{W_n z^n}{n(1-(-q)^n)}. \tag{2}
$$
Expand each determinant by permutations. With the outside sign, each permutation cycle contributes one minus sign. Its integral is the mass $W_n$ divided by $1-(-q)^n$, by the invertible cyclic substitution $x_i=y_i+q y_{i-1}$ with that Jacobian. The change of variables counts each feasible word once. A permutation with $b_n$ cycles of length $n$ has multiplicity $k!/\prod_n(n^{b_n}b_n!)$ for that cycle type. Summation gives (2) coefficientwise. The signed or complex polynomial extension in $\varepsilon$ uses the same integrals. This argument needs no operator trace regularity assumption.

## 2. Three separated intervals and a return to the smallest interval

**AI-REVIEWED.** Set
$$
 C=1,\quad B=q(1-q)/4,\quad A=B^2,\quad
 \delta=A/8,\quad J=q/(1+q)+\delta,\quad 0<\eta<(1-q)\delta/8 .
$$
For each $M=A,B,C,J$ take a smooth nonnegative bump $f_M$ of mass one supported in $[M-\eta,M+\eta]$. Use
$$
 g_\varepsilon=f_A+f_B+f_C+\varepsilon f_J+\varepsilon^2e^{-x},\qquad x>0.
$$
Write $W_n(\varepsilon)$ for the corresponding cycle mass. The last summand makes the positive density everywhere positive for real $\varepsilon>0$.

At $\varepsilon=0$, every constant-level word admits a cycle. The interval $[0,M+\eta]$ is invariant under every letter of level $M$, hence the composition has a fixed point there. In any feasible cycle with maximum level $M$, the state just after that letter is at least
$$
 M(1-q)-(1+q)\eta>\tfrac34 M(1-q),
$$
since all states are at most $M+\eta$. Any lower letter is at most $BM+\eta$ and would force failure immediately. A mixed cycle would have such a descent from a maximum. Consequently $W_n(0)=3$ for all $n$, and (2) gives
$$
 D_0(z)=\prod_{\ell\ge0}(1-(-q)^\ell z)^3 .
$$
The product converges locally uniformly. Its only zero in $|z|<1/q$ is a triple zero at one, and $d=\lim_{z\to1}D_0(z)/(1-z)^3>0$.

Choose $K\ge1$ with $q^K(1+\eta)<\delta/8$. Every word of levels $A^iB^jC^kJ$ with $i,j\ge1$, $k\ge K$ admits a cycle. Start just after $J$ in $[0,2\delta]$. The three successive levels keep the path nonnegative by the invariant intervals. At the end of the $C$ run the distance to $1/(1+q)$ is bounded by $q^k(1+\eta)+\eta/(1-q)<\delta/4$. Thus $J$ returns the state to $[0,2\delta]$ and a fixed point exists. This holds for every selection of letters within the supports.

A derivative at zero selects exactly one marked $J$, all other terms nonnegative. For $n\ge K+3$ we obtain
$$
 W'_n(0)\ge n\binom{n-K-1}{2}.
$$
Here $i+j+k=n-1$ and the marked position distinguishes all $n$ rotations. Equivalently the sum of $(i-1),(j-1),(k-K)$ is $n-K-3$. For $0<z<1$, differentiate (2) at $\varepsilon=0$ to obtain
$$
 -\frac{\partial_\varepsilon D_\varepsilon(z)|_0}{D_0(z)}
 =\sum_{n\ge1}\frac{W'_n(0)z^n}{n(1-(-q)^n)}
 \ge \frac{z^{K+3}}{2(1-z)^3}.
$$
The equality holds on the whole open unit disc by the Taylor series of the analytic quotient there. Multiplying by $D_0(z)$ and taking $z\uparrow1$ proves $b=-\partial_\varepsilon D_\varepsilon(1)|_0\ge d/2>0$.

## 3. Splitting the zero and cancelling the leading term

**AI-REVIEWED.** Write $\varepsilon=u^3$ for small real $u>0$. The quotient $D_{u^3}(1-uv)/u^3$ extends analytically at $u=0$ with value $dv^3-b$. All three roots in $v$ are simple. By the analytic implicit function theorem the three zeros in $z$ have reciprocals
$$
 \lambda=1+cu+O(u^2),\qquad
 \mu=1+c e^{2\pi i/3}u+O(u^2),\qquad \bar\mu,\qquad c=(b/d)^{1/3}.
$$
The first is real and positive. Fix $1<R<1/q$. By Rouché on $|z|=R$ there are no further zeros inside or on the circle for sufficiently small $u$. We have $\max(q\lambda,1/R)<|\mu|<\lambda$. Choose $u$ so $\arg\mu/\pi$ is irrational, possible since its derivative at zero is nonzero. Simultaneously exclude the zeros of $\lambda(u)^{2m}-W_{2m}(u^3)$ for all $m\ge1$. Each function is real analytic on a common small interval and takes value $-2$ at zero, so these exclusions form only a countable set. Use this $\lambda$ as the weight of the atom in (1).

Divide $D_{u^3}$ by $(1-\lambda z)(1-\mu z)(1-\bar\mu z)$. The quotient is analytic and nonvanishing on a neighborhood of the closed disc. Cauchy's bound on its logarithmic derivative multiplied by $z$ and (2) yield
$$
 W_n(u^3)=(1-(-q)^n)\big(\lambda^n+2\Re(\mu^n)+O(R^{-n})\big).
$$
For even $n=2m$, (1) now reads
$$
 \frac{(G+\lambda)^{2m} a_{2m}}{|\mu|^{2m}}
 =-2\cos(2m\arg\mu)+o(1).
$$
The real leading term left after cancellation is negligible because $q\lambda<|\mu|$. Equidistribution of the irrational rotation gives the claimed densities by excluding $|\cos|\le\xi$ and letting $\xi\downarrow0$. Along every arithmetic progression of $m$ the same conclusion holds, so the signs cannot be eventually periodic. Odd signs follow from (1).

**AI-REVIEWED · location of the transition.** Keep $g_\varepsilon$ fixed and change the weight of the atom to $s\ge0$, normalizing by $G+s$. Since $W_{2m}/\lambda^{2m}\to1$, (1) gives eventually positive even signs for $s>\lambda$ and eventually negative ones for $s<\lambda$. Oscillation here requires tuning the atom. The construction permits any prescribed initial number of negative even signs by taking $u$ sufficiently small before the countable exclusions.

## Checks and literature comparison

**Finite evidence.** The [script](../../experiments/003-probability/check_oscillation.py) uses rational interval arithmetic on every positive candidate continuation through the fourth step at $t=4$. It independently propagates the atomic states with integer weights and compares the logarithmic recurrence to the power sums through degree 256. Six rational $q$ values also test the interval inequalities for the three-level construction, including $q=99/100$. [Recorded output](../../verification/003-probability/oscillation.txt), Python 3.12.16 with assertions enabled, at the revision containing this note. These tests do not establish equidistribution or locate a critical weight for the general density.

**Priority OPEN · 17 December 2026.** Rechecked the [version history](https://arxiv.org/abs/2604.05670) (v1 listed) and the [paragraph following Theorem C](https://arxiv.org/pdf/2604.05670v1#page=5). The original conjecture concerns normalized survival at negative drift down to $-1$ with atomless innovations. The [Ruelle reduction](expanding.md) gives a route via a known determinant theorem, a finite-alphabet calculation and a limiting argument, with a further renewal correction for atoms. The present proof uses the contracting identity and the known reciprocal theorem only on the conditional positive law. The atomic example here has $-t<-1$ and does not contradict the source conjecture.

Oscillation of logarithmic coefficients of count laws is already a subject of the combinants literature, for example [Wilk and Włodarczyk v3, pp. 1–3](https://arxiv.org/pdf/2012.00635v3). Dividing $a_n$ by $n$ gives the ordinary positive-degree log coefficients. The Fredholm expansion, splitting of a multiple zero, power sums and irrational rotation are standard techniques. The candidate contribution is the realization within this AR family at each fixed expanding parameter.

Indexed web and arXiv full-text searches covered the identifier, authors, negative drift, quasi-infinite divisibility, persistence and periodic solutions. Targeted searches also covered GitHub, MathOverflow and Lean, AR persistence with Fredholm determinants, and oscillating combinants from complex zeros. No explicit matching proof of the source conjecture or of this oscillation result was identified in the results examined. This does not exclude other antecedents.
