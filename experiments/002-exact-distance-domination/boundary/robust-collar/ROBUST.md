# A robust collar inequality

**Status: AI-REVIEWED, not formally verified.** The coordinator cross-checked the finite argument and replayed the repair table checks. This is a finite comparison theorem,
not a claim that unrestricted minimizers have a nearly periodic collar.
It uses only the density bound and explicit local replacements.

Use the square $Q_n$, pattern $B$, depth $r$, exterior $E$, six-layer
collar $A$, inside $I$ and fixed-core minimum $g_w(n;B)$ of
[the collar lemma](../../../../proofs/002-exact-distance-domination/six-layer-collar.md). Assume $w\ge3$ and $n\ge2w+12$.
Let $D$ be **any** feasible set in the square, with
\[
 U=(B\setminus D)\cap A,\quad V=(D\setminus B)\cap A,\quad
 u=|U|,\quad v=|V|.
\]
For a side $s$ let $d_s$ be its inward depth. Define
$(c_0,c_1,c_2,c_3,c_4,c_5)=(3,4,3,2,2,1)$. Then
\[
 g_w(n;B)
 \le |D|+u+
   \sum_{p\in V}\ \sum_{s:\,w\le d_s(p)\le w+5} c_{d_s(p)-w}
 \le |D|+u+8v.                                           \tag{R}
\]
For a noncorner extra center, meaning one included by only one side in
the sum, its charge is at most four, not eight.

## 1. Interior comparison with extra collar centers

In the full lattice start with $B$, replace its restriction to $I$ by
$D\cap I$, and also select the extra points $V$ in the collar. A target
within distance three of $I$ has all possible witnesses within six of
$I$, hence in $A\cup I$. The new pattern contains all the $D$ centers
there, so this target is covered. Farther away, the old $B$ witnesses
still work. Repeat the modifications with spacing $L>n+46$ divisible
by 46 as in Part I of the collar lemma. The modifications, including
$V$, are in translates of $Q_n$ at distance greater than six from each
other. The periodic density bound gives
\[
       |D\cap I|-|B\cap I|+v\ge0.
\]
Now in the finite square form
$D_0=(D\cap E)\cup(B\cap(A\cup I))$. This agrees with $B$ on the whole
core, and
\[
       |D_0|=|D|+u-(|D\cap I|-|B\cap I|+v)\le |D|+u.
\]
It need not yet be a cover.

## 2. Which targets can lose their witnesses?

If $r(x)\ge w+3$, every possible witness of $x$ is inside the prescribed
core, and the full-plane $B$ cover applies. Otherwise $r(x)\le w+2$;
thus $x$ might be **outside the core or in any of its first three
layers**. No point of $I$ could witness such an $x$, since their depths
differ by at least four. If $x$ is not covered by $D_0$, take any of
its witnesses in $D$, including itself if applicable. This point must
be some $p\in V$, since those are the only other removed points.

Choose a side $s$ attaining $r(x)=d_s(x)$. The function $d_s$ is
1-Lipschitz. Therefore $w\le d_s(p)\le w+5$, so the pair $(p,s)$ occurs
in (R).

## 3. Complete coordinate table for repairing one pair

For the four sides choose coordinates
$(d,j)=(x,y),(n-1-x,y),(y,x),(n-1-y,x)$, respectively. All four
maps preserve Manhattan distance. Write the extra point as
$p=(w+z,j_0)$ in these coordinates, and write a target as
$(w+t,j_0+k)$. All potentially lost targets for this pair have
$-3\le t\le2$ and $|t-z|+|k|\in\{0,3\}$. In the table the entries in
the six middle columns are the **complete possible sets of $k$**;
a dash denotes the empty set and $\pm a$ denotes both signs.
For the final column $J_z$ select the sites
\[
                    (w-1,j_0+h),\qquad h\in J_z.
\]

| $z$ | $t=-3$ | $t=-2$ | $t=-1$ | $t=0$ | $t=1$ | $t=2$ | $J_z$ |
| ---: | --- | --- | --- | --- | --- | --- | --- |
| 0 | 0 | $\pm1$ | $\pm2$ | $0,\pm3$ | $\pm2$ | $\pm1$ | $-2,-1,1$ |
| 1 | — | 0 | $\pm1$ | $\pm2$ | $0,\pm3$ | $\pm2$ | $-2,-1,0,2$ |
| 2 | — | — | 0 | $\pm1$ | $\pm2$ | $0,\pm3$ | $-3,0,3$ |
| 3 | — | — | — | 0 | $\pm1$ | $\pm2$ | $-2,2$ |
| 4 | — | — | — | — | 0 | $\pm1$ | $-1,1$ |
| 5 | — | — | — | — | — | 0 | $0$ |

To check every entry, in the six columns the allowed differences
$k-h$ from a new center are respectively
\[
 \{\pm1\},\quad\{\pm2\},\quad\{0,\pm3\},\quad
 \{\pm2\},\quad\{\pm1\},\quad\{0\}.
\]
Indeed $|t+1|+|k-h|$ must be zero or three. Adding the corresponding
difference set to $J_z$ contains all the entries in its column and row.
In particular, the zero possibility at $t=-1$ merely selects the
target itself. At no point is a distance-one or distance-two witness
used.

Since $p$ has depth at least $w$ from **every** side, its tangential
coordinate lies in $[w,n-1-w]$. The shifts have absolute value at most
three and $w\ge3$, so every proposed repair is inside the square even
at a corner. Its depth from $s$ is $w-1$ and hence it belongs to $E$.
Adding all repairs therefore preserves the fixed core. Their count is
bounded above by the sum in (R); overlaps only reduce it.

Opposite depths sum to $n-1>2(w+5)$, so at most one side per coordinate
axis can include $p$ in that sum. This proves the final bound of (R).
If $n=2w+11$ the at-most-two-sides assertion may fail, but two opposite
eligible depths on one axis must then both equal $w+5$, of combined
charge $1+1=2$. Thus (R) itself remains valid at this endpoint as well.

## 4. Conditional consequence

Fix a width $w\ge3$ for which the fixed-core minimum, optimized over
phase and symmetry, is $(2n^2+20n)/23+O_w(1)$. If a sequence $D_n$
admits choices $B_n$ with $u_n+v_n=o(n)$ on these collars, then
\[
          |D_n|\ge (2n^2+20n)/23-o(n).
\]
There is no constraint on the arrangement inside the collar. More
quantitatively, any saving of $\varepsilon n$ relative to the displayed
polynomial forces $u_n+8v_n\ge\varepsilon n-O_w(1)$ for **every** such
choice of phase and symmetry. The theorem does not establish that
a nearly matching collar exists for any unrestricted optimizer, nor
does it rule out savings when the collar has a linear number of defects.

