import Mathlib

/-!
Formal power series part of the proof. In a cycle containing a strict
reset, consider the unique inter-reset block containing the edge labelled 0.
For a block of length k+1 there are k+1 positions for this edge. The other
blocks form a linear renewal sequence U. The coefficient below is the weight
of all such marked decompositions. The probabilistic interpretation and the
bijection of decompositions with resetting trajectories are separate obligations.
-/

namespace CyclicResets
open PowerSeries

private lemma all_one {G : PowerSeries ℝ} (h : (1 - X) * G = 1) (n : ℕ) :
    coeff n G = 1 := by
  rw [sub_mul, one_mul] at h
  induction n with
  | zero =>
    have e := congrArg (coeff (R := ℝ) 0) h
    simpa only [map_sub, coeff_zero_X_mul, sub_zero, coeff_one, if_pos rfl] using e
  | succ k ih =>
    have e := congrArg (coeff (R := ℝ) (k+1)) h
    rw [map_sub, coeff_succ_X_mul, coeff_one, if_neg (Nat.succ_ne_zero k), ih] at e
    exact sub_eq_zero.mp e

private lemma gap_weight (P : PowerSeries ℝ) (k : ℕ) :
    coeff k (P - (1-X) * derivative ℝ P) =
    (coeff k P - coeff (k+1) P) * ((k : ℝ) + 1) := by
  rw [sub_mul, one_mul, map_sub, map_sub]
  cases k with
  | zero =>
    rw [coeff_zero_X_mul, coeff_derivative]
    try push_cast
    ring
  | succ i =>
    rw [coeff_succ_X_mul, coeff_derivative, coeff_derivative]
    try push_cast
    ring

/-- U is the renewal series, so P*((1-X)*U)=1. Consequently the first
summand below is [X^n](P'/P), or (n+1)[X^(n+1)] log P when P(0)=1. -/
theorem renewal_coefficient (P U : PowerSeries ℝ)
    (renew : ((1-X)*P)*U = 1) (n : ℕ) :
    coeff n (derivative ℝ P * ((1-X)*U)) +
      (∑ ij ∈ Finset.antidiagonal n,
        (coeff ij.1 P - coeff (ij.1+1) P) * ((ij.1 : ℝ)+1) * coeff ij.2 U) = 1 := by
  have e : (1-X) * (derivative ℝ P * ((1-X)*U) +
      (P - (1-X)*derivative ℝ P)*U) = 1 := by
    calc
      _ = ((1-X)*P)*U := by ring
      _ = 1 := renew
  have c := all_one e n
  rw [map_add, coeff_mul n (P - (1-X)*derivative ℝ P) U] at c
  simpa only [gap_weight] using c

#print axioms CyclicResets.renewal_coefficient
end CyclicResets
