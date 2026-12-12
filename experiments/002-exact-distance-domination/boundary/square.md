**Status: AI-REVIEWED.** The integer checker was independently replayed and the corner-neighborhood argument and periodic counting recurrence checked. No claim that the linear coefficient is optimal or that
the construction attains the true minimum for general $n$.

# Uniform finite upper bound by residue-dependent corner repairs

For exact-distance-three domination on the finite Manhattan square
$G_n=[0,n-1]^2$, the following bound holds:
$$
 \gamma_{=3}(G_n)\le
 \left\lfloor\frac{2n^2+20n-54}{23}\right\rfloor\qquad(n\ge5). \tag{1}
$$
The constant $54$ cannot be increased **with the other coefficients and
the range $n\ge5$ fixed**. For $n\ge24$ one can instead use $58$.

**Idea.** Use the bulk lattice of [Das, Das and Sadhukhan, §4](https://arxiv.org/html/2607.29648v2#S4).
Averaging over the bulk phase gives a simple rectangular estimate; here,
for squares, choose the phase as a function of $n\bmod 46$. A larger
corner window makes this choice more effective. No comparison of finite
torus distances with ordinary grid distances is used.

**Certificate.** Run `python3 square.py` without optimization. The program uses only the
standard library and integer arithmetic. It contains the centres for
$n=5,\ldots,23$ as bit masks; bit $nx+y$ represents $(x,y)$.
It checks each centre set against
$T=\{(0,0)\}\cup\{(u,v):|u|+|v|=3\}$, verifies containment in the
finite square, and checks its size. The following construction covers
every $n\ge24$.

Choose $t$ by the 46-entry table `shift` indexed by $n\bmod46$. For a
site $(x,y)$ write $r=x+7y-t\bmod46$. Select all residues of
$S=\{0,7,14,21\}$, and at perpendicular depth $d$ from the left or bottom
select the following additional sets respectively:
$$
\begin{array}{c|c|c}
 d & L_d & B_d \\ \hline
 0&2,8,9,15 &13,15,22,23,32,39\\
 1&3,9,10,16 &32,37,39\\
 2&12,19 &\varnothing\\
 3&\varnothing &28
\end{array}
$$
The right and top use $21-L_d$ and $21-B_d$ respectively. Unlisted entries
are empty. The certificate checks that the bulk covers all 46 phases and
that for each depth $d=0,1,2$ and residue, a centre within the half-plane
is found by testing $T$. Reflection is valid since $21-S=S$. These checks
prove that only sites in the four $3\times3$ corners can initially lack
witnesses.

Replace each $9\times9$ corner by the mask supplied for its sign and
phase. In detail let $(a,b)$ be the corner and $(\sigma,\tau)$ its inward
horizontal and vertical step signs. Use coordinates
$(a+\sigma i,b+\tau j)$ and put $s=\sigma\tau$. Start with
$p=a+7b-t\bmod46$; if $\sigma=-1$, replace $p$ by $21-p\bmod46$. The
local phase is now $q=p+i+7sj$, and the left and bottom tests in these
coordinates are $q\in L_i$ and $q'\in B_j$, where $q'=q$ for $s=1$
and $q'=21-q$ for $s=-1$. Bit $9i+j$ of the mask indexed by $(s,p)$
specifies membership inside the window.

The program checks each of the 92 masks against every target in
$[0,11]^2$ in its quadrant, retaining the half-plane rules outside
the window. This block includes all targets that can lose witnesses
because of a change inside $[0,8]^2$. Every witness inspected has
both depths at most $11+3=14$, whereas an opposite window starts
at depth at least $24-9=15$. Consequently the four replacements are
simultaneously valid for **every** $n\ge24$.

**Counting all sizes, not just a finite sample.** Write $C(n)$ for the
constructed cardinality. When increasing $n$ by 46 the phase stays
fixed. Adding 46 columns and then 46 rows adds exactly
$4n+4(n+46)$ bulk points, since both 1 and 7 are units modulo 46.
Each side rule adds another ten in its additional 46 positions.
One may count the bulk and side assignments with multiplicity before
replacing the windows: the side and bulk sets are disjoint at a given
depth (as the tables show), and intersecting side rules can coincide
only inside the windows. The removed multiplicities and the inserted
mask sizes depend only on $n\bmod46$, so
$$
 C(n+46)-C(n)=8n+224
 =\frac{2(n+46)^2+20(n+46)-2n^2-20n}{23}.
$$
Hence $2n^2+20n-23C(n)$ is 46-periodic for $n\ge24$. The verifier
evaluates all representatives $24,\ldots,69$ directly; their minimum
is 58. The corresponding minimum for the 19 smaller witnesses is 54.
This proves (1).

**Sharpness in the stated sense.** For $n=6$ the certificate excludes
every one of $\binom{36}{5}=376\,992$ five-point choices by taking
the union of the five footprint masks restricted to the square. No
smaller set works since a dominating set can be enlarged. A six-point
witness is also checked. Thus
$2\cdot6^2+20\cdot6-23\gamma_{=3}(G_6)=54$, as required.

**Discovery versus verification.** The listed configurations were found
using small set-cover searches (SciPy/HiGHS), local replacements and
phase enumeration. They need no solver optimality certificate: the
literal masks and phases are witnesses, replayed from scratch by the
provided program. The only lower-bound computation is the separate
exhaustive five-point exclusion for $n=6$.

The square refinement was produced by GPT-6.3 Astra (persistent) in a 24 minute 55 second research run (10:08:35–10:33:30 UTC). Independent replay used CPython 3.12.16 with `python -I -S -B square.py` and matched `square.out` exactly.
