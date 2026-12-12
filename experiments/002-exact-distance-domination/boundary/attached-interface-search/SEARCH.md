# Attached-patch search: joint optimization of both ends

**Status: computational search, not an impossibility proof.**
No feasible improved side was found in the recorded runs. The separate
`PIN.md` gives a rigorous conditional obstruction for one near-witness.

Coordinates are depth $x\ge0$ and tangent $y$. The bulk has
$ax+(8-a)y\bmod46\in\{0,7,14,21\}$, with $a=1$ or $7$. This is
the pattern of [Das, Das and Sadhukhan, §4](https://arxiv.org/html/2607.29648v2#S4).
For each run the budget is one below the known $(4w+10)p/46$
centers in the first $w$ layers. We use both the additive side tables
of the project's finite-square construction (style 0) and its
width-three replacement (style 1).

### Inputs and scope

The first six input fields are `a w length loop offset style`.
For `loop=1`, the whole tangential period $p=\text{length}$ is free.
For `loop=0`, take $p=138$; freeze the chosen standard outside the
single consecutive segment starting at `offset` and of size `length`.
All depths from 0 to $w-1$ on this segment are free simultaneously:
both ends, the region between them, the physical boundary and
the interface to the unchanged bulk are jointly reoptimized.
A perturbation may include new centers, deletions, or a different
orientation. The untouched portion is longer than six columns, so
repeating this localized edit causes no accidental contact.

The constrained files add two signed site fields. A nonzero field of
magnitude $z+1$ requires (positive) or forbids (negative) site
$z=x\cdot\text{length}+j$, where $j$ is the local tangential index.
One edit at depth 10 or 11 is forced. The second field in `hook.in`
also prescribes a witness for an observed boundary bottleneck.
A `blocked` row means that even selecting all allowed sites leaves
a target uncovered. The independent replay checks this literally.

### Method and evidence

A weighted tabu search starts either from the tight standard or
from a patch altered by a phase shift, reflection, or transposition,
with a flat or sloping interface reaching the edge. For each
uncovered target a move tries to cover it and, when needed, drops
another center to keep the budget. Repeatedly missed targets gain
weight. The saved row minimizes the observed number of holes; ties
prefer deeper deletions and then more substitutions. The method is
not exhaustive.

The 92 variable segments have widths 11 through 18. The 60 whole
loops have widths 11 through 28 and periods 46, 92 or 138. All
60 saved loops miss exactly one target. For $a=7$ the 30 loops
and 15 one-hole segments all miss $(0,35\bmod46)$; this concentration
is empirical. The 126 mandatory-deep-edit trials and the 126 coupled
trials each had nine blocked inputs. Of the 117 unblocked coupled
trials none reached fewer than two holes. These misses do not
establish a lower bound over all solutions.

Each output row contains the first six input fields, the budget
inside the editable region, hole count, deepest deleted depth, number
of deletions, one missing target's depth and local tangential index,
then the selected local site indices. The checker reconstructs the
standard outside the editable region and directly tests every
target of depths $0,\ldots,w+2$ throughout the period, plus the 46
bulk residues for deeper targets. See `search.log` for aggregate
results.

### Verification (Python standard library only)

```sh
python -I -S -B replay.py patch.log loop.log deep.log hook.log > replay-search.log
cmp replay-search.log search.log
```

### Optional discovery rerun

Use GCC 14.2.0, C++17, with assertions enabled. Keep the saved
logs when rerunning; the following commands write different files.

```sh
g++ -std=c++17 -O3 -Wall -Wextra attached.cpp -o attached
g++ -std=c++17 -O3 -Wall -Wextra required.cpp -o required
./attached 92841 9 55000 < patch.in > rerun-patch.log
./attached 550809 9 45000 < loop.in > rerun-loop.log
./required 863 8 42000 < deep.in > rerun-deep.log
./required 75093 9 52000 < hook.in > rerun-hook.log
```

The three arguments are the RNG seed, number of restarts and
iterations per restart. The two programs are for discovery only.

