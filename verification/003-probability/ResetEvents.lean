import CyclicResets

namespace CyclicResets
noncomputable section

def firstSet (t : ℝ) (k : ℕ) : Set (ℕ → ℝ) :=
  {w | ¬ Reset (ar w t) k 0 ∧ hit (ar w t) 0 k}

def endSet (t : ℝ) (j : ℕ) : Set (ℕ → ℝ) :=
  {w | endsHit (ar w t) j}

def surviveSet (t : ℝ) (n : ℕ) : Set (ℕ → ℝ) :=
  {w | ¬ Reset (ar w t) n 0}

private lemma event_hit_measurable (t : ℝ) (k : ℕ) :
    MeasurableSet {w : ℕ → ℝ | hit (ar w t) 0 k} := by
  have hc : Continuous (fun w : ℕ → ℝ => orbit (ar w t) 0 k) := by
    induction k with
    | zero => exact continuous_const
    | succ k ih =>
      change Continuous (fun w : ℕ → ℝ => max (w k - t * orbit (ar w t) 0 k) 0)
      exact ((continuous_apply k).sub (continuous_const.mul ih)).max continuous_const
  change MeasurableSet {w : ℕ → ℝ | w k - t * orbit (ar w t) 0 k < 0}
  exact (isOpen_lt ((continuous_apply k).sub (continuous_const.mul hc))
    continuous_const).measurableSet

theorem measurableSet_surviveSet (t : ℝ) (n : ℕ) : MeasurableSet (surviveSet t n) := by
  induction n with
  | zero =>
    have e : surviveSet t 0 = Set.univ := by ext w; simp [surviveSet, Reset]
    rw [e]
    exact MeasurableSet.univ
  | succ n ih =>
    have e : surviveSet t (n+1) =
        surviveSet t n ∩ {w : ℕ → ℝ | hit (ar w t) 0 n}ᶜ := by
      ext w
      change (¬ Reset (ar w t) (n+1) 0) ↔ ¬ Reset (ar w t) n 0 ∧ ¬ hit (ar w t) 0 n
      constructor
      · intro h
        exact ⟨fun ⟨l, hl, hh⟩ => h ⟨l, by omega, hh⟩, fun hh => h ⟨n, by omega, hh⟩⟩
      · rintro ⟨hs, hn⟩ ⟨l, hl, hh⟩
        rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hl) with h | rfl
        · exact hs ⟨l, h, hh⟩
        · exact hn hh
    rw [e]
    exact ih.inter (event_hit_measurable t n).compl

theorem measurableSet_firstSet (t : ℝ) (k : ℕ) : MeasurableSet (firstSet t k) :=
  (measurableSet_surviveSet t k).inter (event_hit_measurable t k)

theorem measurableSet_endSet (t : ℝ) (j : ℕ) : MeasurableSet (endSet t j) := by
  cases j with
  | zero =>
    have e : endSet t 0 = Set.univ := by ext w; simp [endSet, endsHit]
    rw [e]
    exact MeasurableSet.univ
  | succ l =>
    have e : endSet t (l+1) = {w : ℕ → ℝ | hit (ar w t) 0 l} := by
      ext w
      simp [endSet, endsHit]
    rw [e]
    exact event_hit_measurable t l

private lemma event_orbit_prefix (F H : ℕ → ℝ → ℝ) (x : ℝ) {n : ℕ}
    (h : ∀ l < n, F l = H l) : orbit F x n = orbit H x n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [orbit, orbit, h n (by omega), ih (fun l hl => h l (by omega))]

private lemma event_hit_prefix (F H : ℕ → ℝ → ℝ) (x : ℝ) {k : ℕ}
    (h : ∀ l < k+1, F l = H l) : hit F x k ↔ hit H x k := by
  have e : orbit F x k = orbit H x k :=
    event_orbit_prefix F H x (fun l hl => h l (by omega))
  unfold hit
  rw [h k (by omega), e]

