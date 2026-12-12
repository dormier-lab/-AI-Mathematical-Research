# Width 19: packed integer transfer run

**Status: UNVERIFIED as an additional result for the unrestricted representative relaxation.** A complete packed run reported success; no independent exhaustive replay or audit of the packed implementation has been completed. An alternate garbage-collected run only reached length 23 and was then stopped. Neither run is a dependency of the analytic coloring proof.

The normalized decision-diagram method from the [width-14–16 proof](../../proofs/001-subquorum-grids/strip-widths-14-16.md) was reimplemented with packed keys and exact full-key comparisons. Running the following with GCC 14.2.0 returned identical complete root shape at layers 28 and 31 with additive biases 547 and 605:

    g++ -std=c++17 -O3 -march=native -Wall -Wextra -pedantic experiments/001-subquorum-grids/strip-verifier-flat.cpp -o strip-verifier-flat
    ./strip-verifier-flat 19 42 27 24

The doubled gain is 58, with 31,196,895,367 supported coordinates. All terminal readouts from 1 through 31 agree with $2F(19,n)$. The audit still needs to check full-key equality under collisions, numeric packing guards, and the normalized root comparison at this resource setting, then independently rerun the comparison. The command can be memory-intensive.

- [Packed source](strip-verifier-flat.cpp): SHA-256 `237278f1de0aa6486a48cd95c8aa67d683bd75d0bfbbc7fef4dfc274a965e315`.
- [Complete packed run output](logs/flat-19.txt): SHA-256 `06ae5ae647a21866cfd40f41c8ccb2265e3b9edc9c13897a1bc9ac0c3e8ea9b5`.
- [Alternate source](strip-verifier-gc19.cpp) and [partial run](logs/gc19-partial.txt): overlapping readouts agreed through length 23; this is not a second certificate.
