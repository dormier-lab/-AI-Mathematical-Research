import Prefix

namespace CyclicResets
open MeasureTheory ProbabilityTheory

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
  [IsProbabilityMeasure μ] {X : ℕ → Ω → ℝ} {t : ℝ}

/-- A certified lower bound d for a forcing word probability gives both
normalizability and a specified variation bound at every block cutoff. -/
theorem ar_certified_rate (hX : iIndepFun X μ) (hm : ∀ i, Measurable (X i))
    (hd : ∀ i, μ.map (X i) = μ.map (X 0)) (ht : 0 < t) (ht' : t ≤ 1)
    (B : ℕ) (A : Set (ℕ → ℝ)) (hA : MeasurableSet A)
    (dep : ∀ x y : ℕ → ℝ, (∀ i < B, x i = y i) → (x ∈ A ↔ y ∈ A))
    (fail : ∀ w ∈ A, ∀ x : ℝ, 0 ≤ x → Reset (ar w t) B x)
    {d : ℝ} (hd0 : 0 < d) (hdA : d ≤ μ.real {ω | (fun i => X i ω) ∈ A}) :
    let p := rawTail μ X t
    let j := jumpMass μ X t
    Summable p ∧ 0 < ∑' i, p i ∧ ∀ k : ℕ,
      let u := fun i => if i < k*B then j i else 0
      (∑' n, |p n / (∑' i, p i) - cpMass u n|) / 2 ≤ (1-d)^k := by
  let p := persist μ X t
  have hr : 0 ≤ 1-d := sub_nonneg.mpr (hdA.trans measureReal_le_one)
  have step (n : ℕ) : p (B+n) ≤ (1-d) * p n :=
    (ar_cylinder_step hX hm hd B A hA dep fail n).trans
      (mul_le_mul_of_nonneg_right (sub_le_sub_left hdA 1) measureReal_nonneg)
  have h : ∃ n, persist μ X t n < 1 := by
    refine ⟨B, ?_⟩
    have e := step 0
    rw [Nat.add_zero, show p 0 = 1 from persist_zero μ X t, mul_one] at e
    exact e.trans_lt (sub_lt_self _ hd0)
  have hs : Summable p := ar_tail_summable hX hm hd ht ht' h
  have hS : 0 < ∑' i, p i := (ar_normalized_tail hX hm hd ht ht' h).1
  rw [rawTail_eq_persist]
  refine ⟨hs, hS, fun k => ?_⟩
  have cert := ar_prefix_certificate hX hm hd ht ht' (by rwa [rawTail_eq_persist]) (k*B)
  rw [rawTail_eq_persist] at cert
  refine cert.2.1.trans (cert.2.2.trans ?_)
  have iter (m i : ℕ) : p (i + m*B) ≤ (1-d)^m * p i := by
    induction m with
    | zero => simp
    | succ m ih =>
      rw [Nat.succ_mul, show i + (m*B + B) = B + (i + m*B) by omega,
        pow_succ', mul_assoc]
      exact (step _).trans (mul_le_mul_of_nonneg_left ih hr)
  have tail : Summable (fun i => p (i + k*B)) := (summable_nat_add_iff _).mpr hs
  rw [tsum_div_const]
  exact (div_le_iff₀ hS).mpr (hasSum_le (iter k) tail.hasSum (hs.hasSum.mul_left _))

#check CyclicResets.ar_certified_rate
#print axioms CyclicResets.ar_certified_rate

/-- Use one low letter followed by m high-low pairs. -/
theorem ar_alternating_rate (hX : iIndepFun X μ) (hm : ∀ i, Measurable (X i))
    (hd : ∀ i, μ.map (X i) = μ.map (X 0)) (ht : 0 < t) (ht' : t ≤ 1)
    {L H d : ℝ} {m : ℕ} (hcut : L < (m : ℝ) * (t * H - L))
    (hd0 : 0 < d) (hdA : d ≤ μ.real {ω | X 0 ω ≤ L} *
      (μ.real {ω | H ≤ X 0 ω} * μ.real {ω | X 0 ω ≤ L}) ^ m) :
    let p := rawTail μ X t
    let j := jumpMass μ X t
    Summable p ∧ 0 < ∑' i, p i ∧ ∀ k : ℕ,
      let u := fun i => if i < k*(1+2*m) then j i else 0
      (∑' n, |p n / (∑' i, p i) - cpMass u n|) / 2 ≤ (1-d)^k := by
  rw [← forceSet_mass hX hm hd L H m] at hdA
  exact ar_certified_rate hX hm hd ht ht' _ (forceSet L H m) (measurableSet_forceSet L H m)
    (forceSet_congr L H m)
    (fun w hw _ hx => ar_forcing_block w ht.le ht' hx hcut hw.1 hw.2.1 hw.2.2) hd0 hdA

#check CyclicResets.ar_alternating_rate
#print axioms CyclicResets.ar_alternating_rate

/-- A negative innovation kills at once. -/
theorem ar_negative_rate (hX : iIndepFun X μ) (hm : ∀ i, Measurable (X i))
    (hd : ∀ i, μ.map (X i) = μ.map (X 0)) (ht : 0 < t) (ht' : t ≤ 1)
    {d : ℝ} (hd0 : 0 < d) (hdA : d ≤ μ.real {ω | X 0 ω < 0}) :
    let p := rawTail μ X t
    let j := jumpMass μ X t
    Summable p ∧ 0 < ∑' i, p i ∧ ∀ k : ℕ,
      let u := fun i => if i < k then j i else 0
      (∑' n, |p n / (∑' i, p i) - cpMass u n|) / 2 ≤ (1-d)^k := by
  have h := ar_certified_rate hX hm hd ht ht' 1 {w | w 0 < 0}
    (isOpen_lt (continuous_apply 0) continuous_const).measurableSet
    (by
      intro x y he
      change x 0 < 0 ↔ y 0 < 0
      rw [he 0 (by decide)])
    (fun w hw _ hx => ar_reset_negative_head w ht.le hx (by decide) hw) hd0 hdA
  simpa only [Nat.mul_one] using h

#check CyclicResets.ar_negative_rate
#print axioms CyclicResets.ar_negative_rate
end CyclicResets