private lemma event_reset_prefix (F H : ℕ → ℝ → ℝ) (x : ℝ) {n : ℕ}
    (h : ∀ l < n, F l = H l) : Reset F n x ↔ Reset H n x := by
  have e : ∀ k < n, hit F x k ↔ hit H x k := by
    intro k hk
    exact event_hit_prefix F H x (fun l hl => h l (by omega))
  constructor
  · rintro ⟨k, hk, hh⟩
    exact ⟨k, hk, (e k hk).mp hh⟩
  · rintro ⟨k, hk, hh⟩
    exact ⟨k, hk, (e k hk).mpr hh⟩

private lemma event_ar_prefix (t : ℝ) (x y : ℕ → ℝ) {n : ℕ}
    (h : ∀ l < n, x l = y l) : ∀ l < n, ar x t l = ar y t l := by
  intro l hl
  funext u
  simp only [ar, h l hl]

theorem firstSet_congr (t : ℝ) (k : ℕ) :
    ∀ x y : ℕ → ℝ, (∀ l < k+1, x l = y l) → (x ∈ firstSet t k ↔ y ∈ firstSet t k) := by
  intro x y h
  have e := event_ar_prefix t x y h
  exact and_congr (not_congr (event_reset_prefix (ar x t) (ar y t) 0
    (n := k) (fun l hl => e l (by omega)))) (event_hit_prefix _ _ 0 e)

theorem endSet_congr (t : ℝ) (j : ℕ) :
    ∀ x y : ℕ → ℝ, (∀ l < j, x l = y l) → (x ∈ endSet t j ↔ y ∈ endSet t j) := by
  intro x y h
  cases j with
  | zero => exact iff_of_true (Or.inl rfl) (Or.inl rfl)
  | succ l =>
    simpa [endSet, endsHit] using
      (event_hit_prefix (ar x t) (ar y t) 0 (k := l) (event_ar_prefix t x y h))

theorem surviveSet_congr (t : ℝ) (n : ℕ) :
    ∀ x y : ℕ → ℝ, (∀ l < n, x l = y l) → (x ∈ surviveSet t n ↔ y ∈ surviveSet t n) := by
  intro x y h
  exact not_congr (event_reset_prefix _ _ 0 (event_ar_prefix t x y h))

def wrapIdx (i j c : ℕ) (l : ℕ) := if l < c then i+1+j+l else l-c

private lemma event_no_reset_add (F : ℕ → ℝ → ℝ) (x : ℝ) (a b : ℕ) :
    (¬ Reset F (a+b) x) ↔ ¬ Reset F a x ∧ ¬ Reset (shiftF F a) b (orbit F x a) := by
  constructor
  · intro hn
    constructor
    · rintro ⟨k, hk, hh⟩
      exact hn ⟨k, by omega, hh⟩
    · rintro ⟨k, hk, hh⟩
      exact hn ⟨a+k, by omega, (hit_restart F x a k).mpr hh⟩
  · rintro ⟨ha, hb⟩ ⟨k, hk, hh⟩
    by_cases h : k < a
    · exact ha ⟨k, h, hh⟩
    · refine hb ⟨k-a, by omega, (hit_restart F x a (k-a)).mp ?_⟩
      rw [show a+(k-a) = k by omega]
      exact hh

theorem wrapFirst_iff (w : ℕ → ℝ) (t : ℝ) (i j c : ℕ) :
    wrapFirst (ar w t) i j c ↔ (fun l => w (wrapIdx i j c l)) ∈ firstSet t (c+i) := by
  let A := ar (fun l => w (wrapIdx i j c l)) t
  let T := shiftF (ar w t) (i+1+j)
  have pre : ∀ l < c, A l = T l := by
    intro l hl
    funext u
    simp [A, T, ar, shiftF, wrapIdx, hl]
  have tail : shiftF A c = ar w t := by
    funext l u
    simp [shiftF, A, ar, wrapIdx, show ¬ c+l < c by omega]
  change (¬ Reset T c 0 ∧ ¬ Reset (ar w t) i (orbit T 0 c) ∧ hit (ar w t) (orbit T 0 c) i) ↔
    ¬ Reset A (c+i) 0 ∧ hit A 0 (c+i)
  rw [event_no_reset_add A 0 c i, hit_restart A 0 c i, tail,
    event_orbit_prefix A T 0 pre, event_reset_prefix A T 0 pre]
  exact and_assoc.symm

