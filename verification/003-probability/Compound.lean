import Divisibility

namespace CyclicResets
open PowerSeries MeasureTheory ProbabilityTheory

/-- Solve P' = J' P coefficientwise by the exponential series.
The proof uses only a finite sum at each induction step. -/
theorem exponential_coeff (P J : PowerSeries ℝ) (hp : constantCoeff P = 1)
    (hj : constantCoeff J = 0) (he : derivative ℝ P = derivative ℝ J * P) (n : ℕ) :
    HasSum (fun k : ℕ => coeff n (J ^ k) / (k.factorial : ℝ)) (coeff n P) := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    cases n with
    | zero =>
      rw [coeff_zero_eq_constantCoeff_apply P, hp]
      convert (hasSum_ite_eq (0 : ℕ) (1 : ℝ)) using 1
      funext k
      cases k <;> simp [coeff_zero_eq_constantCoeff_apply, hj]
    | succ n =>
      rw [← hasSum_nat_add_iff' 1]
      simp only [Finset.sum_range_one, pow_zero, coeff_one, Nat.succ_ne_zero, if_false,
        zero_div, sub_zero]
      have h := hasSum_sum (s := Finset.antidiagonal n)
        (f := fun ij : ℕ × ℕ => fun k : ℕ =>
          coeff ij.1 (derivative ℝ J) * (coeff ij.2 (J ^ k) / (k.factorial : ℝ)))
        (a := fun ij => coeff ij.1 (derivative ℝ J) * coeff ij.2 P)
        (fun ij hij => (ih ij.2 (by have e := Finset.mem_antidiagonal.mp hij; omega)).mul_left _)
      rw [← coeff_mul, ← he, coeff_derivative] at h
      have hh := h.div_const ((n : ℝ)+1)
      rw [mul_div_cancel_right₀ _ (by positivity)] at hh
      convert hh using 1
      funext k
      simp_rw [← mul_div_assoc, ← Finset.sum_div, ← coeff_mul]
      have e := congrArg (coeff n) ((derivative ℝ).leibniz_pow J (k+1))
      rw [coeff_derivative, Nat.add_sub_cancel, smul_eq_mul, mul_comm (J ^ k),
        map_nsmul, nsmul_eq_mul, Nat.cast_succ] at e
      rw [Nat.factorial_succ, Nat.cast_mul, Nat.cast_succ]
      field_simp
      nlinarith [e]

#print axioms CyclicResets.exponential_coeff

/-- For nonnegative summable coefficients, summing the exponential
series in either order gives the scalar exponential of the jump mass. -/
theorem exponential_mass (P J : PowerSeries ℝ) (hp : constantCoeff P = 1)
    (hj : constantCoeff J = 0) (he : derivative ℝ P = derivative ℝ J * P)
    (hn : ∀ n : ℕ, 0 ≤ coeff n J) (hs : Summable (fun n => coeff n J))
    (hP : Summable (fun n => coeff n P)) :
    (∑' n, coeff n P) = Real.exp (∑' n, coeff n J) := by
  have pos : ∀ k n : ℕ, 0 ≤ coeff n (J ^ k) := by
    intro k
    induction k with
    | zero =>
      intro n
      rw [pow_zero, coeff_one]
      split <;> simp
    | succ k ih =>
      intro n
      rw [pow_succ, coeff_mul]
      exact Finset.sum_nonneg fun p _ => mul_nonneg (ih p.1) (hn p.2)
  let L := ∑' n, coeff n J
  have mass (k : ℕ) : HasSum (fun n => coeff n (J ^ k)) (L ^ k) := by
    induction k with
    | zero =>
      simp only [pow_zero, coeff_one]
      exact hasSum_ite_eq (0 : ℕ) (1 : ℝ)
    | succ k ih =>
      have hm := ih.summable.mul_of_nonneg hs (pos k) hn
      rw [pow_succ, pow_succ, ← ih.tsum_eq]
      simp_rw [coeff_mul]
      exact (ih.summable.tsum_mul_tsum_eq_tsum_sum_antidiagonal hs hm).symm ▸
        (summable_sum_mul_antidiagonal_of_summable_mul
          (f := fun n => coeff n (J ^ k)) (g := fun n => coeff n J) hm).hasSum
  let F := fun n k : ℕ => coeff n (J ^ k) / (k.factorial : ℝ)
  have ex (n : ℕ) : HasSum (F n) (coeff n P) := exponential_coeff P J hp hj he n
  have hd : Summable (Function.uncurry F) := by
    apply (summable_prod_of_nonneg (f := Function.uncurry F)
      (fun p => div_nonneg (pos p.2 p.1) (by positivity))).mpr
    refine ⟨fun n => (ex n).summable, ?_⟩
    change Summable (fun n => ∑' k, F n k)
    simpa only [fun n => (ex n).tsum_eq] using hP
  calc
    _ = ∑' n, ∑' k, F n k := tsum_congr fun n => (ex n).tsum_eq.symm
    _ = ∑' k, ∑' n, F n k := hd.tsum_comm.symm
    _ = ∑' k : ℕ, L ^ k / (k.factorial : ℝ) :=
      tsum_congr fun k => ((mass k).div_const _).tsum_eq
    _ = Real.exp L := by
      rw [Real.exp_eq_exp_ℝ]
      exact (NormedSpace.expSeries_div_hasSum_exp ℝ L).tsum_eq

#print axioms CyclicResets.exponential_mass

/-- Finite intensity weights on positive integers. -/
noncomputable def jumpMass {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω)
    (Z : ℕ → Ω → ℝ) (t : ℝ) : ℕ → ℝ
  | 0 => 0
  | n+1 => μ.real {ω | Safe (ar (fun i => Z i ω) t) (n+1)} / ((n : ℝ)+1)

/-- Compound Poisson in mass form. We convolve the intensity itself,
so the statement includes intensity zero without dividing by it. -/
theorem ar_compound_poisson {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
    [IsProbabilityMeasure μ] {Z : ℕ → Ω → ℝ} {t : ℝ}
    (hZ : iIndepFun Z μ) (hm : ∀ i, Measurable (Z i))
    (hd : ∀ i, μ.map (Z i) = μ.map (Z 0)) (ht : 0 < t) (ht' : t ≤ 1)
    (h : ∃ n, rawTail μ Z t n < 1) :
    let p := rawTail μ Z t
    let j := jumpMass μ Z t
    let L := ∑' i, j i
    j 0 = 0 ∧ (∀ n, 0 ≤ j n) ∧ Summable j ∧ Summable p ∧
      (∑' i, p i) = Real.exp L ∧ ∀ n,
        HasSum (fun k : ℕ => Real.exp (-L) * (convolutionPower j k n / (k.factorial : ℝ)))
          (p n / ∑' i, p i) := by
  rw [rawTail_eq_persist] at h ⊢
  let p := persist μ Z t
  let j := jumpMass μ Z t
  let P := PowerSeries.mk p
  let J := PowerSeries.mk j
  have hp : constantCoeff P = 1 := by unfold P; rw [constantCoeff_mk]; exact persist_zero μ Z t
  have hj : constantCoeff J = 0 := by unfold J; rw [constantCoeff_mk]; rfl
  have hn : ∀ n, 0 ≤ j n := by
    intro n
    cases n with
    | zero => exact le_rfl
    | succ n => exact div_nonneg measureReal_nonneg (by positivity)
  have hs : Summable p := ar_tail_summable hZ hm hd ht ht' h
  have hjS : Summable j := (summable_nat_add_iff 1).mp (ar_intensity_summable hZ hm hd ht.le ht' hs)
  have hD : derivative ℝ J = derivative ℝ P * P⁻¹ := by
    apply PowerSeries.ext
    intro n
    unfold J j
    rw [coeff_derivative, coeff_mk, jumpMass, div_mul_cancel₀ _ (by positivity)]
    exact (ar_periodic_coefficient hZ hm hd ht.le ht' n).symm
  have he : derivative ℝ P = derivative ℝ J * P := by
    rw [hD, mul_assoc, PowerSeries.inv_mul_cancel P (by rw [hp]; exact one_ne_zero), mul_one]
  have htotal : (∑' i, p i) = Real.exp (∑' i, j i) := by
    simpa only [P, J, coeff_mk] using exponential_mass P J hp hj he
      (by simpa only [J, coeff_mk] using hn) (by simpa only [J, coeff_mk] using hjS)
      (by simpa only [P, coeff_mk] using hs)
  refine ⟨rfl, hn, hjS, hs, htotal, fun n => ?_⟩
  have e := (exponential_coeff P J hp hj he n).mul_left (Real.exp (-(∑' i, j i)))
  rw [show coeff n P = p n from coeff_mk _ _, Real.exp_neg, mul_comm, ← div_eq_mul_inv,
    ← htotal] at e
  simpa only [convolutionPower_coeff, Real.exp_neg, ← htotal, P, J, j, p] using e

#print axioms CyclicResets.ar_compound_poisson
#check CyclicResets.ar_compound_poisson

private theorem conv_pgf (j : ℕ → ℝ) (hn : ∀ i, 0 ≤ j i) (hs : Summable j)
    (z : ℂ) (hz : ‖z‖ ≤ 1) (k : ℕ) :
    HasSum (fun n => (convolutionPower j k n : ℂ) * z ^ n)
      ((∑' n, (j n : ℂ) * z ^ n) ^ k) := by
  have hj : Summable (fun n => (j n : ℂ) * z ^ n) := by
    refine hs.of_norm_bounded fun n => ?_
    rw [norm_mul, norm_pow, Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg (hn n)]
    exact mul_le_of_le_one_right (hn n) (pow_le_one₀ (norm_nonneg _) hz)
  induction k with
  | zero =>
    rw [pow_zero]
    convert hasSum_ite_eq (0 : ℕ) (1 : ℂ) using 1
    funext n
    by_cases h : n = 0 <;> simp [convolutionPower, h]
  | succ k ih =>
    have h := hasSum_sum_range_mul_of_summable_norm ih.summable.norm hj.norm
    rw [ih.tsum_eq, ← pow_succ] at h
    convert h using 1
    funext n
    rw [convolutionPower, Complex.ofReal_sum, Finset.sum_mul]
    apply Finset.sum_congr rfl
    intro i hi
    have e : i + (n-i) = n := by have := Finset.mem_range.mp hi; omega
    rw [Complex.ofReal_mul, mul_mul_mul_comm (↑(convolutionPower j k i) : ℂ) (z^i)
      (j (n-i) : ℂ) (z^(n-i)), ← pow_add, e]

/-- The probability generating function, including points of modulus one.
Both series are summable. -/
theorem ar_compound_pgf {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
    [IsProbabilityMeasure μ] {Z : ℕ → Ω → ℝ} {t : ℝ}
    (hZ : iIndepFun Z μ) (hm : ∀ i, Measurable (Z i))
    (hd : ∀ i, μ.map (Z i) = μ.map (Z 0)) (ht : 0 < t) (ht' : t ≤ 1)
    (h : ∃ n, rawTail μ Z t n < 1) (z : ℂ) (hz : ‖z‖ ≤ 1) :
    let p := rawTail μ Z t
    let j := jumpMass μ Z t
    Summable (fun n => (j n : ℂ) * (z ^ n - 1)) ∧
      HasSum (fun n => ((p n / ∑' i, p i : ℝ) : ℂ) * z ^ n)
        (Complex.exp (∑' n, (j n : ℂ) * (z ^ n - 1))) := by
  let p := rawTail μ Z t
  let j := jumpMass μ Z t
  let L := ∑' i, j i
  let q := fun n => p n / ∑' i, p i
  let w := fun n k : ℕ => Real.exp (-L) * (convolutionPower j k n / (k.factorial : ℝ))
  let F := fun n k : ℕ => (w n k : ℂ) * z ^ n
  obtain ⟨_, hn, hs, hp, _, hw⟩ := ar_compound_poisson hZ hm hd ht ht' h
  have row (n : ℕ) : HasSum (w n) (q n) := hw n
  have pos (k n : ℕ) : 0 ≤ convolutionPower j k n := by
    induction k generalizing n with
    | zero => rw [convolutionPower]; split <;> simp
    | succ k ih =>
      rw [convolutionPower]
      exact Finset.sum_nonneg fun i _ => mul_nonneg (ih i) (hn _)
  have wp (n k : ℕ) : 0 ≤ w n k :=
    mul_nonneg (Real.exp_pos _).le (div_nonneg (pos k n) (by positivity))
  have ws : Summable (Function.uncurry w) := by
    apply (summable_prod_of_nonneg (f := Function.uncurry w) (fun x => wp x.1 x.2)).mpr
    refine ⟨fun n => (row n).summable, ?_⟩
    change Summable (fun n => ∑' k, w n k)
    simp_rw [fun n => (row n).tsum_eq]
    exact hp.div_const _
  have fs : Summable (Function.uncurry F) := by
    refine ws.of_norm_bounded fun x => ?_
    change ‖(w x.1 x.2 : ℂ) * z ^ x.1‖ ≤ w x.1 x.2
    rw [norm_mul, norm_pow, Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg (wp _ _)]
    exact mul_le_of_le_one_right (wp _ _) (pow_le_one₀ (norm_nonneg _) hz)
  have fr (n : ℕ) : HasSum (F n) ((q n : ℂ) * z^n) :=
    (Complex.hasSum_ofReal.mpr (row n)).mul_right _
  let B := ∑' n, (j n : ℂ) * z^n
  have fc (k : ℕ) : HasSum (fun n => F n k)
      (Complex.exp (-(L : ℂ)) * (B ^ k / (k.factorial : ℂ))) := by
    have e := ((conv_pgf j hn hs z hz k).div_const (k.factorial : ℂ)).mul_left
      (Complex.exp (-(L : ℂ)))
    convert e using 1
    funext n
    simp only [F, w, Complex.ofReal_mul, Complex.ofReal_exp, Complex.ofReal_neg,
      Complex.ofReal_div, Complex.ofReal_natCast]
    ring
  have hj : Summable (fun n => (j n : ℂ) * z ^ n) := by
    refine hs.of_norm_bounded fun n => ?_
    rw [norm_mul, norm_pow, Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg (hn n)]
    exact mul_le_of_le_one_right (hn n) (pow_le_one₀ (norm_nonneg _) hz)
  have hL : HasSum (fun n => (j n : ℂ)) (L : ℂ) := Complex.hasSum_ofReal.mpr hs.hasSum
  have hx : HasSum (fun n => (j n : ℂ) * (z^n-1)) (B - (L : ℂ)) := by
    simpa only [mul_sub, mul_one, B] using hj.hasSum.sub hL
  refine ⟨hx.summable, ?_⟩
  have hf := fs.hasSum.prod_fiberwise (g := fun n => (q n : ℂ) * z^n) fr
  apply hf.summable.hasSum_iff.mpr
  rw [hx.tsum_eq, sub_eq_neg_add, Complex.exp_add]
  calc
    _ = ∑' n, ∑' k, F n k := tsum_congr fun n => (fr n).tsum_eq.symm
    _ = ∑' k, ∑' n, F n k := fs.tsum_comm.symm
    _ = ∑' k : ℕ, Complex.exp (-(L : ℂ)) * (B ^ k / (k.factorial : ℂ)) :=
      tsum_congr fun k => (fc k).tsum_eq
    _ = _ := by
      rw [tsum_mul_left, (NormedSpace.expSeries_div_hasSum_exp ℂ B).tsum_eq,
        Complex.exp_eq_exp_ℂ]

#print axioms CyclicResets.ar_compound_pgf
#check CyclicResets.ar_compound_pgf
end CyclicResets
