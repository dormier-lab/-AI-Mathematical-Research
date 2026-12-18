import Persistence
import Normalization

namespace CyclicResets
noncomputable section

lemma ar_state_nonneg (w : ℕ → ℝ) (t : ℝ) {x : ℝ} (hx : 0 ≤ x) (i : ℕ) :
    0 ≤ orbit (ar w t) x i := by
  cases i with
  | zero => exact hx
  | succ i => rw [orbit]; exact le_max_right _ _

lemma ar_state_le_input (w : ℕ → ℝ) {t x : ℝ} (ht : 0 ≤ t) (hx : 0 ≤ x)
    (i : ℕ) (hw : 0 ≤ w i) : orbit (ar w t) x (i+1) ≤ w i := by
  rw [orbit]
  exact max_le (sub_le_self _ (mul_nonneg ht (ar_state_nonneg w t hx i))) hw

/-- A negative first input forces a strict reset at the first update. -/
theorem ar_reset_negative_head (w : ℕ → ℝ) {t x : ℝ} {n : ℕ}
    (ht : 0 ≤ t) (hx : 0 ≤ x) (hn : 0 < n) (hw : w 0 < 0) :
    Reset (ar w t) n x := by
  refine ⟨0, hn, ?_⟩
  change w 0 - t * x < 0
  exact lt_of_le_of_lt (sub_le_self _ (mul_nonneg ht hx)) hw