end
#print axioms CyclicResets.measurableSet_firstSet
#print axioms CyclicResets.measurableSet_endSet
#print axioms CyclicResets.measurableSet_surviveSet
#print axioms CyclicResets.firstSet_congr
#print axioms CyclicResets.endSet_congr
#print axioms CyclicResets.surviveSet_congr
#print axioms CyclicResets.wrapFirst_iff
end CyclicResets

namespace CyclicResets

open MeasureTheory ProbabilityTheory

/-! A cylinder event on the sequence can be tested on a finite vector by
padding with zeros. This also works for the empty prefix. -/
private lemma iid_cylinder (m : ℕ) (A : Set (ℕ → ℝ)) (hA : MeasurableSet A)
    (dA : ∀ x y : ℕ → ℝ, (∀ i < m, x i = y i) → (x ∈ A ↔ y ∈ A)) :
    ∃ C : Set (Fin m → ℝ), MeasurableSet C ∧
      ∀ x : ℕ → ℝ, x ∈ A ↔ (fun i : Fin m => x i.val) ∈ C := by
  let pad : (Fin m → ℝ) → ℕ → ℝ := fun v i => if h : i < m then v ⟨i, h⟩ else 0
  have hp : Measurable pad := by
    apply measurable_pi_iff.mpr
    intro i
    by_cases h : i < m
    · simp only [pad, dif_pos h]
      exact measurable_pi_apply (X := fun _ : Fin m => ℝ) ⟨i, h⟩
    · simp only [pad, dif_neg h]
      exact measurable_const
  refine ⟨pad ⁻¹' A, hA.preimage hp, fun x => ?_⟩
  apply dA x (pad (fun i : Fin m => x i.val))
  intro i hi
  simp only [pad, dif_pos hi]

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω} [IsProbabilityMeasure μ]
    {X : ℕ → Ω → ℝ}

