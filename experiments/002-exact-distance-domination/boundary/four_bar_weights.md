**Status: AI-REVIEWED.** The finite-size scope and stability argument were independently reviewed, and the integer certificate was replayed. No claim of optimality or priority.

# A four-bar boundary certificate

**Claim.** For any exact-distance-three dominating set of $M$ points in an $m\times n$ rectangle with $m,n\ge20$,
$$
G:=23M-2mn \ \ge\ \frac{3}{2}(m+n)+\frac{36}{5}.
$$
For a square of side $n\ge20$ this gives
$$
\gamma_{=3}(G_n)\ge\left\lceil\frac{2n^2+3n+8}{23}\right\rceil,
$$
because $G$ is an integer.

## Why use four-point bars?

A single center covers 13 sites before truncation, but four centers in a straight line cover only 46 distinct sites. Their coverage near an edge also has a different shape. The finite stability bound measures exactly how much we can lose by treating all centers outside four-point bars separately.

Put $N=mn$ and use the definitions of $B,L$ from the [finite stability argument](../../../proofs/002-exact-distance-domination/finite-bar-stability.md): $B$ counts all exterior incidences and $L$ counts selected points not in straight four-point components of the ordinary adjacency graph. We use
$$
L\le3(G-B). \tag{F}
$$
Partition the selected points into groups $P$: take each straight four-point component as one group and every remaining selected point as a singleton. Let $C_P=\bigcup_{u\in P}T(u)$ be the full lattice footprint and $B_P=\sum_{u\in P}|T(u)\setminus R|$, where $R$ denotes the rectangle. The first is a union; the second counts incidences with multiplicity.

## The weights

For a point inside the rectangle let $i,j$ be its distances to the nearer vertical and horizontal sides respectively, starting at zero. When $i,j<10$, take the entry in row $i$, column $j$ of this zero-indexed symmetric matrix:
$$
\begin{pmatrix}
79&29&13&15&27&37&31&29&30&35\\
29&17&5&0&0&0&6&5&0&0\\
13&5&0&0&0&0&0&0&0&0\\
15&0&0&0&0&0&0&0&0&0\\
27&0&0&0&0&0&7&0&0&0\\
37&0&0&0&0&0&4&2&0&0\\
31&6&0&0&7&4&14&9&6&5\\
29&5&0&0&0&2&9&10&8&3\\
30&0&0&0&0&0&6&8&4&0\\
35&0&0&0&0&0&5&3&0&0
\end{pmatrix}.
$$
Else, if $d=\min(i,j)<10$, take entry $d$ of $(35,0,0,0,0,0,11,6,0,3)$. Give the remaining sites weight 4. All weights $f$ are nonnegative. The matrix sums to 736 and the side vector sums to 55. Consequently
$$
\sum_{x\in R}f(x)=4(m-20)(n-20)+110(m+n-40)+4\cdot736
=4N+30(m+n)+144.
$$

The local certificate is that, for every singleton or horizontal or vertical four-point bar $P\subset R$,
$$
\sum_{x\in C_P\cap R} f(x)\ \le\ 4|C_P|+18 B_P. \tag{W}
$$

## Finite coverage of the certificate

The accompanying standard-library Python program checks (W) by exact integer arithmetic for all three group shapes, every placement, and all ordered dimensions in $\{20,\ldots,30\}^2$. No enumeration of dominating sets is required.

Here is why it suffices. In one coordinate let the group span $s$ steps, where $s=0$ or $3$, and have depths $a,b$ from its two extremes to the respective sides, so the dimension is $a+s+b+1$. The footprint extends at most three steps beyond an extreme. A side at depth at least 13 therefore affects neither the weights nor truncation. For a dimension greater than 30 replace it by 30, preserving depths below 13 and keeping all others at least 13. This is possible because the new depth sum is $29-s\ge26$, and at most one old depth is below 13. If neither depth is below 13 choose new depths $13,16-s$. The construction is independent in the two coordinates, preserving every footprint weight and every exterior incidence.

## Summation

Because the groups cover $R$ and the weights are nonnegative, the sum of all the left sides of (W) is at least the weight of $R$. By the row table in the component proof, $|C_P|=46$ for a four-point bar; the singleton footprint has size 13. Summing (W) and applying (F) thus gives
$$
\begin{aligned}
4N+30(m+n)+144
&\le 4\left(46\frac{M-L}{4}+13L\right)+18B\\
&=46M+6L+18B\\
&\le 46M+18G=4N+20G.
\end{aligned}
$$
This proves the claim. The weight search used linear and integer programming; no bound or optimality judgment from a numerical solver is used. The complete input is the displayed weights and three group shapes, embedded in the checker. Run the program with Python 3 and no arguments. The accompanying log records the interpreter version, case counts, minimum slack and SHA-256 digest.
