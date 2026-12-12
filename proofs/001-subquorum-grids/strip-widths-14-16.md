# Widths 14–16: normalized decision-diagram certificates

**Status: AI-REVIEWED, computer-assisted.** The compressed evaluator was independently audited and all five runs for widths 12–16 were rebuilt and replayed byte-for-byte. This extends the exact range through width 16 for every length; it is not Lean formalization or an arbitrary-width proof.

The [width-12/13 proof](strip-widths-12-13.md) states the relaxation, frontier semantics, exact layer-to-layer induction, and periodicity formula used here. The full-array verifier also checked width 14 at base 26, period 2, doubled gain 28 and 402,653,184 indexed coordinates. Widths 15 and 16 use a second C++ implementation that does not allocate the full vector.

## Exact compression

The vector for a layer, or for a cell partway through its layer, is a function on all words in a fixed ordered frontier alphabet. Regard it as a decision tree, branching four ways except at the last symbol, which can branch six ways. A reference is a normalized node identifier and an additive integer bias. The absent identifier represents the everywhere-unreachable function; it is unchanged by a shift. A leaf denotes the scalar zero, plus its bias.

At an internal node the maximum finite bias of its children is pulled out to the parent, so every stored nonempty node has maximum value zero. Equal **entire ordered tuples** of child references are interned together. The hash table only finds candidates; key equality compares every child identifier and bias. By induction on depth this operation preserves the function on every word, including its unreachable set. Any nonempty node ID also determines its depth, since a present child has its exact ID and the tree performs no level skipping. This justifies memoizing the nonempty four-root transfer tuples without separately keying by depth. The cell position type (first, interior or last) is part of the memoization choice.

The forward transition fixes the old upper symbol and branches through the unchanged middle symbols. At the final symbol it enumerates the feasible local actions, retains the maximum for each output pair, and reconstructs the new tree. Matching promises, singleton allowances and boundary rules are as in the dense verifier. Taking pointwise maxima and adding fixed weights commute with common shifts, so normalizing the input tuple is exact. Terminal readout excludes words with any pending match, and the final-in-layer transition leaves no fresh singleton or right promise. Therefore a repeated normalized root with bias increased by the doubled gain is a check of the full-vector translation, not a check of only a digest or optimum. The max-plus induction applies exactly as in the dense proof.

## Reproduced certificates

| width | base | period | doubled gain | reachable terminal-layer coordinates at both checkpoints | log |
| ---: | ---: | ---: | ---: | ---: | --- |
| 12 | 15 | 2 | 24 | 4,612,213 | [12](../../experiments/001-subquorum-grids/logs/dag-12.txt) |
| 13 | 21 | 3 | 40 | 16,258,522 | [13](../../experiments/001-subquorum-grids/logs/dag-13.txt) |
| 14 | 18 | 2 | 28 | 57,312,952 | [14](../../experiments/001-subquorum-grids/logs/dag-14.txt) |
| 15 | 22 | 3 | 46 | 202,034,017 | [15](../../experiments/001-subquorum-grids/logs/dag-15.txt) |
| 16 | 21 | 2 | 32 | 712,190,569 | [16](../../experiments/001-subquorum-grids/logs/dag-16.txt) |

The reachable count includes states with outstanding below promises, which are excluded from the separate terminal optimum. Each run compares all initial readouts through the final checkpoint with the formula. For even widths the formula has period two with doubled gain $2w$. For odd widths the formula grows by $3w+1$ every three layers once $n\ge w+4$; the observed bases for 13 and 15 exceed this threshold.

Run from the root using a 64-bit C++ environment; GCC 14.2.0 was used for our replays:

    g++ -std=c++17 -O3 -march=native -Wall -Wextra -pedantic experiments/001-subquorum-grids/strip-verifier-dag.cpp -o strip-verifier-dag
    for w in 12 13 14 15 16; do ./strip-verifier-dag "$w" 40; done

Source SHA-256: c8a08686332446aa47c60b7494145a36daf3493f9b14254140385cd840410c64. The CLI's larger experimental width ceiling is not a certified or recommended resource envelope; the archive claims only the widths listed above. Two implementations' state counts and terminal readouts agree for all overlapping printed layers at widths 2–14, but their internal coordinate representations are different.
