# Why tight residue-only bar weights reduce to parity

**Status: AI-REVIEWED, not formally verified.** The coordinator checked the elementary cyclotomic argument. A separate worker obtained the same kernel by computing a polynomial gcd.

Use either bulk residue label, $\ell=x+7y$ or $\ell=7x+y$ modulo 46, choosing the standard orientation that has one footprint site of each residue. For the other orientation let $c(r)$ count sites of residue $r$ in its 46-site footprint. Direct enumeration gives $c=2$ on $\{5,6,43,44\}$, $c=0$ on $\{19,20,29,30\}$ and $c=1$ elsewhere (transpose for the other label). Suppose residue weights $f_r$ price a standard four-bar at $\sum_r f_r$ and every translate of the other bar at no more than that same cap. Averaging over all 46 translates makes every cap an equality. Hence
\[
  \sum_r (c(r)-1) f_{r+t}=0\quad\text{for all }t.
\]
Write $d_r=c(r)-1$. The circulant convolution kernel has the Fourier modes where $D(z)=\sum d_rz^r$ vanishes for $z^{46}=1$. Both $1$ and $-1$ are roots (the positive and negative entries balance within each parity). At a primitive 23rd root the folded coefficient vector $(d_i+d_{i+23})_{i=0}^{22}$ is not constant, so cannot be a multiple of $\Phi_{23}=1+z+\cdots+z^{22}$. At a primitive 46th root put $z=-\zeta$ for a primitive 23rd root $\zeta$. The coefficient vector $((-1)^i(d_i-d_{i+23}))_{i=0}^{22}$ is also nonconstant (indices $5,6,7,19,20,21$ have entries $-1,2,-1,1,-2,1$). The same irreducibility argument excludes those modes. These are all root orders dividing 46. Thus only the constant and parity modes survive:
\[
 f_r=\alpha+\beta(-1)^r .
\]
This constrains a specific calibration with no cost allowance for wrong bars. It does not exclude coupled state potentials, nonlinear charges, position-dependent near-edge weights, or residue weights adjusted by counts of defects.

Combining the [checkerboard inequality](CHECKERBOARD.md) with the [mixed-residue inequality](../residue-flux/FLUX.md), a possible all-four-bar improvement for period 46 and parallel tail can only have surplus exactly 8 (a multiple of four) and must contain at least three wrong-orientation bars. No such feasible example is supplied.
