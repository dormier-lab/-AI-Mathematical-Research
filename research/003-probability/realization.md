# Which spectra and jump signs occur for expanding AR mixtures?

16 December 2026 · 003 A · **AI-REVIEWED** candidate proofs, [roles and scope](PROVENANCE.md). **OPEN** priority and human review. No formal verification of this note.

## Statement

Fix $t>1$, $q=1/t$. Start $Y_0=0$ and use $Y_i=X_i-tY_{i-1}$ with iid real innovations. Their law has mass $\alpha$ at zero, an arbitrary negative part and positive subdensity
$$
 f(x)=\int_{(0,\infty)} r e^{-rx}\,\nu(dr),\qquad \rho=\nu((0,\infty))>0,\quad \rho+\alpha\le1 .
$$
Write $p_n=\Pr(Y_1,\ldots,Y_n\ge0)$, $p_0=1$, $\Phi=\sum p_nz^n$ and $a_n=n[z^n]\log\Phi$. Use the [spectral formula](spectrum.md)
$$
 a_n=\alpha^n+(q^n-(-1)^n)\sum_i\lambda_i^n,\qquad
 \sum_i\lambda_i=L=\rho/(1+q).
$$
For finite mixing the spectrum is that of $C_{ij}=w_j r_j/(r_j+q r_i)$, with distinct increasing rates and masses $w_j$. For general mixing take the ordered limit under finite quantization as in the linked proof. Drop zero padding.

**AI-REVIEWED · spectral range.** For fixed $\rho$, the possibilities are exactly the strictly decreasing positive finite or infinite sequences of sum $L$. The length equals the number of support points for finite support and is infinite otherwise. A countably supported mixing law suffices for every infinite list.

**AI-REVIEWED · sign range.** With $t$ still fixed, now allowing the masses to vary, every odd $a_n$ is positive. The possible sequences of signs of $a_{2m}$, $m\ge1$, are precisely

1. any finite prefix in $\{-,0,+\}$ followed by a constant strictly positive or strictly negative tail,
2. the identically zero sequence.

The first class is attainable with finitely many rates. The second requires infinitely many. All constructions can have $\rho+\alpha=1$. Thus the infinitely divisible examples include laws missing exactly any prescribed finite set of even jump sizes, or all even sizes. Missing jumps concern the intensities $a_n/n$. Even then the law $p_n/\Phi(1)$ has full support because size one is present. Any negative sign rules out infinite divisibility. This classification is confined to the indicated mixtures in the expanding range.

## 1. Why the limiting positive entries are simple

**AI-REVIEWED.** The finite case follows from strict total positivity in [the finite test](spectrum.md). Suppose the support is infinite. Choose nondecreasing positive finite quantizers $Q_h$ converging to the identity uniformly on compact subintervals of $(0,\infty)$, for example by clipping to $[1/h,h]$ and rounding up on a mesh of width $1/h$. Merge coincident rates and omit null cells.

Fix $k\ge1$. On strictly increasing positive $k$-tuples use the restriction $\mu$ of $\nu^{\otimes k}$ without a factorial. On real $L^2(\mu)$ let $A_h$ have kernel
$$
 \det[K(Q_h(x_i),Q_h(y_j))]_{i,j=1}^k,\qquad K(r,s)=\frac{s}{s+qr}.
$$
The limit $A$ uses the unquantized rates. The determinants are bounded by $k!$, so the kernels converge in $L^2(\mu\otimes\mu)$ and the operators in norm. The limit is compact and its kernel is strictly positive by the Cauchy determinant.

A tuple with two coordinates in one cell gives a zero row or column. On products of $k$ distinct ordered cells the range consists of step functions. In the basis of indicators the matrix is the $k$th compound of $C_h$ because the measure of each column cell product supplies the product of its weights. The orthogonal complement is killed. Thus for all large $h$ the leading eigenvalue is $R_h=\prod_{i=1}^k\lambda_{h,i}$ with a nonnegative unit left eigenfunction. Choose $k$ separated ordered compact intervals of positive mass. On their product $B$ against itself the kernel is bounded below by some $c>0$ uniformly for large $h$. Iterating $A_h1_B\ge c\mu(B)1_B$ gives $R_h\ge c\mu(B)$ by the spectral radius formula. Hence $R_h\to R>0$ and $\lambda_k>0$.