/-- A low first input followed by m high-low pairs forces a strict reset.
The product bound suffices even without separate sign conditions on L and H. -/
theorem ar_forcing_block (w : ℕ → ℝ) {t L H x : ℝ} {m : ℕ}
    (ht : 0 ≤ t) (ht' : t ≤ 1) (hx : 0 ≤ x)
    (hm : L < (m : ℝ) * (t * H - L)) (h0 : w 0 ≤ L)
    (high : ∀ k < m, H ≤ w (2*k+1)) (low : ∀ k < m, w (2*k+2) ≤ L) :
    Reset (ar w t) (1+2*m) x := by
  by_contra hn
  have step : ∀ i < 1+2*m,
      orbit (ar w t) x (i+1) = w i - t * orbit (ar w t) x i := by
    intro i hi
    have hp : 0 ≤ ar w t i (orbit (ar w t) x i) :=
      le_of_not_gt (fun h => hn ⟨i, hi, h⟩)
    exact max_eq_left hp
  have bound : ∀ k ≤ m,
      orbit (ar w t) x (2*k+1) + (k : ℝ) * (t * H - L) ≤ L := by
    intro k
    induction k with
    | zero =>
      intro _
      simp only [Nat.mul_zero, Nat.cast_zero, zero_mul, add_zero]
      rw [step 0 (by omega)]
      exact (sub_le_self _ (mul_nonneg ht hx)).trans h0
    | succ k ih =>
      intro hk
      have hkm : k < m := hk
      have hu := ar_state_nonneg w t hx (2*k+1)
      have hsq : t * (t * orbit (ar w t) x (2*k+1)) ≤ orbit (ar w t) x (2*k+1) :=
        (mul_le_of_le_one_left (mul_nonneg ht hu) ht').trans
          (mul_le_of_le_one_left hu ht')
      have hmid : H - t * orbit (ar w t) x (2*k+1) ≤ orbit (ar w t) x (2*k+2) :=
        (sub_le_sub (high k hkm) (le_refl (t * orbit (ar w t) x (2*k+1)))).trans (step (2*k+1) (by omega)).symm.le
      have hscaled := mul_le_mul_of_nonneg_left hmid ht
      rw [mul_sub] at hscaled
      rw [show 2*(k+1)+1 = 2*k+2+1 by omega, step (2*k+2) (by omega),
        Nat.cast_succ, add_mul (k : ℝ) 1, one_mul]
      linarith only [ih hkm.le, low k hkm, hscaled, hsq]
  linarith only [bound m le_rfl, hm, ar_state_nonneg w t hx (2*m+1)]

/-- The first comparison takes the starting state into account. Subsequent
comparisons only need adjacent inputs, and equality is allowed. -/
theorem ar_survival (w : ℕ → ℝ) {t x : ℝ} {n : ℕ}
    (ht : 0 ≤ t) (hx : 0 ≤ x) (hstart : t * x ≤ w 0)
    (hw : ∀ i < n, 0 ≤ w i) (hp : ∀ i, i+1 < n → t * w i ≤ w (i+1)) :
    ¬ Reset (ar w t) n x := by
  rintro ⟨k, hk, hr⟩
  change w k - t * orbit (ar w t) x k < 0 at hr
  refine (not_lt.mpr (sub_nonneg.mpr ?_)) hr
  cases k with
  | zero => exact hstart
  | succ i =>
    have hb := ar_state_le_input w ht hx i (hw i (by omega))
    exact (mul_le_mul_of_nonneg_left hb ht).trans (hp i hk)

theorem ar_survival_zero (w : ℕ → ℝ) {t : ℝ} {n : ℕ} (ht : 0 ≤ t)
    (hw : ∀ i < n, 0 ≤ w i) (hp : ∀ i, i+1 < n → t * w i ≤ w (i+1)) :
    ¬ Reset (ar w t) n 0 := by
  by_cases hn : 0 < n
  · exact ar_survival w ht le_rfl (by simpa using hw 0 hn) hw hp
  · rintro ⟨i, hi, _⟩
    omega

/-- The comparison across the last-to-first edge gives cyclic survival. -/
theorem ar_safe_of_adjacent (w : ℕ → ℝ) {t : ℝ} {m : ℕ} (ht : 0 ≤ t)
    (hw : ∀ i < m+1, 0 ≤ w i) (hp : ∀ i, i+1 < m+1 → t * w i ≤ w (i+1))
    (hwrap : t * w m ≤ w 0) : Safe (ar w t) (m+1) := by
  obtain ⟨x, cx⟩ := ar_closed w ht m
  have hb := ar_state_le_input w ht cx.1 m (hw m (by omega))
  rw [cx.2] at hb
  have hstart := (mul_le_mul_of_nonneg_left hb ht).trans hwrap
  exact safe_iff.mpr ⟨x, cx, ar_survival w ht cx.1 hstart hw hp⟩

end
#print axioms CyclicResets.ar_reset_negative_head
#print axioms CyclicResets.ar_forcing_block
#print axioms CyclicResets.ar_survival
#print axioms CyclicResets.ar_survival_zero
#print axioms CyclicResets.ar_safe_of_adjacent
end CyclicResets

namespace CyclicResets

open MeasureTheory ProbabilityTheory

/-- If some finite path can fail, either the first input can be negative
or the comparison between two consecutive inputs can fail. -/
theorem ar_failure_cases {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
    [IsProbabilityMeasure μ] {X : ℕ → Ω → ℝ} {t : ℝ}
    (hX : iIndepFun X μ) (hm : ∀ i, Measurable (X i))
    (hd : ∀ i, μ.map (X i) = μ.map (X 0)) (ht : 0 ≤ t)
    (h : ∃ n, μ.real {ω | (fun i => X i ω) ∈ surviveSet t n} < 1) :
    0 < μ.real {ω | X 0 ω < 0} ∨
      ((∀ᵐ ω ∂μ, 0 ≤ X 0 ω) ∧ 0 < μ.real {ω | X 1 ω < t * X 0 ω}) := by
  by_cases hneg : 0 < μ.real {ω | X 0 ω < 0}
  · exact Or.inl hneg
  have hn : ∀ᵐ ω ∂μ, 0 ≤ X 0 ω := by
    rw [ae_iff]
    simp only [not_le]
    exact (measureReal_eq_zero_iff (measure_ne_top μ _)).mp
      (le_antisymm (le_of_not_gt hneg) measureReal_nonneg)
  refine Or.inr ⟨hn, ?_⟩
  by_contra hp
  have hzero : μ.real {ω | X 1 ω < t * X 0 ω} = 0 :=
    le_antisymm (le_of_not_gt hp) measureReal_nonneg
  let A : Set (ℕ → ℝ) := {w | w 1 < t * w 0}
  have hA : MeasurableSet A :=
    (isOpen_lt (continuous_apply 1) (continuous_const.mul (continuous_apply 0))).measurableSet
  have dA : ∀ x y : ℕ → ℝ, (∀ j < 2, x j = y j) → (x ∈ A ↔ y ∈ A) := by
    intro x y he
    change x 1 < t * x 0 ↔ y 1 < t * y 0
    rw [he 0 (by decide), he 1 (by decide)]
  have hpairs : ∀ᵐ ω ∂μ, ∀ i, t * X i ω ≤ X (i+1) ω := by
    apply ae_all_iff.mpr
    intro i
    have e := iid_block_factorization hX hm hd (fun j => i+j) id 2 0
      (fun a _ b _ hab => Nat.add_left_cancel hab)
      (by intro a ha; omega) (by intro a ha b hb; omega)
      A Set.univ hA MeasurableSet.univ dA (by simp)
    have eshift : μ.real {ω | X (i+1) ω < t * X i ω} =
        μ.real {ω | X 1 ω < t * X 0 ω} := by
      simpa only [A, Set.mem_setOf_eq, Nat.add_zero, Set.mem_univ, and_true,
        Set.setOf_true, measureReal_univ_eq_one, mul_one] using e
    rw [ae_iff]
    simp only [not_le]
    exact (measureReal_eq_zero_iff (measure_ne_top μ _)).mp (eshift.trans hzero)
  obtain ⟨n, hfail⟩ := h
  have hsurv : ∀ᵐ ω ∂μ, (fun i => X i ω) ∈ surviveSet t n := by
    filter_upwards [hn, hpairs] with ω h0 hadj
    have hw : ∀ i, 0 ≤ X i ω := by
      intro i
      induction i with
      | zero => exact h0
      | succ i ih => exact (mul_nonneg ht ih).trans (hadj i)
    exact ar_survival_zero (fun i => X i ω) ht (fun i _ => hw i) (fun i _ => hadj i)
  have he : {ω | (fun i => X i ω) ∈ surviveSet t n} =ᵐ[μ] Set.univ :=
    ae_eq_univ.mpr (ae_iff.mp hsurv)
  exact (ne_of_lt hfail) ((measureReal_congr he).trans measureReal_univ_eq_one)

#print axioms CyclicResets.ar_failure_cases
end CyclicResets

namespace CyclicResets
noncomputable section
open MeasureTheory ProbabilityTheory

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
  {X : ℕ → Ω → ℝ} {t L H : ℝ}

/-- Almost every point avoids every null set in a countable family. -/
private lemma ae_force_cut_pos (μ : Measure Ω) [IsProbabilityMeasure μ] (S : ℚ → Set Ω) :
    ∀ᵐ ω ∂μ, ∀ q : ℚ, ω ∈ S q → 0 < μ.real (S q) := by
  apply ae_all_iff.mpr
  intro q
  by_cases h : μ (S q) = 0
  · filter_upwards [measure_eq_zero_iff_ae_notMem.mp h] with ω hω
    exact fun hm => (hω hm).elim
  · exact ae_of_all μ fun _ _ => ENNReal.toReal_pos h (measure_ne_top μ _)

/-- Two rational cuts separate the strict comparison while keeping both
one-coordinate events of positive probability. Independence is unnecessary here. -/
theorem exists_forcing_levels [IsProbabilityMeasure μ] (hid : ∀ i, IdentDistrib (X i) (X 0) μ μ)
    (ht : 0 < t) (hn : ∀ᵐ ω ∂μ, 0 ≤ X 0 ω)
    (hp : 0 < μ.real {ω | X 1 ω < t * X 0 ω}) :
    ∃ L H : ℝ, 0 ≤ L ∧ 0 ≤ H ∧ L < t * H ∧
      0 < μ.real {ω | X 0 ω ≤ L} ∧ 0 < μ.real {ω | H ≤ X 0 ω} := by
  have hn1 : ∀ᵐ ω ∂μ, 0 ≤ X 1 ω :=
    (hid 1).symm.ae_snd (p := fun x => 0 ≤ x) measurableSet_Ici hn
  have he : ∃ᵐ ω ∂μ, X 1 ω < t * X 0 ω :=
    frequently_ae_iff.mpr ((measureReal_ne_zero_iff (measure_ne_top μ _)).mp hp.ne')
  have lo := ae_force_cut_pos μ (fun q => X 1 ⁻¹' Set.Iic (q : ℝ))
  have hi := ae_force_cut_pos μ (fun q => X 0 ⁻¹' Set.Ici (q : ℝ))
  obtain ⟨ω, hω, hx, hlo, hhi⟩ := (he.and_eventually (hn1.and (lo.and hi))).exists
  obtain ⟨q, hq, hq'⟩ := exists_rat_btwn hω
  obtain ⟨r, hr, hr'⟩ := exists_rat_btwn ((div_lt_iff₀' ht).mpr hq')
  have hq0 : 0 ≤ (q : ℝ) := hx.trans hq.le
  refine ⟨q, r, hq0, (div_nonneg hq0 ht.le).trans hr.le, (div_lt_iff₀' ht).mp hr,
    ?_, hhi r hr'.le⟩
  have hpos := hlo q hq.le
  rw [measureReal_def, (hid 1).measure_mem_eq measurableSet_Iic] at hpos
  exact hpos

/-- A low first coordinate and m successive high-low pairs. -/
def forceSet (L H : ℝ) (m : ℕ) : Set (ℕ → ℝ) :=
  {w | w 0 ≤ L ∧ (∀ k < m, H ≤ w (2*k+1)) ∧ ∀ k < m, w (2*k+2) ≤ L}

private def forceCut (L H : ℝ) (i : ℕ) : Set ℝ :=
  if i % 2 = 0 then Set.Iic L else Set.Ici H

private lemma measurableSet_forceCut (L H : ℝ) (i : ℕ) : MeasurableSet (forceCut L H i) := by
  unfold forceCut
  split
  · exact measurableSet_Iic
  · exact measurableSet_Ici

private lemma forceSet_as_inter {α : Type*} (Y : ℕ → α → ℝ) (L H : ℝ) (m : ℕ) :
    {a | (fun i => Y i a) ∈ forceSet L H m} =
      ⋂ i ∈ Finset.range (1+2*m), Y i ⁻¹' forceCut L H i := by
  ext a
  simp only [forceSet, Set.mem_setOf_eq, Set.mem_iInter, Set.mem_preimage, Finset.mem_range]
  constructor
  · rintro ⟨h0, hh, hl⟩ i hi
    by_cases h : i % 2 = 0
    · rw [forceCut, if_pos h, Set.mem_Iic]
      by_cases hz : i = 0
      · exact hz.symm ▸ h0
      · have e : 2*((i-2)/2)+2 = i := by omega
        simpa only [e] using hl ((i-2)/2) (by omega)
    · rw [forceCut, if_neg h, Set.mem_Ici]
      have e : 2*(i/2)+1 = i := by omega
      simpa only [e] using hh (i/2) (by omega)
  · intro h
    refine ⟨?_, ?_, ?_⟩
    · simpa [forceCut] using h 0 (by omega)
    · intro k hk
      simpa only [forceCut, if_neg (by omega : ¬ (2*k+1) % 2 = 0), Set.mem_Ici] using
        h (2*k+1) (by omega)
    · intro k hk
      simpa only [forceCut, if_pos (by omega : (2*k+2) % 2 = 0), Set.mem_Iic] using
        h (2*k+2) (by omega)

theorem measurableSet_forceSet (L H : ℝ) (m : ℕ) : MeasurableSet (forceSet L H m) := by
  have e : forceSet L H m =
      ⋂ i ∈ Finset.range (1+2*m), (fun w : ℕ → ℝ => w i) ⁻¹' forceCut L H i :=
    forceSet_as_inter (fun i (w : ℕ → ℝ) => w i) L H m
  rw [e]
  exact Finset.measurableSet_biInter _ fun i _ =>
    (measurableSet_forceCut L H i).preimage (measurable_pi_apply i)

theorem forceSet_congr (L H : ℝ) (m : ℕ) :
    ∀ x y : ℕ → ℝ, (∀ l < 1+2*m, x l = y l) → (x ∈ forceSet L H m ↔ y ∈ forceSet L H m) := by
  intro x y he
  simp only [forceSet, Set.mem_setOf_eq]
  refine and_congr ?_ (and_congr ?_ ?_)
  · rw [he 0 (by omega)]
  · refine forall_congr' fun k => forall_congr' fun hk => ?_
    rw [he (2*k+1) (by omega)]
  · refine forall_congr' fun k => forall_congr' fun hk => ?_
    rw [he (2*k+2) (by omega)]

theorem forceSet_pos (hind : iIndepFun X μ) (hid : ∀ i, IdentDistrib (X i) (X 0) μ μ)
    (hL : 0 < μ.real {ω | X 0 ω ≤ L}) (hH : 0 < μ.real {ω | H ≤ X 0 ω}) (m : ℕ) :
    0 < μ.real {ω | (fun i => X i ω) ∈ forceSet L H m} := by
  rw [forceSet_as_inter X, measureReal_def,
    hind.measure_inter_preimage_eq_mul _ (sets := forceCut L H)
      (fun i _ => measurableSet_forceCut L H i), ENNReal.toReal_prod]
  refine Finset.prod_pos fun i _ => ?_
  rw [(hid i).measure_mem_eq (measurableSet_forceCut L H i)]
  unfold forceCut
  split
  · exact hL
  · exact hH

end
#print axioms CyclicResets.exists_forcing_levels
#print axioms CyclicResets.measurableSet_forceSet
#print axioms CyclicResets.forceSet_congr
#print axioms CyclicResets.forceSet_pos
end CyclicResets

namespace CyclicResets
open MeasureTheory ProbabilityTheory

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
  [IsProbabilityMeasure μ] {X : ℕ → Ω → ℝ} {t : ℝ}

/-- Any finite cylinder forcing a strict failure
uniformly over starting states supplies the required geometric step. -/
theorem ar_cylinder_step (hX : iIndepFun X μ) (hm : ∀ i, Measurable (X i))
    (hd : ∀ i, μ.map (X i) = μ.map (X 0))
    (B : ℕ) (A : Set (ℕ → ℝ)) (hA : MeasurableSet A)
    (dep : ∀ x y : ℕ → ℝ, (∀ i < B, x i = y i) → (x ∈ A ↔ y ∈ A))
    (fail : ∀ w ∈ A, ∀ x : ℝ, 0 ≤ x → Reset (ar w t) B x) :
    ∀ n, persist μ X t (B+n) ≤
      (1 - μ.real {ω | (fun i => X i ω) ∈ A}) * persist μ X t n := by
  let W := fun (ω : Ω) (i : ℕ) => X i ω
  have hc : μ.real (W ⁻¹' Aᶜ) = 1 - μ.real {ω | (fun i => X i ω) ∈ A} := by
    rw [Set.preimage_compl, measureReal_compl (hA.preimage (measurable_pi_iff.mpr hm)),
      measureReal_univ_eq_one]
    rfl
  rw [← hc]
  intro n
  have fac := iid_block_factorization hX hm hd id (fun i => n+i) n B
    (fun _ _ _ _ h => h) (fun _ _ _ _ h => Nat.add_left_cancel h)
    (by intro i hi j hj; change i ≠ n+j; omega)
    (surviveSet t n) Aᶜ (measurableSet_surviveSet t n) hA.compl
    (surviveSet_congr t n) (fun x y h => not_congr (dep x y h))
  rw [mul_comm]
  refine le_trans ?_ (le_of_eq fac)
  refine measureReal_mono ?_ (measure_ne_top μ _)
  intro ω h
  change ¬ Reset (ar (W ω) t) (B+n) 0 at h
  constructor
  · rintro ⟨k, hk, hh⟩
    exact h ⟨k, by omega, hh⟩
  · intro ha
    obtain ⟨k, hk, hh⟩ := fail (fun i => X (n+i) ω) ha _
      (ar_state_nonneg (W ω) t (x := 0) le_rfl n)
    exact h ⟨n+k, by omega, (hit_restart _ _ n k).mpr hh⟩

#check CyclicResets.ar_cylinder_step
#print axioms CyclicResets.ar_cylinder_step

omit [IsProbabilityMeasure μ] in
/-- Exact probability of the alternating cylinder, including ties at both cuts. -/
theorem forceSet_mass (hind : iIndepFun X μ) (hm : ∀ i, Measurable (X i))
    (hd : ∀ i, μ.map (X i) = μ.map (X 0)) (L H : ℝ) (m : ℕ) :
    μ.real {ω | (fun i => X i ω) ∈ forceSet L H m} =
      μ.real {ω | X 0 ω ≤ L} * (μ.real {ω | H ≤ X 0 ω} * μ.real {ω | X 0 ω ≤ L}) ^ m := by
  have hid : ∀ i, IdentDistrib (X i) (X 0) μ μ :=
    fun i => ⟨(hm i).aemeasurable, (hm 0).aemeasurable, hd i⟩
  rw [forceSet_as_inter X, measureReal_def,
    hind.measure_inter_preimage_eq_mul _ (sets := forceCut L H)
      (fun i _ => measurableSet_forceCut L H i), ENNReal.toReal_prod]
  induction m with
  | zero =>
    simp only [Nat.mul_zero, Nat.add_zero, Finset.prod_range_one, pow_zero, mul_one]
    rfl
  | succ m ih =>
    rw [show 1+2*(m+1) = (1+2*m)+1+1 by omega, Finset.prod_range_succ,
      Finset.prod_range_succ, ih, (hid _).measure_mem_eq (measurableSet_forceCut L H (1+2*m)),
      (hid _).measure_mem_eq (measurableSet_forceCut L H (1+2*m+1))]
    rw [forceCut, if_neg (by omega : ¬ (1+2*m) % 2 = 0),
      forceCut, if_pos (by omega : (1+2*m+1) % 2 = 0), pow_succ, ← mul_assoc, ← mul_assoc]
    rfl

#check CyclicResets.forceSet_mass
#print axioms CyclicResets.forceSet_mass

private theorem step_of_forcing (hX : iIndepFun X μ) (hm : ∀ i, Measurable (X i))
    (hd : ∀ i, μ.map (X i) = μ.map (X 0))
    (B : ℕ) (A : Set (ℕ → ℝ)) (hA : MeasurableSet A)
    (dep : ∀ x y : ℕ → ℝ, (∀ i < B, x i = y i) → (x ∈ A ↔ y ∈ A))
    (pos : 0 < μ.real {ω | (fun i => X i ω) ∈ A})
    (fail : ∀ w ∈ A, ∀ x : ℝ, 0 ≤ x → Reset (ar w t) B x) :
    ∃ r : ℝ, 0 ≤ r ∧ r < 1 ∧ ∀ n, persist μ X t (B+n) ≤ r * persist μ X t n := by
  refine ⟨_, ?_, sub_lt_self 1 pos, ar_cylinder_step hX hm hd B A hA dep fail⟩
  exact sub_nonneg.mpr measureReal_le_one

theorem ar_forcing_bound (hX : iIndepFun X μ) (hm : ∀ i, Measurable (X i))
    (hd : ∀ i, μ.map (X i) = μ.map (X 0)) (ht : 0 < t) (ht' : t ≤ 1)
    (h : ∃ n, persist μ X t n < 1) :
    ∃ B : ℕ, 0 < B ∧ ∃ r : ℝ, 0 ≤ r ∧ r < 1 ∧
      ∀ n, persist μ X t (B+n) ≤ r * persist μ X t n := by
  rcases ar_failure_cases hX hm hd ht.le h with hneg|⟨hn, hp⟩
  · refine ⟨1, by decide, step_of_forcing hX hm hd 1 {w | w 0 < 0}
      (isOpen_lt (continuous_apply 0) continuous_const).measurableSet ?_ hneg ?_⟩
    · intro x y he
      change x 0 < 0 ↔ y 0 < 0
      rw [he 0 (by decide)]
    · exact fun w hw _ hx => ar_reset_negative_head w ht.le hx (by decide) hw
  have hid : ∀ i, IdentDistrib (X i) (X 0) μ μ :=
    fun i => ⟨(hm i).aemeasurable, (hm 0).aemeasurable, hd i⟩
  obtain ⟨L, H, _, _, hgap, hL, hH⟩ := exists_forcing_levels hid ht hn hp
  obtain ⟨m, hm'⟩ := exists_nat_gt (L / (t*H-L))
  have hcut := (div_lt_iff₀ (sub_pos.mpr hgap)).mp hm'
  refine ⟨1+2*m, by omega, step_of_forcing hX hm hd _ (forceSet L H m)
    (measurableSet_forceSet L H m) (forceSet_congr L H m) (forceSet_pos hX hid hL hH m) ?_⟩
  exact fun w hw _ hx => ar_forcing_block w ht.le ht' hx hcut hw.1 hw.2.1 hw.2.2

theorem ar_tail_summable (hX : iIndepFun X μ) (hm : ∀ i, Measurable (X i))
    (hd : ∀ i, μ.map (X i) = μ.map (X 0)) (ht : 0 < t) (ht' : t ≤ 1)
    (h : ∃ n, persist μ X t n < 1) : Summable (persist μ X t) := by
  obtain ⟨B, _, r, _, hr, step⟩ := ar_forcing_bound hX hm hd ht ht' h
  exact tail_summable _ (fun _ => measureReal_nonneg) B hr step

theorem ar_normalized_tail (hX : iIndepFun X μ) (hm : ∀ i, Measurable (X i))
    (hd : ∀ i, μ.map (X i) = μ.map (X 0)) (ht : 0 < t) (ht' : t ≤ 1)
    (h : ∃ n, persist μ X t n < 1) :
    let p := persist μ X t
    (0 < ∑' i, p i) ∧ (∀ n, 0 ≤ p n / ∑' i, p i) ∧
    HasSum (fun n => p n / ∑' i, p i) 1 :=
  normalize_tail _ (fun _ => measureReal_nonneg) (persist_zero μ X t)
    (ar_tail_summable hX hm hd ht ht' h)

#print axioms CyclicResets.ar_forcing_bound
#print axioms CyclicResets.ar_tail_summable
#print axioms CyclicResets.ar_normalized_tail
end CyclicResets
