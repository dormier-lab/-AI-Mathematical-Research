import Truncation

namespace CyclicResets
open MeasureTheory ProbabilityTheory

/-- Compound Poisson masses on the naturals, with intensity u. -/
noncomputable def cpMass (u : ℕ → ℝ) (n : ℕ) : ℝ :=
  ∑' k : ℕ, Real.exp (-(∑' i, u i)) * (convolutionPower u k n / (k.factorial : ℝ))

theorem cp_distribution (u : ℕ → ℝ) (hu : ∀ i, 0 ≤ u i) (hs : Summable u) :
    (∀ n, 0 ≤ cpMass u n) ∧ HasSum (cpMass u) 1 ∧
    ∀ n, Summable (fun k : ℕ => Real.exp (-(∑' i, u i)) *
      (convolutionPower u k n / (k.factorial : ℝ))) := by
  let L := ∑' i, u i
  let F := fun k n : ℕ => Real.exp (-L) * (convolutionPower u k n / (k.factorial : ℝ))
  have pos (k n : ℕ) : 0 ≤ convolutionPower u k n := by
    induction k generalizing n with
    | zero => rw [convolutionPower]; split <;> simp
    | succ k ih =>
      rw [convolutionPower]
      exact Finset.sum_nonneg fun i _ => mul_nonneg (ih i) (hu _)
  have fpos (k n : ℕ) : 0 ≤ F k n :=
    mul_nonneg (Real.exp_pos _).le (div_nonneg (pos k n) (by positivity))
  have mass (k : ℕ) : HasSum (convolutionPower u k) (L ^ k) := by
    induction k with
    | zero =>
      rw [pow_zero]
      simpa only [convolutionPower] using (hasSum_ite_eq (0 : ℕ) (1 : ℝ))
    | succ k ih =>
      have e := hasSum_sum_range_mul_of_summable_norm ih.summable.norm hs.norm
      rw [ih.tsum_eq, ← pow_succ] at e
      exact e
  have row (k : ℕ) : HasSum (F k) (Real.exp (-L) * (L^k / (k.factorial : ℝ))) :=
    ((mass k).div_const _).mul_left _
  have tot : HasSum (fun k : ℕ => Real.exp (-L) * (L^k / (k.factorial : ℝ))) 1 := by
    have e := (NormedSpace.expSeries_div_hasSum_exp ℝ L).mul_left (Real.exp (-L))
    rw [← Real.exp_eq_exp_ℝ, ← Real.exp_add, neg_add_cancel, Real.exp_zero] at e
    exact e
  have allS : Summable (Function.uncurry F) := by
    apply (summable_prod_of_nonneg (f := Function.uncurry F) (fun x => fpos x.1 x.2)).mpr
    refine ⟨fun k => (row k).summable, ?_⟩
    change Summable (fun k => ∑' n, F k n)
    simp_rw [fun k => (row k).tsum_eq]
    exact tot.summable
  refine ⟨fun n => tsum_nonneg fun k => fpos k n, ?_, allS.prod_symm.prod_factor⟩
  have ss : Summable (cpMass u) := allS.prod_symm.prod
  apply ss.hasSum_iff.mpr
  change (∑' n, ∑' k, F k n) = 1
  rw [allS.tsum_comm]
  exact (tsum_congr fun k => (row k).tsum_eq).trans tot.tsum_eq

#print axioms CyclicResets.cp_distribution

/-- Omitting all jumps of size ≥ N (including N) changes the law in
total variation by at most one minus the no-omitted-jump probability. -/
theorem ar_variation {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
    [IsProbabilityMeasure μ] {Z : ℕ → Ω → ℝ} {t : ℝ}
    (hZ : iIndepFun Z μ) (hm : ∀ i, Measurable (Z i))
    (hd : ∀ i, μ.map (Z i) = μ.map (Z 0)) (ht : 0 < t) (ht' : t ≤ 1)
    (h : ∃ n, rawTail μ Z t n < 1) (N : ℕ) :
    let p := rawTail μ Z t
    let j := jumpMass μ Z t
    let u := fun i => if i < N then j i else 0
    let D := ∑' i, j (i + N)
    let err := fun n => |p n / (∑' i, p i) - cpMass u n|
    (∀ n, 0 ≤ cpMass u n) ∧ HasSum (cpMass u) 1 ∧ Summable err ∧
      (∑' n, err n) / 2 ≤ 1 - Real.exp (-D) ∧ 1 - Real.exp (-D) ≤ D := by
  let p := rawTail μ Z t
  let j := jumpMass μ Z t
  let u := fun i => if i < N then j i else 0
  let D := ∑' i, j (i + N)
  let c := Real.exp (-D)
  let q := fun n => p n / (∑' i, p i)
  obtain ⟨_, hn, hs, _, _, hw⟩ := ar_compound_poisson hZ hm hd ht ht' h
  have hq : HasSum q 1 := by
    unfold q p
    rw [rawTail_eq_persist] at h ⊢
    exact (ar_normalized_tail hZ hm hd ht ht' h).2.2
  have hu (i : ℕ) : 0 ≤ u i := by unfold u; split; exact hn i; exact le_rfl
  have le (i : ℕ) : u i ≤ j i := by unfold u; split; exact le_rfl; exact hn i
  have su : Summable u := Summable.of_nonneg_of_le hu le hs
  obtain ⟨hp, ht₁, hr⟩ := cp_distribution u hu su
  have splitL : (∑' i, u i) + D = ∑' i, j i := by
    have e : (∑' i, u i) = ∑ i ∈ Finset.range N, j i := by
      rw [tsum_eq_sum (s := Finset.range N) (fun i hi => by
        simp only [Finset.mem_range] at hi
        simp [u, hi])]
      exact Finset.sum_congr rfl fun i hi => if_pos (Finset.mem_range.mp hi)
    rw [e]
    exact hs.sum_add_tsum_nat_add N
  have mono (k n : ℕ) :
      0 ≤ convolutionPower u k n ∧ convolutionPower u k n ≤ convolutionPower j k n := by
    induction k generalizing n with
    | zero => simp [convolutionPower]; split <;> simp
    | succ k ih =>
      rw [convolutionPower, convolutionPower]
      exact ⟨Finset.sum_nonneg fun i _ => mul_nonneg (ih i).1 (hu _),
        Finset.sum_le_sum fun i _ => mul_le_mul (ih i).2 (le _) (hu _)
          ((ih i).1.trans (ih i).2)⟩
  have common (n : ℕ) : c * cpMass u n ≤ q n := by
    refine hasSum_le (fun k => ?_) ((hr n).hasSum.mul_left c) (hw n)
    change Real.exp (-D) * (Real.exp (-(∑' i, u i)) *
      (convolutionPower u k n / (k.factorial : ℝ))) ≤ Real.exp (-(∑' i, j i)) *
      (convolutionPower j k n / (k.factorial : ℝ))
    rw [← mul_assoc, ← Real.exp_add, ← splitL, neg_add_rev]
    exact mul_le_mul_of_nonneg_left (div_le_div_of_nonneg_right (mono k n).2
      (by positivity)) (Real.exp_pos _).le
  have hc : c ≤ 1 := Real.exp_le_one_iff.mpr (neg_nonpos.mpr (tsum_nonneg fun i => hn _))
  have major := (hq.sub (ht₁.mul_left c)).add (ht₁.sub (ht₁.mul_left c))
  have bound (n : ℕ) : |q n - cpMass u n| ≤
      (q n - c * cpMass u n) + (cpMass u n - c * cpMass u n) := by
    have e := mul_le_of_le_one_left (hp n) hc
    exact abs_le.mpr ⟨by linarith [common n], by linarith⟩
  have ss : Summable (fun n => |q n - cpMass u n|) := (hq.summable.sub ht₁.summable).abs
  refine ⟨hp, ht₁, ss, ?_, ?_⟩
  · have H := hasSum_le bound ss.hasSum major
    change (∑' n, |q n - cpMass u n|) / 2 ≤ 1 - c
    linarith
  · change 1 - Real.exp (-D) ≤ D
    linarith [Real.add_one_le_exp (-D)]

#check CyclicResets.ar_variation
#print axioms CyclicResets.ar_variation

/-- Exponential accuracy at the block cutoffs, for all k including zero. -/
theorem ar_variation_rate {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
    [IsProbabilityMeasure μ] {Z : ℕ → Ω → ℝ} {t : ℝ}
    (hZ : iIndepFun Z μ) (hm : ∀ i, Measurable (Z i))
    (hd : ∀ i, μ.map (Z i) = μ.map (Z 0)) (ht : 0 < t) (ht' : t ≤ 1)
    (h : ∃ n, rawTail μ Z t n < 1) :
    let p := rawTail μ Z t
    let S := ∑' i, p i
    let j := jumpMass μ Z t
    ∃ B : ℕ, 0 < B ∧ ∃ r : ℝ, 0 ≤ r ∧ r < 1 ∧ ∀ k : ℕ,
      let u := fun i => if i < k*B then j i else 0
      (∑' n, |p n / S - cpMass u n|) / 2 ≤ S - (∑ i ∈ Finset.range (k*B), p i) ∧
        S - (∑ i ∈ Finset.range (k*B), p i) ≤ r^k * S := by
  obtain ⟨_, _, _, B, hB, r, hr, hr', cut⟩ := ar_truncation hZ hm hd ht ht' h
  refine ⟨B, hB, r, hr, hr', fun k => ?_⟩
  obtain ⟨_, _, le, rate⟩ := cut k
  obtain ⟨_, _, _, tv, intensity⟩ := ar_variation hZ hm hd ht ht' h (k*B)
  exact ⟨tv.trans (intensity.trans le), rate⟩

#check CyclicResets.ar_variation_rate
#print axioms CyclicResets.ar_variation_rate
end CyclicResets
