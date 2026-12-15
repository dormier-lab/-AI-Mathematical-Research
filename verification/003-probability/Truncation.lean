import Compound

namespace CyclicResets
open MeasureTheory ProbabilityTheory

/-- A common cutoff for the normalized survival law and the jump intensity.
The cutoff is inclusive in both omitted tails, including k = 0. -/
theorem ar_truncation {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
    [IsProbabilityMeasure μ] {Z : ℕ → Ω → ℝ} {t : ℝ}
    (hZ : iIndepFun Z μ) (hm : ∀ i, Measurable (Z i))
    (hd : ∀ i, μ.map (Z i) = μ.map (Z 0)) (ht : 0 < t) (ht' : t ≤ 1)
    (h : ∃ n, rawTail μ Z t n < 1) :
    let p := rawTail μ Z t
    let S := ∑' i, p i
    let j := jumpMass μ Z t
    0 < S ∧ Summable p ∧ Summable j ∧
    ∃ B : ℕ, 0 < B ∧ ∃ r : ℝ, 0 ≤ r ∧ r < 1 ∧ ∀ k : ℕ,
      (∀ i : ℕ, p (i + k*B) ≤ r^k * p i) ∧
      (∑' i : ℕ, p (i + k*B) / S) ≤ r^k ∧
      (∑' i : ℕ, j (i + k*B)) ≤ S - (∑ i ∈ Finset.range (k*B), p i) ∧
      S - (∑ i ∈ Finset.range (k*B), p i) ≤ r^k * S := by
  obtain ⟨_, _, hj, _, _, _⟩ := ar_compound_poisson hZ hm hd ht ht' h
  rw [rawTail_eq_persist] at h ⊢
  let p := persist μ Z t
  let S := ∑' i, p i
  have hs : Summable p := ar_tail_summable hZ hm hd ht ht' h
  have hS : 0 < S := (ar_normalized_tail hZ hm hd ht ht' h).1
  obtain ⟨B, hB, r, hr, hr', step⟩ := ar_forcing_bound hZ hm hd ht ht' h
  have le (i : ℕ) : jumpMass μ Z t i ≤ p i := by
    cases i with
    | zero => rw [jumpMass]; exact measureReal_nonneg
    | succ i => exact ar_intensity_le_persist hZ hm hd ht.le ht' i
  refine ⟨hS, hs, hj, B, hB, r, hr, hr', ?_⟩
  intro k
  have iter (m : ℕ) (i : ℕ) : p (i + m*B) ≤ r^m * p i := by
    induction m with
    | zero => simp
    | succ m ih =>
      rw [Nat.succ_mul, show i + (m*B + B) = B + (i + m*B) by omega,
        pow_succ', mul_assoc]
      exact (step _).trans (mul_le_mul_of_nonneg_left ih hr)
  have tail : Summable (fun i => p (i + k*B)) := (summable_nat_add_iff _).mpr hs
  have bound : (∑' i, p (i + k*B)) ≤ r^k * S :=
    hasSum_le (iter k) tail.hasSum (hs.hasSum.mul_left (r^k))
  have sub : S - (∑ i ∈ Finset.range (k*B), p i) = ∑' i, p (i + k*B) :=
    sub_eq_iff_eq_add'.mpr (hs.sum_add_tsum_nat_add _).symm
  refine ⟨iter k, ?_, ?_, ?_⟩
  · rw [tsum_div_const]
    exact (div_le_iff₀ hS).mpr bound
  · rw [sub]
    exact hasSum_le (fun i => le (i + k*B))
      ((summable_nat_add_iff (k*B)).mpr hj).hasSum tail.hasSum
  · rw [sub]
    exact bound

#check CyclicResets.ar_truncation
#print axioms CyclicResets.ar_truncation
end CyclicResets