private lemma iid_prefix_mass (hX : iIndepFun X μ) (hm : ∀ i, Measurable (X i))
    (hd : ∀ i, μ.map (X i) = μ.map (X 0))
    {m : ℕ} (e : Fin m → ℕ) (he : Function.Injective e)
    (C : Set (Fin m → ℝ)) (hC : MeasurableSet C) :
    μ ((fun ω i => X (e i) ω) ⁻¹' C) =
      μ ((fun ω (i : Fin m) => X i.val ω) ⁻¹' C) := by
  have law (k : Fin m → ℕ) (hk : Function.Injective k) :
      μ.map (fun ω i => X (k i) ω) = Measure.pi (fun _ : Fin m => μ.map (X 0)) := by
    have h := (iIndepFun_iff_map_fun_eq_pi_map (μ := μ)
      (β := fun _ : Fin m => ℝ) (f := fun i => X (k i))
      (fun i => (hm (k i)).aemeasurable)).mp (hX.precomp hk)
    exact h.trans (congrArg (fun p : Fin m → Measure ℝ => Measure.pi p)
      (funext fun i => hd (k i)))
  have hu : Measurable (fun ω i => X (e i) ω) :=
    measurable_pi_iff.mpr fun i => hm (e i)
  have hv : Measurable (fun ω (i : Fin m) => X i.val ω) :=
    measurable_pi_iff.mpr fun i => hm i.val
  rw [← Measure.map_apply hu hC, ← Measure.map_apply hv hC, law e he,
    law (fun i => i.val) (fun _ _ h => Fin.ext h)]

omit [IsProbabilityMeasure μ] in
private lemma iid_disjoint_vectors (hX : iIndepFun X μ) (hm : ∀ i, Measurable (X i))
    {m n : ℕ} (e : Fin m → ℕ) (k : Fin n → ℕ) (dis : ∀ i j, e i ≠ k j) :
    IndepFun (fun ω i => X (e i) ω) (fun ω j => X (k j) ω) μ := by
  let S := Finset.univ.image e
  let T := Finset.univ.image k
  have hST : Disjoint S T := by
    apply Finset.disjoint_left.mpr
    intro a ha hb
    obtain ⟨i, _, hi⟩ := Finset.mem_image.mp ha
    obtain ⟨j, _, hj⟩ := Finset.mem_image.mp hb
    exact dis i j (hi.trans hj.symm)
  let u : Fin m → S := fun i => ⟨e i, Finset.mem_image.mpr ⟨i, Finset.mem_univ _, rfl⟩⟩
  let v : Fin n → T := fun j => ⟨k j, Finset.mem_image.mpr ⟨j, Finset.mem_univ _, rfl⟩⟩
  have hu : Measurable (fun (x : S → ℝ) (i : Fin m) => x (u i)) :=
    measurable_pi_iff.mpr fun i => measurable_pi_apply (X := fun _ : S => ℝ) (u i)
  have hv : Measurable (fun (x : T → ℝ) (j : Fin n) => x (v j)) :=
    measurable_pi_iff.mpr fun j => measurable_pi_apply (X := fun _ : T => ℝ) (v j)
  exact (hX.indepFun_finset S T hST hm).comp hu hv

/-- Two cylinder events evaluated on disjoint lists of distinct iid coordinates
have joint probability equal to the product of their original probabilities. -/
theorem iid_block_factorization (hX : iIndepFun X μ) (hm : ∀ i, Measurable (X i))
    (hd : ∀ i, μ.map (X i) = μ.map (X 0)) (f g : ℕ → ℕ) (m n : ℕ)
    (hf : ∀ i < m, ∀ j < m, f i = f j → i = j)
    (hg : ∀ i < n, ∀ j < n, g i = g j → i = j)
    (dis : ∀ i < m, ∀ j < n, f i ≠ g j)
    (A B : Set (ℕ → ℝ)) (hA : MeasurableSet A) (hB : MeasurableSet B)
    (dA : ∀ x y : ℕ → ℝ, (∀ i < m, x i = y i) → (x ∈ A ↔ y ∈ A))
    (dB : ∀ x y : ℕ → ℝ, (∀ i < n, x i = y i) → (x ∈ B ↔ y ∈ B)) :
    μ.real {ω | (fun i => X (f i) ω) ∈ A ∧ (fun i => X (g i) ω) ∈ B} =
      μ.real {ω | (fun i => X i ω) ∈ A} * μ.real {ω | (fun i => X i ω) ∈ B} := by
  obtain ⟨C, hC, ec⟩ := iid_cylinder m A hA dA
  obtain ⟨D, hD, ed⟩ := iid_cylinder n B hB dB
  let e : Fin m → ℕ := fun i => f i.val
  let k : Fin n → ℕ := fun j => g j.val
  have he : Function.Injective e := fun i j h => Fin.ext (hf _ i.isLt _ j.isLt h)
  have hk : Function.Injective k := fun i j h => Fin.ext (hg _ i.isLt _ j.isLt h)
  have hind := iid_disjoint_vectors hX hm e k (fun i j => dis _ i.isLt _ j.isLt)
  have hab : {ω | (fun i => X (f i) ω) ∈ A ∧ (fun i => X (g i) ω) ∈ B} =
      ((fun ω i => X (e i) ω) ⁻¹' C) ∩ ((fun ω j => X (k j) ω) ⁻¹' D) :=
    Set.ext fun ω => and_congr (ec (fun i => X (f i) ω)) (ed (fun i => X (g i) ω))
  have ha : {ω | (fun i => X i ω) ∈ A} = (fun ω (i : Fin m) => X i.val ω) ⁻¹' C :=
    Set.ext fun ω => ec (fun i => X i ω)
  have hb : {ω | (fun i => X i ω) ∈ B} = (fun ω (j : Fin n) => X j.val ω) ⁻¹' D :=
    Set.ext fun ω => ed (fun i => X i ω)
  rw [hab, ha, hb]
  simp only [measureReal_def, hind.measure_inter_preimage_eq_mul C D hC hD,
    iid_prefix_mass hX hm hd e he C hC, iid_prefix_mass hX hm hd k hk D hD, ENNReal.toReal_mul]

#print axioms CyclicResets.iid_block_factorization

end CyclicResets
