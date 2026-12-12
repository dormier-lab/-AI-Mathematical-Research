**Status: AI-REVIEWED.** The general-radius and length-three cases were independently checked. No priority claim, human verification, or formalization.

# Rigidity of planar path neighbourhoods

Fix integers $r\ge 1$ and $\ell\ge 3$. A *bar* is a set of $\ell$ consecutive lattice sites in a row or column of $\mathbb Z^2$. Its footprint is the **ordinary** closed Manhattan neighbourhood
$$
F_r(B)=\{p:d_1(p,B)\le r\}.
$$
The bars may initially point in either direction. A tiling means that their footprints partition the entire lattice. No periodicity or common orientation is assumed.

**Claim.** Up to translation and a signed coordinate permutation, every such tiling consists of the bars
$$
 B+\lambda,\quad B=\{(0,j):0\le j<\ell\},\quad
 \lambda\in L=\langle g,h\rangle_{\mathbb Z},\qquad
 g=(2r+1,-1),\quad h=(-r,\ell+r).
$$
Conversely these bars tile. Write $q=2r+1$ and $S=q\ell+2r^2$. The period lattice is
$$
 L=\ker\big((x,y)\mapsto x+qy\bmod S\big).
$$

[Araujo, Dejter and Horak, *A Generalization of Lee Codes*, Theorem 8](https://arxiv.org/pdf/1210.5863#page=8) establish existence in this plane problem, including the cyclic labelling construction on p. 10. Our focus is necessity. Their displayed planar label uses inconsistent coefficients in adjacent lines on p. 10; the formula above follows their generators and is independently verified in §4. The lower cutoff on $\ell$ matters: their Theorem 11 gives a non-lattice-like example at $r=1,\ \ell=2$.

For $r=3$ and $\ell=4$, the footprint also equals the union of the four *closed exact* distance-three coverage sets, as the rows in [Das, Das and Sadhukhan, §4.1](https://arxiv.org/html/2607.29648v2#S4.SS1) show. The claim then classifies four-bar tilings in the exact-distance problem. It does not assert that every optimal infinite dominating set has such a decomposition, nor does it determine other exact-distance densities.

## 1. Separation and side contacts

Bars from different tiles have set distance at least $q$: otherwise a lattice point halfway along a shortest path would be within $r$ of both. Choose one bar and normalize it to $B$ as in the claim. Call any point of a bar a *center*. For a site $p$ at distance $r+1$ from $B$, any covering center $z$ satisfies
$$
 q\le d_1(z,B)\le d_1(z,p)+d_1(p,B)\le q.
$$
Every step of a shortest path from $p$ to $z$ must therefore increase the distance to $B$ by one.

For $1\le j\le \ell-2$, apply this rule to $(r+1,j)$. As long as its height is strictly between the two ends of $B$, only a step to the right increases distance. Thus $(q,j)$ is a center. If $\ell\ge4$, these centers are consecutive, so belong to one bar, which must be vertical. There is a separate argument below for $\ell=3$.

We will use the top-right contact whether or not the east bar is vertical. The site $(r,\ell)$ has distance $r+1$ to $B$. Its witness has form
$$
 c=(a,\ell+2r-a),\qquad r\le a\le 2r,
$$
since all $r$ steps go up or right. It is not in the same bar as $(q,\ell-2)$ because both coordinates differ. Their separation gives
$$
 4r+3-2a\ge 2r+1,\qquad a\in\{r,r+1\}. \tag{1}
$$

**The three-site case.** Suppose $\ell=3$ and $(q,1)$ is on a horizontal bar $E$. Separation from $B$ forces $E$ to run from $(q,1)$ to $(q+2,1)$. Applying the side rule to the middle of $E$ in the upward direction forces another center $b=(q+1,q+1)$.

If $a=r$ in (1), the site $(r+1,2)$ needs a witness $(j,3+2r-j)$ with $r+1\le j\le q$. For $j\le2r$ it differs in both coordinates from $c$ and is at distance $2(j-r)\le 2r$ from $c$. For $j=q$ it is $(q,2)$, one step from $E$ but off that bar. Both possibilities contradict separation.

Thus $a=r+1$ and $c=(r+1,r+2)$. Its bar cannot extend left or down by separation from $B$. Extending two steps to the right puts it within
$$
 r+1+\max\{r-2,0\}\le 2r
$$
of $E$. Extending two steps upward instead puts it within the same distance of $b$, which is not on that vertical line. This excludes the horizontal choice for $E$.

Consequently for every $\ell\ge3$, the east and west bars are vertical with bottom points $(q,s_E)$ and $(-q,s_W)$, where $s_E,s_W\in\{-1,0,1\}$.

## 2. The four corners fix the shifts

If the top-right choice is $a=r+1$, the east bar cannot include $(q,\ell-1)$: this center would be only $2r$ from $c$. Hence $s_E=-1$. A top-left choice of $r+1$ likewise forces $s_W=-1$. Reflection about the horizontal midline $y=(\ell-1)/2$ shows that a bottom choice of $r+1$ forces the corresponding shift to be $+1$.

The two top choices cannot both equal $r$. Their centers would be at $(\pm r,\ell+r)$, only $2r$ apart. Nor can they belong to the same horizontal bar, since it would contain $(0,\ell+r)$, only $r+1<q$ from $B$. The same argument applies to the bottom. Thus every cap has at least one choice $r+1$, and each side can have at most one. There is exactly one on each cap and one on each side. In particular $s_E=-s_W=\pm1$.

The bar containing the top-right center $c$ cannot extend left or down by separation from $B$. If it extends horizontally to the right, its distance to the east bar is at most
$$
 \begin{cases}
 r+1+\max(0,r-\ell+1),& a=r+1,\quad s_E=-1,\\
 r+\max(0,r+2-\ell),& a=r,\qquad s_E=+1.
 \end{cases}
$$
Indeed, the vertical separation from the top of the east bar is respectively $r+1$ or $r$, and a horizontal extension uses $\ell-1$ steps of the initial gap. Both displayed bounds are at most $2r$. Therefore $c$ is the bottom of a vertical bar. The other three corner bars are vertical by reflection.

## 3. Propagation and exhaustion

After a reflection assume $s_E=-1$. The six forced vertical bars have bottoms at
$$
 U=\{\pm g,\ \pm h,\ \pm(g+h)\}
$$
relative to $B$. At any vertical bar the rule is either $U$ or its mirror $U'$ in the vertical axis. Each set is closed under negation. Every member of $U$ has a **distinct** member of $U'$ at distance two: match $g$ with $(q,1)$, $h$ with $(-r-1,\ell+r-1)$, and $g+h$ with $(r,\ell+r)$, and also take negatives. Since $2<q$, the presence of the preceding bar at the reverse offset prevents a forced neighbour from having the other rule. Induction therefore forces every translate by $L$.

The determinant of $g,h$ equals $q(\ell+r)-r=S$. Both vectors are in the kernel of the stated surjection, proving the kernel identity. The footprint has $\ell$ rows of length $q$ and two tails of total size $2r^2$, hence size $S$. Since the forced translates are disjoint, no two of its sites agree modulo $L$. They therefore represent every coset, leaving no room for any additional bars.

## 4. Direct check of existence

For completeness the proposed lattice always works. If two translates intersect, a nonzero vector $(x,y)=a g+b h$ separates two bars by at most $2r$. In particular
$$
 |x|\le 2r,\qquad |x|+|y|\le 2r+\ell-1.
$$
Then $|b|S=|x+qy|\le q(2r+\ell-1)<2S$, so $b=0,\pm1$. For $b=0$, $|x|=q|a|\le2r$ gives $a=0$. Otherwise negate the vector if needed so $b=1$. The inequality $|qa-r|\le2r$ gives $a=0$ or $1$. But both $h$ and $g+h$ have norm $2r+\ell$. This contradiction proves disjointness. The coset count in §3 now proves coverage.

## 5. Relation to perfect distance-dominating sets

In the terminology of [Araujo, Dejter and Horak, §1](https://arxiv.org/pdf/1210.5863#page=2), an $r$-PDDS with induced components $P_\ell$ requires a unique component at distance at most $r$ from each lattice site, and a unique nearest vertex within it. A path component cannot turn: the missing corner of a right-angled turn would either complete a four-cycle if selected, or have two equally close neighbours in that component if unselected. Thus every such component is a straight bar. Conversely a straight bar has a unique nearest site to every lattice point, and distinct bars of a tiling are separated by at least $q$. The claim is therefore also a uniqueness statement for these planar $r$-PDDS structures.

No computational enumeration is required for the proof.
