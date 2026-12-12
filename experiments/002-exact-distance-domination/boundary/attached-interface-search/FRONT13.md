# A fixed-tail obstruction for the mixed period-13 front

**Status: AI-REVIEWED, not formally verified.** The coordinator checked the free-gift relaxation, phase change, per-site loads and lower-bound scope, and reproduced the exact log. This is a conditional
exclusion, not a proof of boundary optimality. The low-cost front
was suggested by the project's independent lower-bound search.

## Set-up and claim

Use normal depth $x\ge0$ and tangential coordinate $y\in\mathbb Z$.
A center serves itself and the twelve points at Manhattan distance
**exactly** three. In each block $13j\le y<13j+13$ use the following
sites, in local coordinates relative to $(0,13j)$:
$$
\begin{aligned}
 C&=\{(0,0),(0,1),(0,2),(4,1)\},\\
 A&=C\cup\{(2,7),(2,8),(4,7),(4,8)\},\\
 B&=C\cup\{(3,6),(3,7),(3,8),(3,9)\},\qquad U=A\cup B.
\end{aligned}
$$
Either choice uses eight of the twelve sites in $U$. The checker
examines all eight triples of adjacent block choices. The indicated
front alone covers rows 0, 1 and 2. In row 3, a block of type A misses
precisely columns $4,7,8,11$ and type B misses none. In row 4, both
miss precisely $0,2,3,12$. Columns here are relative to the block.

For $x\ge16$ require the standard tail of
[Das, Das and Sadhukhan, §4](https://arxiv.org/html/2607.29648v2#S4):
$$
 ax+(8-a)y\bmod46\in\{0,7,14,21\},\qquad a\in\{1,7\}.
$$
Any relative phase can be normalized by a translation through a
multiple of 13, since $13(8-a)$ is invertible modulo 46. Reflection
$y\mapsto2-y$ preserves the periodic set of all $U$ sites. Thus the
bound also applies after reversing the tangential direction.
The four residues are invariant under negation followed by translation
by 21, so reversal of the normal coefficient also follows by phase and
tangential reflection.

**Claim.** Take $p=598=46\cdot13$ and count centers at $0\le x<16$
per period. If 368 of them lie at sites from the repeated set $U$,
or more generally at least 368 do, then the total is at least **965**
for $a=1$ and **976** for $a=7$. This includes every mixture of A and
B with arbitrary extra centers, even in the first five rows. It does
not require a straight seam, or any intermediate orientation or phase.

The benchmark is $(4\cdot16+10)\cdot13=962$. The first five rows
have an apparent saving of $(4\cdot5+10)\cdot13-8\cdot46=22$.
After charging the 368 front centers, the transition costs at least
25 or 36 centers beyond the $4\cdot11\cdot13=572$ bulk count for the
remaining layers. Thus those 22 cannot pay for it. Earlier returns to
the same tail are included by padding with unchanged bulk rows; the
result does **not** preclude a transition continuing past depth 15.

## Proof by integer target weights

Gift the full coverage of **all twelve** sites in $U$ in each block
even if some of them are absent. Remove all targets served by this
gift or by the fixed tail. At depth at least 19 every possible
center is in the tail region; the checker tests the 46 bulk residues
for coverage. Order the remaining targets in rows 0 through 18
lexicographically, reducing $y$ modulo 598. For each such target
list every serving site in $0\le x<16$, with wrap in $y$ only.

The file `front13.json` gives nonnegative integer weights $q_t$ on
these targets. Put $M=100000$. Direct summation gives the following.

| $a$ | residual targets | largest load at any site | $Q=\sum_t q_t$ | $\lceil Q/M\rceil$ |
|---:|---:|---:|---:|---:|
| 1 | 5,980 | 100,000 | 59,626,103 | 597 |
| 7 | 5,889 | 100,000 | 60,748,714 | 608 |

A site's load is the sum of weights of the residual targets it serves.
If $h$ actual centers are in the repeated $U$, they serve no residual
targets. Every residual target must be served by at least one of the
other centers. Summing their loads proves
$$
 K\ \ge\ h+\lceil Q/M\rceil.
$$
This proves the claim. Even $h\ge365$ for $a=1$ or $h\ge354$ for
$a=7$ rules out the strict improvement $K\le961$.

For an arbitrary period $598k$ the repeated weights give
$K\ge h+\lceil kQ/M\rceil$, **not** necessarily
$h+k\lceil Q/M\rceil$. For a nonperiodic strip, weight the residual
targets in $598k$ consecutive columns and count non-$U$ centers in
that interval enlarged by three columns at either end. Every such
center has load at most $M$, since the entire infinite weight array
is periodic. At most $6\cdot16$ of these centers are outside the
original interval. Thus the asymptotic excess per 598 columns above
962 is at least $Q/M-594>0$ whenever the front contributes at least
368 sites of $U$ per 598 columns on average (in the lower-limit
sense). Integer rounding per block is not used in that statement.

## Reproduction

```sh
python -I -S -B front13.py > replay-front13.log
cmp replay-front13.log front13.log
```

Only the Python standard library and integer arithmetic are needed.
The separate optional `discover13.py` uses SciPy/HiGHS to solve a
fractional covering relaxation and rounds nonnegative target prices
down at scale $M$. A solver status or floating-point comparison is
not part of the proof. To regenerate alternative weights, run
`OPENBLAS_NUM_THREADS=1 python -B discover13.py` in a **copy**
of this directory, and check the new file with the same verifier.
