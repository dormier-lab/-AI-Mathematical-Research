import Forcing

namespace CyclicResets

/-- The linear recurrence started at zero, without clipping at zero. -/
noncomputable def rawPath (w : ℕ → ℝ) (t : ℝ) : ℕ → ℝ
  | 0 => 0
  | i + 1 => w i - t * rawPath w t i

/-- Survival requires nonnegative values at every step of the linear recurrence.
A zero value does not trigger a reset. -/
theorem surviveSet_iff_raw (w : ℕ → ℝ) (t : ℝ) (n : ℕ) :
    w ∈ surviveSet t n ↔ ∀ i < n, 0 ≤ rawPath w t (i+1) := by
  change (¬ Reset (ar w t) n 0) ↔ _
  have agree (h : (¬ Reset (ar w t) n 0) ∨ ∀ i < n, 0 ≤ rawPath w t (i+1)) :
      ∀ i ≤ n, orbit (ar w t) 0 i = rawPath w t i := by
    intro i
    induction i with
    | zero => intro _; rfl
    | succ i ih =>
      intro hi
      have step : ar w t i (orbit (ar w t) 0 i) = rawPath w t (i+1) := by
        rw [ih (Nat.le_of_succ_le hi)]
        rfl
      rw [orbit, step]
      apply max_eq_left
      rcases h with h | h
      · rw [← step]
        exact le_of_not_gt (fun hn => h ⟨i, hi, hn⟩)
      · exact h i hi
  constructor
  · intro h i hi
    have hp : 0 ≤ ar w t i (orbit (ar w t) 0 i) :=
      le_of_not_gt (fun hn => h ⟨i, hi, hn⟩)
    rw [agree (.inl h) i hi.le] at hp
    exact hp
  · rintro h ⟨i, hi, hn⟩
    rw [agree (.inr h) i hi.le] at hn
    exact (not_lt.mpr (h i hi)) hn

#print axioms CyclicResets.surviveSet_iff_raw

end CyclicResets

namespace CyclicResets
open PowerSeries
noncomputable section

/-- Solve the equation R' = A R at coefficient n, starting at R(0) = 1. -/
private def odeCoeff (A : PowerSeries ℝ) : ℕ → ℝ
  | 0 => 1
  | n+1 =>
      (∑ ij ∈ Finset.antidiagonal n,
        if _h : ij.2 < n+1 then coeff ij.1 A * odeCoeff A ij.2 else 0) / ((n : ℝ)+1)
termination_by n => n
decreasing_by exact _h

private lemma odeCoeff_step (A : PowerSeries ℝ) (n : ℕ) :
    odeCoeff A (n+1) =
      (∑ ij ∈ Finset.antidiagonal n, coeff ij.1 A * odeCoeff A ij.2) / ((n : ℝ)+1) := by
  rw [odeCoeff]
  congr 1
  apply Finset.sum_congr rfl
  intro ij hij
  have e := Finset.mem_antidiagonal.mp hij
  rw [dif_pos (show ij.2 < n+1 by omega)]

private lemma odeCoeff_nonneg (A : PowerSeries ℝ) (ha : ∀ n : ℕ, 0 ≤ coeff n A)
    (n : ℕ) : 0 ≤ odeCoeff A n := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    cases n with
    | zero => rw [odeCoeff]; exact zero_le_one
    | succ n =>
      rw [odeCoeff_step]
      apply div_nonneg _ (by positivity)
      apply Finset.sum_nonneg
      intro ij hij
      have e := Finset.mem_antidiagonal.mp hij
      exact mul_nonneg (ha _) (ih ij.2 (by omega))

private lemma odeCoeff_derivative (A : PowerSeries ℝ) :
    derivative ℝ (PowerSeries.mk (odeCoeff A)) = A * PowerSeries.mk (odeCoeff A) := by
  apply PowerSeries.ext
  intro n
  rw [coeff_derivative, coeff_mk, odeCoeff_step, div_mul_cancel₀ _ (by positivity), coeff_mul]
  simp only [coeff_mk]

