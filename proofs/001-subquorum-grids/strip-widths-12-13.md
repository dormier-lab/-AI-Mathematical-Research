# Widths 12 and 13: exact transfer proof for every length

**Status: AI-REVIEWED, computer-assisted.** The transfer and induction were audited separately. The source was rebuilt with GCC 14.2.0 and both certificates were replayed with byte-identical logs. No Lean/formal certificate or human review is claimed; this does not settle arbitrary widths.

**Statement.** For $w=12$ or $13$ and all $n\ge1$,
$\Omega(P_w\square P_n)=\psi_{sq}(P_w\square P_n)=\beta_2(P_w\square P_n)=F(w,n)$.
Here $\Omega$ is the upper relaxation from [Lemma 2.4](https://arxiv.org/html/2609.25128v4#S2). The sandwich using [Theorems 3.1 and 7.1](https://arxiv.org/html/2609.25128v4#S7) reduces the assertion to computing $\Omega=F$. We use the paper's full-vector max-plus argument, but our checker uses an independently implemented compressed transition and imports no source tables from upstream.

## State invariant and transition audit

Process cells in row-major order across a frontier of width $w$; this is equivalent to processing the length one layer at a time after a transpose. The frontier queue contains the last $w$ visited cells, padded with empty cells initially. Its oldest cell is above the new one. Its newest is to the left, except at the beginning of a layer, where it is retained but is not adjacent. The experiment is for the upper relaxation, so a completed matching endpoint has no local degree cap.

- Old symbols are E (empty), U (completed endpoint or singleton with no occupied neighbor and only the lower neighbor unseen), D (singleton with its allowance exhausted), and V (an endpoint requiring a partner below).
- Only the newest cell may also be Z (fresh singleton with no occupied predecessor) or R (endpoint requiring a right partner). An occupied new cell spends Z's allowance, changing it to D; an empty neighbor lets Z fold into U. After its right neighbor is decided, a spare singleton and a completed endpoint admit exactly the same remaining possibilities and can share U.
- A promise from above or from the left forces a matching endpoint; two simultaneous promises are forbidden. With no promise, a new occupied cell may start a right or down match or be a singleton, provided it does not violate an exhausted old singleton. For a new singleton, the processed neighbors determine whether its allowance is already exhausted. Changing layers excludes right promises leaving the layer and ignores the retained previous-layer cell as a geometric neighbor.
- Boundary readout permits no pending match below. The base-four bit mask tests every old digit for V; the newest digit is checked separately. Doubled weights are two for a singleton and one for any endpoint. Unreachable coordinates use 0 in the encoding, while a reachable score $s$ uses $s+1$. The finite run cannot overflow a 16-bit score; induction is over abstract integer max-plus vectors, not finite word arithmetic.

These rules preserve the exact best score for every reachable compressed frontier; each legal configuration generates a path of transitions, and reconstructing the decisions of a terminal path gives a feasible pair. The U merge is legal because it preserves occupancy, past score, and the complete set of continuations, not just the terminal value.

## Certificates and extension

At a layer boundary let $V_n$ be the full vector, using $-\infty$ for unreachable states, and let $A_w$ be the fixed one-layer max-plus transfer. It is translation-equivariant on these vectors. A coordinate-by-coordinate check of $V_{h+p}=V_h+\Delta$ therefore proves $V_{n+p}=V_n+\Delta$ for every $n\ge h$; terminal readout translates by the same doubled gain. The checker also compares every terminal value from 1 to $h+p$ with $2F$.

| width | $h$ | period $p$ | doubled gain $\Delta$ | coordinates checked | log |
| ---: | ---: | ---: | ---: | ---: | --- |
| 12 | 22 | 2 | 24 | 25,165,824 | [width 12](../../experiments/001-subquorum-grids/logs/width-12.txt) |
| 13 | 25 | 3 | 40 | 100,663,296 | [width 13](../../experiments/001-subquorum-grids/logs/width-13.txt) |

For a concise formula check, let $B(t)=t-2\lfloor t/3\rfloor$. Then
$2F(w,n)=wn+\max\{(w\bmod2) B(n),(n\bmod2) B(w)\}$.
For even $w$ the correction depends only on the parity of $n$. For odd $w$ and $n\ge w+4$, $B(n)\ge n/3\ge (w+4)/3\ge B(w)$, so the first correction dominates and grows by one every three layers. The two verified starting points are in these ranges. This closes the induction for all lengths.

## Reproduction

From the repository root:

    g++ -std=c++17 -O3 -march=native -Wall -Wextra -pedantic experiments/001-subquorum-grids/strip-verifier.cpp -o strip-verifier
    ./strip-verifier 12 22
    ./strip-verifier 13 25

The checker compares all vector entries, including unreachable entries. The committed logs are the normal stdout, not substitutes for that check. Source SHA-256: 039cf7d1635a0c7cfbb6cb67c30b9fc000d61dd48e40ef5f371a6ae62d156c47.
