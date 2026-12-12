# Boundary replacement: exact width-one and width-two obstruction

**Status: exact rational certificates, locally checked; independent review pending.** Deeper searches below are numerical screening, not proof.

Let $S=\{0,7,14,21\}$ and write $(d,j)$ for inward and tangential coordinates. Keep the known bulk pattern $ad+bj\bmod46\in S$ at every $d\ge w$; on $0\le d<w$ allow arbitrary additions **and deletions**, with no assumed period. The two orientations are $(a,b)=(1,7),(7,1)$. A phase change merely translates $j$, since $b$ is invertible modulo 46. Opposite sides are covered by central reflection of the phase pattern.

For each of four cases the JSON file provides a nonnegative rational weight on targets, repeated every 46 tangential sites. Every positive-weight target has no witness among the retained bulk centers. Every potential center in the modified layers covers total weight at most one. These assertions are finite because the real offsets are the 12 distance-three offsets and zero, and because weights and the retained lattice are periodic. They are checked by `python -I -S -B verify_dual.py` using exact fractions and no optimization software.

| Layers that may change | Orientation $(1,7)$: surplus per 46 | Orientation $(7,1)$: surplus per 46 |
| --- | ---: | ---: |
| 1 | at least 11 | at least 13 |
| 2 | at least 61/6 | at least 10 |

Here surplus means the number of centers above the $4w$ inherited ones per 46 sites. For example, for width 2 in orientation $(1,7)$, the target weight is $109/6$ per 46, so the surplus is at least $109/6-8=61/6$. In the single-period model this also implies at least 11 extra centers in this orientation by integrality.

**Why it covers nonperiodic replacements.** Sum the weights over any $46k$ consecutive tangential columns. All their weighted targets must be covered by modified-layer centers whose tangential coordinates lie in that interval extended by three at each end. Each such center can pay at most one, even if the replacement has no period. Thus at least $k$ times the certified weight is needed, with at most $6w$ centers in the extension. Dividing by $k$ gives the claimed lower bound, uniformly in the initial column. In finite squares the same count is valid along each side away from the corners, if the construction really agrees with the fixed bulk outside the allowed layers. It does not impose any lower bound of this size on unrestricted optimal dominating sets.

In particular, arbitrarily long or nonperiodic rearrangements confined to the first two layers cannot beat ten extra centers per 46 sites. A successful construction saving on the present bound must go deeper or depart from the prescribed bulk alongside the side in question.

## Deeper screening

`search.py` is a discovery model for replacements of width `w` and tangential period `p` divisible by 46. It tests a budget one below the known ten-per-46 side cost. A solver status of 2 means HiGHS reported infeasible; status 1 means it hit the time limit. There are no independently checked infeasibility proofs for the deeper strips, and timeout is not evidence of infeasibility. No improved witness was found in the records.

Reproduce with Python 3, SciPy 1.17.0, and NumPy 2.3.5:
```sh
OPENBLAS_NUM_THREADS=1 python search.py > p46.jsonl
OPENBLAS_NUM_THREADS=1 python search.py --period 92 --widths 3 4 5 6 8 --seconds 14 > p92.jsonl
OPENBLAS_NUM_THREADS=1 python generate_dual.py > dual.json
python -I -S -B verify_dual.py
```
Only the last command is needed to verify the rational certificates. The observed outputs are saved alongside the sources.