private lemma ode_unique (A F G : PowerSeries ℝ) (h0 : constantCoeff F = constantCoeff G)
    (hF : derivative ℝ F = A * F) (hG : derivative ℝ G = A * G) : F = G := by
  apply PowerSeries.ext
  intro n
  induction n using Nat.strong_induction_on with
  | h n ih =>
    cases n with
    | zero => rw [coeff_zero_eq_constantCoeff, h0]
    | succ n =>
      apply mul_right_cancel₀ (show (n : ℝ)+1 ≠ 0 by positivity)
      rw [← coeff_derivative, ← coeff_derivative, hF, hG, coeff_mul, coeff_mul]
      apply Finset.sum_congr rfl
      intro ij hij
      have e := Finset.mem_antidiagonal.mp hij
      rw [ih ij.2 (by omega)]

private lemma ode_power (A R : PowerSeries ℝ) (hR : derivative ℝ R = A * R) (n : ℕ) :
    derivative ℝ (R ^ n) = ((n : ℝ) • A) * R ^ n := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ, Derivation.leibniz, ih, hR, smul_eq_mul, smul_eq_mul,
      Nat.cast_succ, add_smul, one_smul]
    ring

theorem positive_root (P : PowerSeries ℝ) (hp : PowerSeries.constantCoeff P = 1)
    (ha : ∀ n : ℕ, 0 ≤ PowerSeries.coeff n (PowerSeries.derivative ℝ P * P⁻¹))
    (r : ℕ) (hr : 0 < r) :
    ∃ R : PowerSeries ℝ, PowerSeries.constantCoeff R = 1 ∧
      (∀ n, 0 ≤ PowerSeries.coeff n R) ∧ R ^ r = P := by
  let B := derivative ℝ P * P⁻¹
  let A := (r : ℝ)⁻¹ • B
  let R := PowerSeries.mk (odeCoeff A)
  have hA : ∀ n : ℕ, 0 ≤ coeff n A := by
    intro n
    dsimp only [A]
    rw [coeff_smul, smul_eq_mul]
    exact mul_nonneg (by positivity) (ha n)
  have h0 : constantCoeff R = 1 := by
    dsimp only [R]
    rw [constantCoeff_mk, odeCoeff]
  refine ⟨R, h0, ?_, ?_⟩
  · intro n
    dsimp only [R]
    rw [coeff_mk]
    exact odeCoeff_nonneg A hA n
  · apply ode_unique B
    · rw [map_pow, h0, one_pow, hp]
    · have hscale : (r : ℝ) • A = B := by
        dsimp only [A]
        rw [smul_smul, mul_inv_cancel₀ (show (r : ℝ) ≠ 0 by positivity), one_smul]
      rw [ode_power A R (odeCoeff_derivative A) r, hscale]
    · dsimp only [B]
      rw [mul_assoc, PowerSeries.inv_mul_cancel P (by rw [hp]; exact one_ne_zero), mul_one]

end
#print axioms CyclicResets.positive_root
end CyclicResets

namespace CyclicResets
open PowerSeries

