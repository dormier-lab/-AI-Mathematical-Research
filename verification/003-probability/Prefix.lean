import Variation

namespace CyclicResets
open MeasureTheory ProbabilityTheory PowerSeries

/-- Finite recurrence for the unnormalized prefix with ties counted as survival. -/
theorem ar_prefix_recursion {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
    [IsProbabilityMeasure μ] {Z : ℕ → Ω → ℝ} {t : ℝ}
    (hZ : iIndepFun Z μ) (hm : ∀ i, Measurable (Z i))
    (hd : ∀ i, μ.map (Z i) = μ.map (Z 0)) (ht : 0 < t) (ht' : t ≤ 1)
    (n : ℕ) :
    let p := rawTail μ Z t
    let j := jumpMass μ Z t
    p (n+1) * ((n : ℝ)+1) =
      ∑ i ∈ Finset.range (n+1), (j (i+1) * ((i : ℝ)+1)) * p (n-i) := by
  rw [rawTail_eq_persist]
  let P := PowerSeries.mk (persist μ Z t)
  let J := PowerSeries.mk (jumpMass μ Z t)
  have hc : constantCoeff P ≠ 0 := by
    unfold P
    rw [constantCoeff_mk, persist_zero]
    exact one_ne_zero
  have hD : derivative ℝ J = derivative ℝ P * P⁻¹ := by
    apply PowerSeries.ext
    intro i
    unfold J
    rw [coeff_derivative, coeff_mk, jumpMass, div_mul_cancel₀ _ (by positivity)]
    exact (ar_periodic_coefficient hZ hm hd ht.le ht' i).symm
  have he : derivative ℝ P = derivative ℝ J * P := by
    rw [hD, mul_assoc, PowerSeries.inv_mul_cancel P hc, mul_one]
  have e := congrArg (coeff n) he
  rw [coeff_derivative, coeff_mul, Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk] at e
  simpa only [P, J, coeff_mk, coeff_derivative] using e

#check CyclicResets.ar_prefix_recursion
#print axioms CyclicResets.ar_prefix_recursion

/-- Retaining jumps below N rescales all masses strictly below N by the
same factor. The omitted-jump probability is at most the normalized tail. -/
theorem ar_prefix_certificate {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
    [IsProbabilityMeasure μ] {Z : ℕ → Ω → ℝ} {t : ℝ}
    (hZ : iIndepFun Z μ) (hm : ∀ i, Measurable (Z i))
    (hd : ∀ i, μ.map (Z i) = μ.map (Z 0)) (ht : 0 < t) (ht' : t ≤ 1)
    (h : ∃ n, rawTail μ Z t n < 1) (N : ℕ) :
    let p := rawTail μ Z t
    let S := ∑' i, p i
    let j := jumpMass μ Z t
    let u := fun i => if i < N then j i else 0
    let D := ∑' i, j (i + N)
    (∀ n < N, cpMass u n = p n / Real.exp (∑ i ∈ Finset.range N, j i)) ∧
      (∑' n, |p n / S - cpMass u n|) / 2 ≤ 1 - Real.exp (-D) ∧
      1 - Real.exp (-D) ≤ ∑' i, p (i + N) / S := by
  let p := rawTail μ Z t
  let j := jumpMass μ Z t
  let u := fun i => if i < N then j i else 0
  let D := ∑' i, j (i + N)
  let c := Real.exp (-D)
  let q := fun n => p n / (∑' i, p i)
  obtain ⟨_, hn, hs, _, hS, hw⟩ := ar_compound_poisson hZ hm hd ht ht' h
  have hq : HasSum q 1 := by
    unfold q p
    rw [rawTail_eq_persist] at h ⊢
    exact (ar_normalized_tail hZ hm hd ht ht' h).2.2
  have hu (i : ℕ) : 0 ≤ u i := by unfold u; split; exact hn i; exact le_rfl
  have le (i : ℕ) : u i ≤ j i := by unfold u; split; exact le_rfl; exact hn i
  have su : Summable u := Summable.of_nonneg_of_le hu le hs
  obtain ⟨hp, ht₁, hr⟩ := cp_distribution u hu su
  have e : (∑' i, u i) = ∑ i ∈ Finset.range N, j i := by
    rw [tsum_eq_sum (s := Finset.range N) (fun i hi => by
      simp only [Finset.mem_range] at hi
      simp [u, hi])]
    exact Finset.sum_congr rfl fun i hi => if_pos (Finset.mem_range.mp hi)
  have splitL : (∑' i, u i) + D = ∑' i, j i := by
    rw [e]
    exact hs.sum_add_tsum_nat_add N

  have same (k n : ℕ) (hN : n < N) : convolutionPower u k n = convolutionPower j k n := by
    induction k generalizing n with
    | zero => rfl
    | succ k ih =>
      rw [convolutionPower, convolutionPower]
      apply Finset.sum_congr rfl
      intro i hi
      have hi' := Finset.mem_range.mp hi
      rw [ih i (by omega), show u (n-i) = j (n-i) from if_pos (by omega)]
  have hpre (n : ℕ) (hN : n < N) : c * cpMass u n = q n := by
    refine HasSum.unique ((hr n).hasSum.mul_left c) ?_
    apply (hw n).congr_fun
    intro k
    symm
    change Real.exp (-(∑' i, j i)) * (convolutionPower j k n / (k.factorial : ℝ)) =
      Real.exp (-D) * (Real.exp (-(∑' i, u i)) *
        (convolutionPower u k n / (k.factorial : ℝ)))
    rw [same k n hN, ← mul_assoc, ← Real.exp_add, ← splitL, neg_add_rev]
  refine ⟨?_, (ar_variation hZ hm hd ht ht' h N).2.2.2.1, ?_⟩
  · intro n hN
    have hc : 0 < c := Real.exp_pos _
    apply mul_left_cancel₀ hc.ne'
    rw [hpre n hN]
    unfold q
    have hs' : (∑' i, p i) = Real.exp (∑' i, j i) := hS
    unfold c
    rw [hs', ← splitL, Real.exp_add, Real.exp_neg, e]
    field_simp
    exact mul_comm _ _
  · have lower : (∑ n ∈ Finset.range N, q n) ≤ c := by
      calc
        _ = ∑ n ∈ Finset.range N, c * cpMass u n :=
          Finset.sum_congr rfl fun n hn => (hpre n (Finset.mem_range.mp hn)).symm
        _ ≤ c := by
          rw [← Finset.mul_sum]
          exact mul_le_of_le_one_right (Real.exp_pos _).le
            ((ht₁.summable.sum_le_tsum (Finset.range N) fun i _ => hp i).trans_eq ht₁.tsum_eq)
    have decomp := hq.summable.sum_add_tsum_nat_add N
    rw [hq.tsum_eq] at decomp
    change 1 - c ≤ ∑' i, q (i + N)
    linarith

#check CyclicResets.ar_prefix_certificate
#print axioms CyclicResets.ar_prefix_certificate

theorem ar_normalized_rate {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
    [IsProbabilityMeasure μ] {Z : ℕ → Ω → ℝ} {t : ℝ}
    (hZ : iIndepFun Z μ) (hm : ∀ i, Measurable (Z i))
    (hd : ∀ i, μ.map (Z i) = μ.map (Z 0)) (ht : 0 < t) (ht' : t ≤ 1)
    (h : ∃ n, rawTail μ Z t n < 1) :
    let p := rawTail μ Z t
    let S := ∑' i, p i
    let j := jumpMass μ Z t
    ∃ B : ℕ, 0 < B ∧ ∃ r : ℝ, 0 ≤ r ∧ r < 1 ∧ ∀ k : ℕ,
      let u := fun i => if i < k*B then j i else 0
      (∑' n, |p n / S - cpMass u n|) / 2 ≤ r^k := by
  obtain ⟨_, _, _, B, hB, r, hr, hr', cut⟩ := ar_truncation hZ hm hd ht ht' h
  refine ⟨B, hB, r, hr, hr', fun k => ?_⟩
  obtain ⟨_, tv, tail⟩ := ar_prefix_certificate hZ hm hd ht ht' h (k*B)
  exact tv.trans (tail.trans (cut k).2.1)

#check CyclicResets.ar_normalized_rate
#print axioms CyclicResets.ar_normalized_rate
end CyclicResets
