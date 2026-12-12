# Local replay provenance and recoverable failure record

**Scope: 2026-12-12 UTC, Project 001. Historical local replay provenance.** Some log names below are their original workspace names. For executable replay, pinned inputs and archived filenames use [LOCAL_REPLAY](LOCAL_REPLAY.md) and the [submission package](../README.md).

The first frozen-target checkpoints were *implications*, not closed proofs.
`frozen_of_obligations` used an odd-by-odd component law and an even-side
upper bound; `frozen_of_quota` used only the one-orientation quota. Their
standard axiom profiles did not discharge their hypotheses. A preliminary
39,103,716-byte export concerned `Sahbi.Assembly.all_of_laws`, not the final
theorem. It must not be cited as evidence for the final declaration.

After `Board.quota` arrived, the unconditional theorem
`Sahbi.Assembly.all_grids` compiled and was checked for axioms. The direct
entry `Solution.lean` first compiled at 11:24:57 UTC. An auxiliary inspection
driver initially could not import that local module because its search path
omitted the directory containing `Solution.olean`. The path was corrected;
the auxiliary readback and a now-redundant conditional run were later stopped
to avoid concurrent full-Mathlib reads. Neither was treated as successful
evidence. The proof source and frozen target were unchanged.

For the reproducible source run, the fixed target and 44 helper dependencies
were freshly compiled starting at 11:23:43 UTC; see the successful lines in
`ReplayConditional.log`. That log ends when the obsolete conditional
entry was being compiled. It is not a pass log for that conditional entry.
At 11:25:48 UTC the final run reused only those 45 compiled products and their
cache metadata. Each reused product was checked against its own hash, the
source hash and the recursive dependency keys. All 10 additional helper
modules were compiled from the source-only candidate. A preflight type-check
of the universal internal statement preceded compilation of the exact
frozen-target entry. An independent reproduction should simply start with
an empty build directory; see the local replay instructions.

The final replay used two available CPU cores via process affinity. Lean
compilation used two threads; the bundled NanoDa configuration used four
internal workers as in Lake, with the same two-core process affinity. The
machine did **not** impose the official 5 GiB Docker cgroup memory bound.
Reported Linux child-process maximum resident-set sizes include file-backed
pages. The maximum measured through the final entry's compilation was
5,412,580 KiB (about 5.16 GiB), so there is a genuine resource uncertainty.
Page reclaim under the official limit may affect performance and acceptance.
This measurement establishes neither success nor failure of the official
fork job. No policy files or target definitions were changed to reduce load.

The external theorem audit subsequently raised the running child RSS maximum
to 5,605,200 KiB, and the export raised it to the final observed maximum
of 5,618,952 KiB (approximately 5.36 GiB). The final cached replay segment
ran from 11:25:48 to 11:31:42 UTC (354.35 seconds). This is not a full
from-scratch timing and not the duration of the entire research project.

NanoDa initially printed a diagnostic in the optional strict run:
`Unable to print axioms`. It had type-checked 8,659 declarations without a
type-checking error. At 11:32:12 UTC a third invocation used the identical
export and the identical strict configuration, adding only
`"pp_to_stdout": true`. All three permitted axioms were then listed and
the checker explicitly reported `Checked 8659 declarations with no errors`
(exit 0). See `NanoDaStdout.log`; the original diagnostic remains in
`ReplayFinal.log`. Lean's default kernel, replayed with
`leanchecker --from-export`, also accepted the proof. Neither checker is
an official fork precheck or an independent mathematical interpretation of
the source paper.
