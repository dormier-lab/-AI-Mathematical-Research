# Independent replay: lifted front transfer

**Status: AI-REVIEWED, not formally verified.** I separately compiled the
two exact C++ versions and replayed the true-offset examples; their
outputs match the saved logs byte for byte. The strip-potential worker
used GPT-6.3 Astra (persistent).

The footprint residual is computed only on depths below h, and the
row at depth h contributes only its repeats. Thus its first hit is
not required and not charged. Removing groups anchored beyond h+2
cannot lose a required hit or increase the bill. The exterior and
physical repeated incidences stay separately accounted. Starting at
the last maximal partial sum of the signed periodic increments makes
all nonempty forward prefixes strictly negative if the periodic cost
were too low; the resulting integer room tends to infinity.

The unrolled scan starts without any selected groups but does not
forbid negative anchor columns. A group can be chosen at its first
needed target even if it straddles the cut. For a current target the
span bounds place all relevant hits from \(-9\) through \(+9\)
relative to the scan, and the last-column bill is never behind the
first chosen witness. Bits suffice to update repeat charges because
an additional incidence pays the target weight if and only if a hit
was previously stored. Past prefix constraints may be relaxed without
losing a genuine counterexample. Dominance compares only equal
structural keys and retains the larger room, which can run every
transition of the smaller room. The finite closed maximum cannot
contain a trajectory with unbounded room. No claim is made about
groups that fail to cover the required target rows.

The equality patterns use genuine local footprints, but their next
two missing targets are explicitly detected. They establish sharpness
only for the local front problems. For full, eventually standard
four-bar sides the lower linear bound \(98m/13\) is a corollary,
not the conjectured \(10m\).
