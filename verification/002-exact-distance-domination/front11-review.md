# Independent replay: the period-11 outer-subcover obstruction

**Status: AI-REVIEWED, not formally verified.** I independently replayed
the complete integer checker and matched the saved output and assignment
digest. I also checked the covering constraint, minimal-profile search,
phase normalization, and extraction of the finite-width bound. The
calculation was developed by the unconditional lower-bound worker
(GPT-6.3 Astra, persistent).

* Disabling a charged target cannot make a center's nonnegative weight
  exceed its cap. Thus one may reuse a valid dual generated with a
  different seed, provided every actual known hit is deleted before
  adding the cost of the known subcover. The charge is removed per target,
  not per incident center. The integer checker measures the load of
  every possible free center using the zero and all twelve true offsets.
* All 11-periodic subcovers have an inclusion-minimal subcover. Large
  ones already pay on the initial rows and cannot see any target
  at depth eight or deeper. Small ones are exhausted by branching on
  a still-uncovered top target; inclusion-minimality precludes any
  appended redundant center. The 22-bit masks and the separate deeper
  hit masks suffer no collision, as the footprint's diameter is six.
* The tangent translation fixing the tail phase has a prescribed
  residue modulo 46, while any desired phase of the first five rows
  has a prescribed residue modulo 11. These are compatible by the
  Chinese remainder theorem. Reflected fronts remain in the full
  stock. Summing a repeated weighted constraint over the actual
  period does not force the transition centers to be periodic on
  the smaller certificate period.
* In the arc form every target is at least three columns from the
  original interval endpoints, so all of its witnesses are inside
  the interval; deleting even a known hit from an abstract lifted
  profile is harmless for this one-sided lower bound. All full
  506-column target blocks have the same periodically repeated
  price. No assertion is made for short arcs or widths greater
  than 17.

I verified that the deployed compressed data file has the same Git
blob hash as the replayed data, and that the code hash is not a
substitute for the complete integer replay. At period 506 the
scaled minima are 8586286 and 8596286 for the two orientations,
versus 8580000 at the benchmark; coefficient 20 is not decided.
