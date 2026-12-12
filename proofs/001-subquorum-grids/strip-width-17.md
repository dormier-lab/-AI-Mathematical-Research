# Width 17: compact all-length transfer certificate

**Status: AI-REVIEWED, computer-assisted.** The garbage-collection change was independently audited and the source rebuilt and replayed byte-for-byte. No Lean/formal or human verification is claimed.

The [degree-independent representative upper relaxation](https://arxiv.org/html/2609.25128v4#S7), [max-plus induction](strip-widths-12-13.md), and [weighted decision-diagram transfer](strip-widths-14-16.md) reduce the width-17 result to exact checks of the initial readouts and a full-vector translation. The new implementation collects unreachable storage so it can retain the complete frontier function with less memory.

At collection time, copy the current partial-layer root and the most recent $p$ complete-layer roots into a **common** fresh store. A child-before-parent recursive traversal copies normalized tuples with exact additive biases and re-interns them; identifiers may change, but the represented functions do not. Memoization tables from the old store are discarded. The history entries older than these $p$ complete roots are never read again: the collection window and comparison index both move forward. Thus, at the end of layer $n$, the newly computed root and the root from $n-p$ are in the same store. Only equality of root identifiers in one store is meaningful. This was the key independent audit check.

| width | base | period | doubled increment | supported states | doubled terminal value at the endpoints |
| ---: | ---: | ---: | ---: | ---: | ---: |
| 17 | 27 | 3 | 52 | 2,510,544,580 | 468 and 520 |

The complete exact check passes from layer 27 to 30. The readouts match $2F(17,n)$ for every $1\le n\le30$. Since at this starting point $F$ has the required period and increment, the induction gives $\Omega=\psi_{sq}=\beta_2=F$ at width 17 for every positive length.

Reproduce with GCC 14.2.0 on a 64-bit machine:

    g++ -std=c++17 -O3 -march=native -Wall -Wextra -pedantic experiments/001-subquorum-grids/strip-verifier-gc.cpp -o strip-verifier-gc
    ./strip-verifier-gc 17 48

[Source](../../experiments/001-subquorum-grids/strip-verifier-gc.cpp) SHA-256: 0905c9882421bfae257fee54cadb27e6cd26eb00e72e703d8e017ad8b22a282f. [Full stdout](../../experiments/001-subquorum-grids/logs/gc-17.txt) SHA-256: f4f1998983ed842cc8dbea41898ab5b093732ae78603bd87ce104edc64f3ea54. The full conjecture remains open for both dimensions odd and both at least 19.

## Width 18 with the same verifier

The same audited source, used unchanged, passes at width 18 with base 24, period 2 and doubled increment 36. It checks readouts through length 26 and exact translation on functions with 8,849,926,360 reachable frontier states. The independent recompile and replay reproduced [the exact stdout](../../experiments/001-subquorum-grids/logs/gc-18.txt) byte-for-byte, SHA-256 `07e8f94e8104d05acea48d1aa6b0715c499689560e9329087f8cd7289bb4860f`. Run `./strip-verifier-gc 18 48`. This directly verifies the stronger $\Omega$ statement at width 18; the original coloring equality at that width also follows from the even-side proof.