If $\lambda_k=\lambda_{k+1}$, the distinct eigenvalue $S_h=R_h\lambda_{h,k+1}/\lambda_{h,k}$ also tends to $R$. Take nonnegative unit left eigenfunctions $u_h$ for $R_h$ and real unit right eigenfunctions $v_h$ for $S_h$. They are orthogonal. Since $u_h=A_h^*u_h/R_h$ and $v_h=A_h v_h/S_h$, norm convergence and compactness give a subsequence converging strongly to orthogonal unit vectors with $A^*u=Ru$, $Av=Rv$. Positivity gives $u>0$ almost everywhere. Now $v$ changes sign, so $A|v|>|Av|=R|v|$ almost everywhere. Pairing with $u$ contradicts the adjoint equation. This proves strictness without passing simplicity through a limit by assumption.

## 2. Inverse construction

**AI-REVIEWED.** Index the desired entries from one. Choose $0<e_i<\lambda_i/2$ so that the closed intervals of radii $2e_i$ about them are disjoint, using the adjacent gaps. Let $|d_i-\lambda_i|\le e_i$ and put $w_i=(1+q)d_i$. These are trial matrix parameters until the mass is checked.

Choose $r_1=1$ and choose each $r_j$ so large that for all $i<j$, uniformly in the box,
$$
 (1+q)\max(d_i,d_j)\sqrt{r_i/r_j}/q < 2^{-i-j}\min(e_i,e_j).
$$
At each finite stage conjugate $C$ by $\operatorname{diag}(\sqrt{r_i})$ on the left and its inverse on the right. The diagonal is $d_i$ and the left side bounds both off-diagonal entries for the pair. Every row radius is less than $e_i$. The disjoint Gershgorin discs each contain one eigenvalue, real by conjugation symmetry, positive and in the required order. Denote these continuous functions of the box point by $\ell_i(d)$.

On the first $N$ coordinates the map $d_i\mapsto\lambda_i+d_i-\ell_i(d)$ maps the box into itself. Brouwer gives a fixed point, hence exactly the desired first $N$ eigenvalues. Taking traces gives total mass $(1+q)\sum_{i\le N}\lambda_i$. This finishes the finite construction.

In the infinite case the rates are fixed across all finite sections. Pad their weight lists by zeros and take a coordinatewise convergent subsequence. Domination by $3(1+q)\lambda_i/2$ gives $\ell^1$ convergence, with every limiting weight positive and total $\rho$. Keep the zero atom fixed and place the unassigned probability at $-1$. The innovation laws converge in total variation, so every fixed-length survival probability converges by the product bound. The log coefficients are polynomials in the probabilities up to the given order, hence converge too. The limiting power sums identify the prescribed spectrum by uniqueness. Only finite matrices were conjugated.

## 3. Signs from the first unmatched entry

**AI-REVIEWED.** If $\alpha=0$, all even signs are negative. Otherwise put $r=q^2$, $y_i=(\lambda_{i+1}/\alpha)^2$, $u_i=r^i$ for $i\ge0$, with zero padding. Define
$$
 F_m=\sum_{i\ge0}y_i^m-\frac1{1-r^m},\qquad
 a_{2m}=-\alpha^{2m}(1-r^m)F_m.
$$
After cancelling matching initial entries, the larger first remaining entry determines the sign of $F_m$ for all large $m$. Indeed the sum of powers on the smaller side is bounded by its first remaining entry to power $m-1$ times its finite tail sum. Thus infinitely many zeros force $\lambda_i=\alpha q^{i-1}$ for every $i\ge1$, which also suffices. Section 2 realizes this spectrum, for instance with $\alpha=(1-q)/2$ and $\rho=1-\alpha$. In that case the odd coefficients are $2\alpha^n/(1-q^n)$ for odd $n$.

## 4. Prescribing a finite prefix and controlling every later order

**AI-REVIEWED.** Work with the signs of $F_m$, reversing the requested even signs. Fix $k\ge0$, prescribe the first $k$ signs, and let $\sigma=\pm1$ be the desired sign for all $m\ge k+1$. Start with
$$
 P_0(z)=\sigma\prod_{j=0}^{k-1}(r^j-z).
$$
It vanishes at the first $k$ nodes $r^{m-1}$ and $\sigma P_0$ is bounded below by a positive constant on $[0,r^k]$. Add a polynomial of degree at most $k-1$ interpolating each required sign times a common small positive number at the first $k$ nodes. Use zero for a zero sign. By linearity this perturbation can be made arbitrarily small uniformly on that compact interval. Call the result $P$, so $\sigma P\ge c>0$ there. For $k=0$ take $P=\sigma$.

