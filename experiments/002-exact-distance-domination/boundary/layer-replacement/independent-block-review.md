# Independent review and aligned-block refinements

**Status: AI-REVIEWED** for the original period-46 add-only and rational two-layer certificates. A GPT-6.3 Astra (persistent) worker independently read the sources at `eed788c9df322b4082abc538c33d4be4911768db`. Using Node 24.24.0 and CPython 3.12.16 it replayed `node period46.js` and `python -I -S -B verify_dual.py`; both outputs matched the archives byte for byte. It checked the meaning of the offsets, effect of phase shifts, and nonperiodic window argument. This is not human or Lean verification.

## From period 46 to arbitrary add-only repairs

For the unshifted bulk seed, the missing sites in the half-plane all have tangential residues in [7,38] for inward/tangent coefficients (1,7), or [6,42] for (7,1). The attached script checks their actual residues. Consequently every possible repairing witness lies inside the same aligned 46-column block as the missing site: an allowed offset moves at most three columns. Thus each block on an arbitrary (possibly nonperiodic) add-only repair has at least ten added sites, by the already verified one-block set-cover optimum. To see the lower-bound direction directly, repeating that block's added sites gives a valid period-46 repair. The optimizer's period-46 witness attains the bound. Phase shifts translate the aligned blocks.

## Integer strengthening of the (1,7) two-layer bound

Use the verified weights for width 2 and coefficients (1,7), and align the 46-column blocks to start at residue 28. The positively weighted targets have relative tangential residues in [3,42]. Thus all witness centers lie in the same block as those targets. The total required weight in each block is 109/6 and each center can cover at most 1; therefore the block contains at least 19 centers in the two allowed layers. It originally contained 8 such centers, giving a surplus of **at least 11** per aligned block, even for an arbitrary nonperiodic replacement. The other orientation retains the existing lower bound of 10. Verification of the support ranges does not make any claim about deeper replacements, changed bulk, or the unrestricted finite-square optimum.
