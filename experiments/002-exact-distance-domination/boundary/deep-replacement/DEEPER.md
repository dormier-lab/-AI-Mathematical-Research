# Extension to arbitrary eight-layer replacements

**Status: AI-REVIEWED, not formally verified.** The coordinator independently replayed the C++17 certificate for widths seven and eight; the full output matched the archive. A second Astra worker reviewed the reductions and [reran an alternative scan](independent/REVIEW-7-8.md) using the same reductions. This is a restricted result.
It does not give the same lower bound for squares with an unrestricted
core. All domination below is at **exact** Manhattan distance three, with
centers exempt. The pattern is that of [Das, Das and Sadhukhan, §4](https://arxiv.org/html/2607.29648v2#S4).

## Conclusion and conventions

Use the notation of the adjacent Python certificate: in a square of
side $n$, $g_w(n)$ minimizes the number of centers subject to agreeing
exactly on $[w,n-1-w]^2$ with one translate of the pattern
$x+7y\bmod 46\in S=\{0,7,14,21\}$. Then
$$
 g_w(n)=(2n^2+20n)/23+O(1)\qquad(3\le w\le8).
$$
Indeed, the width-three witness already supplies the upper bound.
The calculation below extends the lower bound to $w=8$; agreement
on the larger core at smaller $w$ only narrows the feasible family.

For each side use depth $d$ and tangential coordinate $j$. Central
inversion takes $S$ to $21-S=S$, and a tangential shift absorbs any
phase. Thus the two orientations have bulk $ad+bj\bmod46\in S$ with
$(a,b)=(1,7)$ or $(7,1)$. The free centers are $0\le d<w$, processed
at integer times $jw+d$. The period is $P=46w$. For every target at
depth $0$ through $w+2$ without an unchanged bulk witness, make a
clause of all possible free witnesses (including itself if free).
A clause is satisfied by selecting at least one of its listed sites.
Its list $X$ contains actual **integer** times, from at most seven
consecutive columns. Write $l_X=\min X$ and $r_X=\max X$. Lists are
nonempty, checked by the program. Translating a clause by $46$ columns
adds $P$ to every time; $r_X-l_X<P$.

## Finite scan used for the lower bound

For **each** horizon $H=kP$, consider the sequence $0,\ldots,H-1$.
Sites before time zero are all available as selected at zero cost.
Check only clauses with last candidate in this sequence. In particular,
a clause with $l_X<0$ may be ignored: it already has a witness. A
clause with $r_X\ge H$ is not due. The right end is entirely free:
we minimize over all terminal states, not a prescribed state and not
a cylinder. Any feasible infinite arrangement restricts to a feasible
selection here, and below we verify the same comparison on a long
finite side. Thus the optimum of this scan is a lower bound on
the actual number of selected sites in the scanned interval.

The C++ checker records **unmet** live clauses, unlike the hit bits
of the first Python checker. Initially there are none. At time $i$,
insert clauses starting there. Skipping costs zero and is forbidden
if any unmet clause expires now. Selecting costs one and removes all
clauses hit now. An unmet clause that has expired is never passed
on. Previously met, logically discharged, and not-yet-started clauses
occupy no bit of the state.

## Three reductions, including cut effects

1. **Singletons.** If the sole candidate of any clause is $i$, the
   center at $i$ is compulsory. Charge one whenever such a time is
   scanned. Pre-remove every clause incident to such a center, also
   across a period boundary. This is safe because, for a clause whose
   last candidate lies in the scan, a compulsory candidate is either
   earlier than the scan (hence free) or in it (hence charged), never
   beyond the horizon. A singleton whose time is in the scan itself
   expires in it and must be satisfied, so no additional cost is imposed.
2. **Implication.** Immediately after deciding site $i$, use the actual
   remaining lists $X^+=\{t-i:t\in X,\ t>i\}$ for live unmet clauses.
   If $X^+\subseteq Y^+$, drop $Y$ while retaining $X$. Every future
   choice satisfying $X$ also satisfies $Y$. Even at a finite right
   cut, $Y$ due implies $X$ due, since $r_X\le r_Y$. Equal lists are
   ordered by bit value. Each individual deletion preserves the set
   of admissible continuations with free terminal state; any subsequent
   deletion of $X$ follows the very same rule. No independence of
   successive implications is needed.
3. **Deferral.** At the decision at time $i$, **after** starting new
   clauses and **before** choosing, let $B$ be the currently unmet
   clauses hit by $i$. If $B$ is empty, the choice to pay for $i$ can
   be omitted. Otherwise one may omit that choice only if there is
   a **single common** later time $t=i+\Delta$, $\Delta>0$, belonging
   to every list in $B$. In the code, each mask in `outside` is
   the current hit set minus all targets also hit at one particular
   such offset; it is tested against the unmet state. Keeping only
   maximal overlaps cannot produce an invalid deferral. Replace any
   continuation using $i$ by skipping it and selecting this $t$ if
   $t<H$ (no extra cost if already selected). This preserves every
   due clause, since $t\le r_X$ for $X\in B$; clauses not in $B$
   receive no needed help from $i$. If $t\ge H$ then no clause in
   $B$ is due and one merely skips. An expiring unmet clause has no
   later witness and prevents deferral. It is not necessary to store
   a promise to select $t$: the comparison is with an unrestricted
   optimal continuation at the next step. Backward induction for
   each finite horizon justifies successive omissions. In particular
   no bound on a chain of deferrals is assumed.

These rules preserve the minimum for **arbitrary free terminal state**;
they need not preserve the cost to reach a specified terminal mask of
the unreduced machine. This distinction is essential. The transducer
itself does not look at the horizon, so the same reduced transition
maps work for every $H$.

## Cross-period implementation and equality test

For each orbit the program assigns a bit disjoint from all other
closed life intervals $[l_X,r_X]$ meeting it modulo $P$. It checks
this disjointness again at every non-forced phase. Bits may be reused only at
disjoint times. For phase $i$, `now` is the unique representative in
$[l_X,l_X+P)$ congruent to $i$. If `now` exceeds $r_X$ the target
is absent; otherwise the positive offsets $t-\text{now}$ are its
actual future candidates. In particular the implication test and
deferral use a common offset on the integer line, not merely equality
modulo $P$. All live intervals have length at most $7w$.

Let $A$ be the resulting one-period min-plus map, and $V_k=A^k V_0$
with $V_0$ valued zero on the empty state only and infinite elsewhere.
The checker stores exact integer minima by mask. It tests equality of
the entire normalized maps (finite key sets and every integer value,
not a hash or just the minima). Absent keys stand for infinity.

| $w$ | $a$ | $\min V_1$ | $\min V_2$ | $\min V_3$ | keys in $V_2,V_3$ | exact equality |
|---:|---:|---:|---:|---:|---:|---|
| 7 | 1 | 36 | 74 | 112 | 9,090 | $V_3=V_2+38$ |
| 7 | 7 | 34 | 72 | 110 | 51,781 | $V_3=V_2+38$ |
| 8 | 1 | 40 | 82 | 124 | 9,121 | $V_3=V_2+42$ |
| 8 | 7 | 38 | 80 | 122 | 145,749 | $V_3=V_2+42$ |

Since $A(V+c)=A(V)+c$, these equalities give all later increments.
The sparse table resolves collisions by checking the full key.
Unsigned arithmetic wraps only in bit and hash operations. The
cumulative cost in the performed checks is bounded by the number
of decisions, at most $6\cdot46\cdot8$; indices are guarded far below
32-bit limits. The largest observed intermediate map had 1,439,485
keys.

## Transfer back to the finite square

At width eight take the four disjoint side bands $0\le d<8$ and
$8\le j_{\rm physical}\le n-9$. Trim **six columns at either end**
and further trim to aligned whole periods, losing at most 45 more
columns per end. For a clause whose last candidate lies in this
scan, the target lies within three tangential steps of that candidate;
all possible witnesses lie within a further three. Hence no adjacent
side can interfere. Depth is at most $w+5$ for any witness, inside
the far core boundary for $n\ge2w+6$ if the depth is at least $w$.
These are exactly the only targets required. The reductions merely
compare alternative solutions to this relaxed scan and do not demand
additional clauses outside it. In particular deferral needs **no
extra corner margin**.

It follows that each such band contains at least $42n/46-O(1)$
centers. The fixed core has $4(n-16)^2/46+O(1)$ centers uniformly
over the phase, by counting complete strips of length 46 before the
bounded remainder square. Summing yields
$$
 \frac{4(n-16)^2+4\cdot42n}{46}-O(1)
 =\frac{2n^2+20n}{23}-O(1).
$$
The width-three upper construction in the adjacent note supplies the
matching coefficient. The argument does not constrain an optimum with
a different or multiply phased core.

## Reproduction

Run in this directory with assertions enabled:
```sh
g++ -std=c++17 -Wall -Wextra -O3 deeper.cpp -o deeper
./deeper 7 8 > replay.log
cmp replay.log deeper.log
```
The program has no solver dependencies or externally supplied tables.
The recorded log includes all period passes and peak map cardinalities.

On Linux x86-64, GCC 14.2.0, a second execution produced byte-identical
output (60.913 s wall time, 60.303 s user, 0.591 s system, peak RSS
106,700 KiB). Timings are illustrative, not part of the proof.
The measurement, excluding compilation, used:
```sh
python -I -S -B - <<'PY'
import resource, subprocess, time
t=time.perf_counter()
p=subprocess.run(["./deeper","7","8"],check=True,stdout=subprocess.PIPE)
r=resource.getrusage(resource.RUSAGE_CHILDREN)
print(f"Real {time.perf_counter()-t:.3f} s, user {r.ru_utime:.3f} s, sys {r.ru_stime:.3f} s, max RSS {r.ru_maxrss} KiB")
assert p.stdout == open("deeper.log","rb").read()
print("Replay: identical output")
PY
```