Vary $y_0,\ldots,y_k$ from $u_0,\ldots,u_k$ and define
$$
 F_m(h)=\sum_{i=0}^k(y_i(h)^m-u_i^m)-\frac{h^{2m}}{1-r^m}.
$$
For $m=1,\ldots,k+1$ impose the equations
$$
 F_m(h)=hmP(r^{m-1}).
$$
At $h=0$ the Jacobian in the variables $y_i$ is $(m u_i^{m-1})$, invertible by Vandermonde. The implicit function theorem supplies smooth local solutions with $y_i(0)=u_i$. Differentiation gives $y_i'(0)=[z^i]P$ by interpolation at the $k+1$ distinct nodes.

Uniformly for all integers $m\ge k+1$,
$$
 \frac{F_m'(h)}{m y_0(h)^{m-1}}
 =\sum_{i=0}^k y_i'(h)\left(\frac{y_i(h)}{y_0(h)}\right)^{m-1}
 -\frac{2h}{1-r^m}\left(\frac{h^2}{y_0(h)}\right)^{m-1}
 =P(r^{m-1})+o(1).
$$
Indeed the first ratio is identically one. For $i>0$ the ratios and their limits lie in $[0,b]$ for a common $b<1$ near zero. The powers $z^j$ there have Lipschitz constants bounded by $(1-b)^{-2}$ for every integer $j\ge0$. The last term is bounded in absolute value by $2|h|/(1-r)$. Thus $\sigma F_m'(h)>0$ for every tail order throughout a common small positive interval. Integration from zero gives the required signs.

Choose a sufficiently large integer $d>k+1$ and set $h=r^{d/2}$. Append the unchanged entries $u_{k+1},\ldots,u_{d-1}$ and stop. Then $h^{2m}/(1-r^m)$ is exactly the discarded geometric tail, so these $F_m(h)$ give the actual finite excesses, including exact prescribed zeros. The list is positive and strictly decreasing by continuity and $y_k(h)>r^{k+1}$. Finally set
$$
 \alpha=\left(1+(1+q)\sum_{i=0}^{d-1}\sqrt{y_i}\right)^{-1},
 \qquad \lambda_{i+1}=\alpha\sqrt{y_i}.
$$
Section 2 realizes it with $\rho=1-\alpha$. The construction gives existence without a bound here on the minimum number of rates.

## 5. Reproduction and scope of the search

**Finite evidence.** For $q=1/2$ take $y_i=4^{-i}+10^{-5}[z^i](z-1/2)(z-1/8)(z-1/32)$ for $0\le i<16$. The [rational check](../../experiments/003-probability/check_realization.py) finds precisely $a_2,a_6<0$ and all other signs positive through order 24. Since $1>y_0>\cdots>y_{15}>0$ and $\sum y_i^{12}<1$, all subsequent even signs are positive as well. This tests the spectral inequalities. The rates and weights are supplied existentially by §2. [Output](../../verification/003-probability/realization.txt) at the revision containing this note, Python 3.12.16 with assertions enabled.

**Priority OPEN.** Searches on 16 December included negative AR persistence and infinite divisibility, hyperexponential innovations, discrete Van Dantzig products, prescribed power-sum signs, total positivity and multiplicative inverse eigenvalue problems. No exact AR spectrum or sign classification was identified in the results examined. Relevant overlaps limit any interpretation of this search.

- [Donnart–Simon v1](https://arxiv.org/pdf/2604.05670v1#page=13), §4.1 (23), gives the one-rate formula without a zero atom. Their discrete Van Dantzig discussion already compares power sums. See [the source question and antecedents](expanding.md) for the separate range $0<t\le1$.
- Positive simple eigenvalues are classical in total positivity. See [Eveson (1997)](https://doi.org/10.1112/S0024609396002299) for background. Section 1 checks the argument for the ordered limiting list with arbitrary finite mixing measure, including atoms and unbounded supports.
- Diagonal scaling and fixed-point arguments have a substantial literature. [Hadeler (1969)](https://doi.org/10.1016/0024-3795(69)90008-1) considers the symmetric positive definite case. The algebraically closed field result discussed by [Dias da Silva (1986)](https://doi.org/10.1016/0024-3795(86)90020-0) alone gives no positivity of the scaling. Here one can choose the rates before scaling the generally nonsymmetric matrix. No novelty is claimed for the inverse problem technique.