/-- A series with nonnegative coefficients and constant term one is dominated
coefficientwise by each positive power. Its mass then follows by Cauchy products. -/
theorem root_mass (R : PowerSeries ℝ) (h0 : constantCoeff R = 1)
    (hn : ∀ n : ℕ, 0 ≤ coeff n R) (r : ℕ) (hr : 0 < r)
    (hs : Summable (fun n => coeff n (R ^ r))) :
    Summable (fun n => coeff n R) ∧
      (∑' n, coeff n R) ^ r = ∑' n, coeff n (R ^ r) := by
  have hp : ∀ k n : ℕ, 0 ≤ coeff n (R ^ k) := by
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
  have hR : Summable (fun n => coeff n R) := by
    refine hs.of_nonneg_of_le hn ?_
    intro n
    cases r with
    | zero => exact (Nat.not_lt_zero _ hr).elim
    | succ k =>
      rw [pow_succ, coeff_mul]
      have hmem : (0, n) ∈ Finset.antidiagonal n := by simp
      have hle := Finset.single_le_sum
        (f := fun p : ℕ × ℕ => coeff p.1 (R ^ k) * coeff p.2 R)
        (fun p _ => mul_nonneg (hp k p.1) (hn p.2)) hmem
      simpa only [coeff_zero_eq_constantCoeff_apply, map_pow, h0, one_pow, one_mul] using hle
  have mass : ∀ k : ℕ, Summable (fun n => coeff n (R ^ k)) ∧
      (∑' n, coeff n R) ^ k = ∑' n, coeff n (R ^ k) := by
    intro k
    induction k with
    | zero =>
      simp [coeff_one]
      exact (hasSum_ite_eq (0 : ℕ) (1 : ℝ)).summable
    | succ k ih =>
      obtain ⟨hsum, heq⟩ := ih
      have hm := hsum.mul_of_nonneg hR (hp k) hn
      rw [pow_succ, pow_succ, heq]
      simp_rw [coeff_mul]
      exact ⟨summable_sum_mul_antidiagonal_of_summable_mul
        (f := fun n => coeff n (R ^ k)) (g := fun n => coeff n R) hm,
        hsum.tsum_mul_tsum_eq_tsum_sum_antidiagonal hR hm⟩
  exact ⟨hR, (mass r).2⟩

#print axioms CyclicResets.root_mass
end CyclicResets

namespace CyclicResets
open PowerSeries MeasureTheory ProbabilityTheory

/-- A nonnegative mass on the naturals with a probability convolution
root for every positive integer. Multiplication is discrete convolution
by PowerSeries.coeff_mul. No analytic PGF convergence is assumed. -/
def HasProbabilityRoots (p : ℕ → ℝ) : Prop :=
  (∀ n, 0 ≤ p n) ∧ HasSum p 1 ∧
  ∀ r : ℕ, 0 < r → ∃ q : ℕ → ℝ, (∀ n, 0 ≤ q n) ∧ HasSum q 1 ∧
    (PowerSeries.mk q)^r = PowerSeries.mk p

private theorem scale_series (P : PowerSeries ℝ) (s : ℝ) :
    PowerSeries.mk (fun n => coeff n P / s) = C s⁻¹ * P := by
  apply PowerSeries.ext
  intro n
  rw [coeff_mk, coeff_C_mul, div_eq_mul_inv, mul_comm]

/-- Divide the logarithmic derivative by r, solve the formal differential
equation and normalize the resulting nonnegative r-th root. -/
theorem normalized_roots (p : ℕ → ℝ) (hp : p 0 = 1) (hn : ∀ n, 0 ≤ p n)
    (hs : Summable p)
    (ha : ∀ n, 0 ≤ coeff n (derivative ℝ (PowerSeries.mk p) * (PowerSeries.mk p)⁻¹)) :
    HasProbabilityRoots (fun n => p n / ∑' i, p i) := by
  have h := normalize_tail p hn hp hs
  refine ⟨h.2.1, h.2.2, ?_⟩
  intro r hr
  obtain ⟨R, h0, hnn, hpow⟩ := positive_root (PowerSeries.mk p)
    (by rw [constantCoeff_mk, hp]) ha r hr
  have hrs : Summable (fun n => coeff n (R ^ r)) := by
    simpa only [hpow, coeff_mk] using hs
  obtain ⟨hsR, hm⟩ := root_mass R h0 hnn r hr hrs
  simp only [hpow, coeff_mk] at hm
  have he : coeff 0 R = 1 := by rw [coeff_zero_eq_constantCoeff_apply, h0]
  have hq := normalize_tail _ hnn he hsR
  refine ⟨_, hq.2.1, hq.2.2, ?_⟩
  rw [scale_series, mul_pow, ← map_pow, inv_pow, hm, hpow]
  apply PowerSeries.ext
  intro n
  rw [coeff_C_mul, coeff_mk, coeff_mk, div_eq_mul_inv, mul_comm]

/-- The unclipped survival sequence of an AR(1) chain started at zero. -/
noncomputable def rawTail {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω)
    (Z : ℕ → Ω → ℝ) (t : ℝ) (n : ℕ) : ℝ :=
  μ.real {ω | ∀ i < n, 0 ≤ rawPath (fun j => Z j ω) t (i+1)}

theorem rawTail_eq_persist {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω)
    (Z : ℕ → Ω → ℝ) (t : ℝ) : rawTail μ Z t = persist μ Z t := by
  funext n
  unfold rawTail persist
  congr 1
  ext ω
  exact (surviveSet_iff_raw _ _ _).symm

/-- Infinite divisibility on the naturals in probability-mass form.
The law is the normalized survival sequence, starting with p 0 = 1.
The assumption on p excludes precisely perpetual almost sure survival. -/
theorem ar_normalized_tail_id {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
    [IsProbabilityMeasure μ] {Z : ℕ → Ω → ℝ} {t : ℝ}
    (hZ : iIndepFun Z μ) (hm : ∀ i, Measurable (Z i))
    (hd : ∀ i, μ.map (Z i) = μ.map (Z 0)) (ht : 0 < t) (ht' : t ≤ 1)
    (h : ∃ n, rawTail μ Z t n < 1) :
    let p := rawTail μ Z t
    Summable p ∧ 0 < (∑' i, p i) ∧ HasProbabilityRoots (fun n => p n / ∑' i, p i) := by
  rw [rawTail_eq_persist] at h ⊢
  have hs := ar_tail_summable hZ hm hd ht ht' h
  refine ⟨hs, (ar_normalized_tail hZ hm hd ht ht' h).1,
    normalized_roots _ (persist_zero μ Z t) (fun _ => measureReal_nonneg) hs ?_⟩
  intro n
  exact (ar_periodic_coefficient hZ hm hd ht.le ht' n).symm ▸
    (measureReal_nonneg (μ := μ) (s := {ω | Safe (ar (fun i => Z i ω) t) (n+1)}))

#print axioms CyclicResets.normalized_roots
#print axioms CyclicResets.rawTail_eq_persist
#print axioms CyclicResets.ar_normalized_tail_id
end CyclicResets

namespace CyclicResets
open PowerSeries

/-- Repeated convolution of a mass function on the naturals, beginning
with a unit mass at zero. -/
noncomputable def convolutionPower (q : ℕ → ℝ) : ℕ → ℕ → ℝ
  | 0, n => if n = 0 then 1 else 0
  | r+1, n => ∑ i ∈ Finset.range (n+1), convolutionPower q r i * q (n-i)

theorem convolutionPower_coeff (q : ℕ → ℝ) (r n : ℕ) :
    convolutionPower q r n = coeff n ((PowerSeries.mk q)^r) := by
  induction r generalizing n with
  | zero => rw [convolutionPower, pow_zero, coeff_one]
  | succ r ih =>
    rw [convolutionPower, pow_succ, coeff_mul, Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk]
    apply Finset.sum_congr rfl
    intro i _
    simp only [ih, coeff_mk]

/-- Unpack the formal-series formulation as equality of probability masses
under ordinary repeated convolution, one equality for every n. -/
theorem HasProbabilityRoots.convolution {p : ℕ → ℝ} (h : HasProbabilityRoots p)
    (r : ℕ) (hr : 0 < r) :
    ∃ q : ℕ → ℝ, (∀ n, 0 ≤ q n) ∧ HasSum q 1 ∧ ∀ n, convolutionPower q r n = p n := by
  obtain ⟨q, hn, hs, he⟩ := h.2.2 r hr
  refine ⟨q, hn, hs, fun n => ?_⟩
  rw [convolutionPower_coeff, he, coeff_mk]

#print axioms CyclicResets.convolutionPower_coeff
#print axioms CyclicResets.HasProbabilityRoots.convolution
end CyclicResets

namespace CyclicResets
open MeasureTheory ProbabilityTheory PowerSeries

private lemma intensity_product_le (A P : PowerSeries ℝ)
    (ha : ∀ i, 0 ≤ coeff i A) (hp : ∀ i, 0 ≤ coeff i P) (n : ℕ) :
    coeff n A * coeff 0 P ≤ coeff n (A * P) := by
  rw [coeff_mul n A P]
  have hmem : (n,0) ∈ Finset.antidiagonal n := by simp
  have h := Finset.single_le_sum (f := fun ij : ℕ × ℕ => coeff ij.1 A * coeff ij.2 P)
    (fun ij _ => mul_nonneg (ha ij.1) (hp ij.2)) hmem
  exact h

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
    [IsProbabilityMeasure μ] {Z : ℕ → Ω → ℝ} {t : ℝ}

/-- The degree n term of the logarithmic derivative, divided by n+1,
is bounded by the survival probability through update n+1. In the product
P′ = (P′/P) P the term with indices (n,0) suffices for this estimate. -/
theorem ar_intensity_le_persist
    (hZ : iIndepFun Z μ) (hm : ∀ i, Measurable (Z i))
    (hd : ∀ i, μ.map (Z i) = μ.map (Z 0)) (ht : 0 ≤ t) (ht' : t ≤ 1) (n : ℕ) :
    μ.real {ω | Safe (ar (fun i => Z i ω) t) (n+1)} / ((n : ℝ)+1) ≤
      persist μ Z t (n+1) := by
  let P := PowerSeries.mk (persist μ Z t)
  let A := derivative ℝ P * P⁻¹
  have ha (k : ℕ) : coeff k A = μ.real {ω | Safe (ar (fun i => Z i ω) t) (k+1)} :=
    ar_periodic_coefficient hZ hm hd ht ht' k
  have hp (k : ℕ) : coeff k P = persist μ Z t k := coeff_mk _ _
  have h0 : coeff 0 P = 1 := (hp 0).trans (persist_zero μ Z t)
  have he : A * P = derivative ℝ P := by
    have hc : constantCoeff P ≠ 0 := by
      rw [← coeff_zero_eq_constantCoeff_apply, h0]
      exact one_ne_zero
    unfold A
    rw [mul_assoc, PowerSeries.inv_mul_cancel P hc, mul_one]
  have ha0 (k : ℕ) : 0 ≤ coeff k A := by
    rw [ha]
    exact measureReal_nonneg
  have hp0 (k : ℕ) : 0 ≤ coeff k P := by
    rw [hp]
    exact measureReal_nonneg
  have hle := intensity_product_le A P ha0 hp0 n
  rw [h0, mul_one, ha, he, coeff_derivative, hp] at hle
  exact (div_le_iff₀ (by positivity : 0 < (n : ℝ)+1)).mpr hle

/-- Summable persistence probabilities give finite total jump intensity. -/
theorem ar_intensity_summable
    (hZ : iIndepFun Z μ) (hm : ∀ i, Measurable (Z i))
    (hd : ∀ i, μ.map (Z i) = μ.map (Z 0)) (ht : 0 ≤ t) (ht' : t ≤ 1)
    (hs : Summable (persist μ Z t)) :
    Summable (fun n : ℕ => μ.real {ω | Safe (ar (fun i => Z i ω) t) (n+1)} /
      ((n : ℝ)+1)) := by
  exact ((summable_nat_add_iff 1).mpr hs).of_nonneg_of_le
    (fun _ => div_nonneg measureReal_nonneg (by positivity))
    (ar_intensity_le_persist hZ hm hd ht ht')

#print axioms CyclicResets.ar_intensity_le_persist
#print axioms CyclicResets.ar_intensity_summable
end CyclicResets

#check CyclicResets.ar_periodic_coefficient
#check CyclicResets.ar_normalized_tail_id
#print CyclicResets.HasProbabilityRoots
#check CyclicResets.HasProbabilityRoots.convolution
