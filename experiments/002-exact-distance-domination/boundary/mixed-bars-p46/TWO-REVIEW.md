# Independent replay: period 46 and two exceptional centers

**Status: AI-REVIEWED, not formally verified.** I audited the transfer,
deepest-missing-anchor argument and terminal dual separately from the
strip-potential worker (GPT-6.3 Astra, persistent), and replayed the C++
and Python checkers. This covers partitions into four-bars and exactly
two other centers per tangential period 46.

The marked singleton is removed from the ordinary actions, with its
actual bill paid separately. Every other singleton still appears as
one ordinary action, including at the same tangent coordinate or
a periodic seam. At block entry all earlier actions end no farther
right than \(-4\), before the released marks; at exit the earliest
unfilled position is at least 4, past the last mark. The marked
release map is nondecreasing. To see that an earlier ignored
ordinary interval is harmless even with marks, take the first later
ordinary interval whose contiguous extension (possibly followed by
marks) reaches its left endpoint. The later interval starts no
farther right and has no smaller a midpoint, so its right endpoint
already reaches at least as far as the ignored interval. Prepaid
marks alone cannot bridge an old gap after they have all been
exposed from the start. This is the prefix property needed for a
composable block transfer. The verified potential error minus the
real bill is at most 46 scaled units, that is, one waste unit.

With two exceptions the true waste identity is \(2W=23s+6\).
The congruences give the only improving candidates \(s=6\) for V
and \(s=8\) for H; all smaller congruent values fail even the relaxed
front bound. For V both singletons must occur in the front; for H
the deeper-repeat budgets for respectively two, one or zero front
singletons are 36, 13 and 12. The deep-search normal cuts are
outside the charged front. Shallow singleton footprints end at
depth 14 and therefore cannot be witnesses in the branches that
test at depth at least 15 without any singleton. In the other H
branch allowing both singletons is safe. Its two forbidden
bar/singleton pairs would repartition the same centers into the
missing standard bar without touching anything deeper. The
canonical minimum is taken before classifying the positions of
the two exceptions.

The terminal checker charges only the finite array of nonnegative
target weights, makes every forced standard bar cost zero and
exhausts all positions that could meet the weight. The retained
bar count leaves at most \(37+1\) nonstandard bars for V and
\(41+3\) for H. With two singleton caps the strict integer dual
margins are 694,489 and 178,186. The resulting lower bounds are
10 and 12; attainment is not claimed.
