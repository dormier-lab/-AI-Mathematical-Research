# Local Lean checkpoint

**FORMALIZED (auxiliary walk-crossing lemma only).** The frozen Lean4Human target is not yet locally built or officially verified. No submission has been made.

The half-open-strip and closed-strip results are `Sahbi.Crossing.meet` and `Sahbi.Crossing.meet_closed`. Two unit lattice walks joining opposite sides of the respective strips must meet; simplicity and monotonicity are not assumed. The proof uses a signed crossing count that is constant on a disjoint transverse walk. This removes the need to import a Jordan curve theorem or make a prior cycle reduction.

Replay from this directory with Lean 4.35.0:
```sh
export LEAN_PATH="$PWD/Modules${LEAN_PATH:+:$LEAN_PATH}"
lean -o Modules/Sahbi/Crossing.olean Modules/Sahbi/Crossing.lean
lean CheckCrossing.lean
```

Both were replayed independently with success. The only dependencies reported by the separate check driver are `propext`, `Classical.choice` and `Quot.sound`. The output is preserved in `CheckCrossing.log`. The driver and log are not proposed submission files.

The construction of crossing walks from ports, exclusion of the two kinds of meeting, and connections to the frozen target remain separate obligations.
