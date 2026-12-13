import ResetEvents
import Renewal
import ResetSum

namespace CyclicResets
open PowerSeries

/-- The first-hit renewal recurrence determines the inverse series coefficientwise. -/
theorem renewal_inverse (p u : ℕ → ℝ) (hp : p 0 = 1) (hu : u 0 = 1)
    (recurr : ∀ n : ℕ, u (n+1) = ∑ ij ∈ Finset.antidiagonal n,
      (p ij.1 - p (ij.1+1)) * u ij.2) :
    ((1-X) * PowerSeries.mk p) * PowerSeries.mk u = 1 := by
  let Q0 := PowerSeries.mk (fun i => p i - p (i+1))
  have step : (1-X) * PowerSeries.mk p = 1 - X * Q0 := by
    rw [sub_mul, one_mul]
    apply PowerSeries.ext
    intro n
    cases n with
    | zero =>
      simp only [map_sub, coeff_zero_X_mul, coeff_mk, coeff_zero_one, hp]
    | succ n =>
      simp only [map_sub, coeff_succ_X_mul, Q0, coeff_mk, coeff_one,
        Nat.succ_ne_zero, if_false]
      ring
  rw [step, sub_mul, one_mul, mul_assoc]
  apply PowerSeries.ext
  intro n
  cases n with
  | zero =>
    simp only [map_sub, coeff_zero_X_mul, coeff_mk, coeff_zero_one, hu, sub_zero]
  | succ n =>
    have h : coeff n (Q0 * PowerSeries.mk u) = u (n+1) := by
      rw [coeff_mul, recurr n]
      simp only [Q0, coeff_mk]
    rw [map_sub, coeff_succ_X_mul, h, coeff_mk, sub_self, coeff_one,
      if_neg (Nat.succ_ne_zero n)]

#print axioms CyclicResets.renewal_inverse
end CyclicResets

namespace CyclicResets
open MeasureTheory ProbabilityTheory
noncomputable section

variable {Ω : Type*} [MeasurableSpace Ω]

/-- Probability of survival through n updates, including raw ties. -/
def persist (μ : Measure Ω) (X : ℕ → Ω → ℝ) (t : ℝ) (n : ℕ) : ℝ :=
  μ.real {ω | (fun i => X i ω) ∈ surviveSet t n}

/-- Probability of a strict hit at the last update, with u(0)=1 by convention. -/
def hitMass (μ : Measure Ω) (X : ℕ → Ω → ℝ) (t : ℝ) (j : ℕ) : ℝ :=
  μ.real {ω | (fun i => X i ω) ∈ endSet t j}

variable {μ : Measure Ω} [IsProbabilityMeasure μ] {X : ℕ → Ω → ℝ}

theorem persist_zero (μ : Measure Ω) [IsProbabilityMeasure μ] (X : ℕ → Ω → ℝ) (t : ℝ) :
    persist μ X t 0 = 1 := by simp [persist, surviveSet, Reset]

theorem hitMass_zero (μ : Measure Ω) [IsProbabilityMeasure μ] (X : ℕ → Ω → ℝ) (t : ℝ) :
    hitMass μ X t 0 = 1 := by simp [hitMass, endSet, endsHit]

theorem first_probability (μ : Measure Ω) [IsProbabilityMeasure μ] (hm : ∀ i, Measurable (X i))
    (t : ℝ) (k : ℕ) :
    μ.real {ω | (fun i => X i ω) ∈ firstSet t k} = persist μ X t k - persist μ X t (k+1) := by
  let S := fun n => {ω | (fun i => X i ω) ∈ surviveSet t n}
  have sub : S (k+1) ⊆ S k := by
    intro ω h
    rintro ⟨l, hl, hh⟩
    exact h ⟨l, by omega, hh⟩
  have e : {ω | (fun i => X i ω) ∈ firstSet t k} = S k \ S (k+1) := by
    ext ω
    let G := ar (fun i => X i ω) t
    change (¬ Reset G k 0 ∧ hit G 0 k) ↔ (¬ Reset G k 0 ∧ ¬ ¬ Reset G (k+1) 0)
    rw [not_not]
    constructor
    · exact fun h => ⟨h.1, k, by omega, h.2⟩
    · rintro ⟨h, l, hl, hh⟩
      rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hl) with he|rfl
      · exact (h ⟨l, he, hh⟩).elim
      exact ⟨h, hh⟩
  rw [e]
  exact measureReal_diff sub ((measurableSet_surviveSet t (k+1)).preimage (measurable_pi_iff.mpr hm))

omit [MeasurableSpace Ω] in
private theorem extremes_event (X : ℕ → Ω → ℝ) (t : ℝ) (i j c : ℕ) :
    {ω | extremes (ar (fun l => X l ω) t) i j c} =
    {ω | (fun l => X (wrapIdx i j c l) ω) ∈ firstSet t (c+i) ∧
      (fun l => X (i+1+l) ω) ∈ endSet t j} := by
  ext ω
  exact (extremes_iff _ i j c).trans (and_congr (wrapFirst_iff _ t i j c) Iff.rfl)

theorem measurableSet_extremes (hm : ∀ i, Measurable (X i)) (t : ℝ) (i j c : ℕ) :
    MeasurableSet {ω | extremes (ar (fun l => X l ω) t) i j c} := by
  rw [extremes_event]
  exact ((measurableSet_firstSet t (c+i)).preimage
    (measurable_pi_iff.mpr fun l => hm (wrapIdx i j c l))).inter
    ((measurableSet_endSet t j).preimage (measurable_pi_iff.mpr fun l => hm (i+1+l)))

/-- The suffix and prefix form one ordered block. The independent middle
may be empty. No contraction assumption is needed for a prescribed pair. -/
theorem extremes_probability (hX : iIndepFun X μ) (hm : ∀ i, Measurable (X i))
    (hd : ∀ i, μ.map (X i) = μ.map (X 0)) (t : ℝ) (i j c : ℕ) :
    μ.real {ω | extremes (ar (fun l => X l ω) t) i j c} =
      (persist μ X t (c+i) - persist μ X t (c+i+1)) * hitMass μ X t j := by
  rw [extremes_event, ← first_probability μ hm t (c+i)]
  refine iid_block_factorization hX hm hd (wrapIdx i j c) (fun l => i+1+l)
    (c+i+1) j ?_ ?_ ?_ _ _ (measurableSet_firstSet t (c+i))
    (measurableSet_endSet t j) (firstSet_congr t (c+i)) (endSet_congr t j)
  · intro a ha b hb
    unfold wrapIdx
    split_ifs <;> omega
  · intro a ha b hb
    dsimp
    omega
  · intro a ha b hb
    dsimp [wrapIdx]
    split <;> omega

/-- On a linear word the first hit determines a unique partition.
In this special case we need no coordinate rotation. -/
private theorem split_hit (w : ℕ → ℝ) (t : ℝ) (n : ℕ) :
    w ∈ endSet t (n+1) ↔ ∃ k < n+1, w ∈ firstSet t k ∧
      (fun l => w (k+1+l)) ∈ endSet t (n-k) := by
  classical
  let G := ar w t
  have h : w ∈ endSet t (n+1) ↔ hit G 0 n := by simp [endSet, endsHit, G]
  rw [h]
  constructor
  · intro hn
    have ex : ∃ k, hit G 0 k := ⟨n, hn⟩
    let k := Nat.find ex
    have hk : k ≤ n := Nat.find_min' ex hn
    have hi : hit G 0 k := Nat.find_spec ex
    refine ⟨k, by omega, ⟨?_, hi⟩, (middle_iff G hi (n-k)).mp ?_⟩
    · rintro ⟨l, hl, hh⟩
      exact Nat.find_min ex hl hh
    · rw [Nat.add_sub_of_le hk]
      exact hn
  · rintro ⟨k, hk, ⟨_, hi⟩, hh⟩
    have he := (middle_iff G (i := k) (x := 0) hi (n-k)).mpr hh
    rwa [Nat.add_sub_of_le (Nat.le_of_lt_succ hk)] at he

theorem first_hit_renewal (hX : iIndepFun X μ) (hm : ∀ i, Measurable (X i))
    (hd : ∀ i, μ.map (X i) = μ.map (X 0)) (t : ℝ) (n : ℕ) :
    hitMass μ X t (n+1) = ∑ ij ∈ Finset.antidiagonal n,
      (persist μ X t ij.1 - persist μ X t (ij.1+1)) * hitMass μ X t ij.2 := by
  let W := fun (ω : Ω) (l : ℕ) => X l ω
  let D := fun k : ℕ => {ω | W ω ∈ firstSet t k ∧
    (fun l => X (k+1+l) ω) ∈ endSet t (n-k)}
  have dec : {ω | W ω ∈ endSet t (n+1)} = ⋃ k ∈ Finset.range (n+1), D k := by
    ext ω
    simp only [Set.mem_setOf_eq, Set.mem_iUnion, Finset.mem_range, D, exists_prop]
    exact split_hit (W ω) t n
  have hdj : Set.PairwiseDisjoint (↑(Finset.range (n+1)) : Set ℕ) D := by
    intro a _ b _ hab
    apply Set.disjoint_left.mpr
    intro ω ha hb
    rcases lt_or_gt_of_ne hab with h|h
    · exact hb.1.1 ⟨a, h, ha.1.2⟩
    · exact ha.1.1 ⟨b, h, hb.1.2⟩
  have hme : ∀ k ∈ Finset.range (n+1), MeasurableSet (D k) := by
    intro k _
    exact ((measurableSet_firstSet t k).preimage (measurable_pi_iff.mpr hm)).inter
      ((measurableSet_endSet t (n-k)).preimage (measurable_pi_iff.mpr fun l => hm (k+1+l)))
  change μ.real {ω | W ω ∈ endSet t (n+1)} = _
  rw [dec, measureReal_biUnion_finset hdj hme, Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk]
  apply Finset.sum_congr rfl
  intro k _
  change μ.real (D k) = (persist μ X t k - persist μ X t (k+1)) * hitMass μ X t (n-k)
  rw [← first_probability μ hm]
  refine iid_block_factorization hX hm hd id (fun l => k+1+l) (k+1) (n-k)
    ?_ ?_ ?_ _ _ (measurableSet_firstSet t k) (measurableSet_endSet t (n-k))
    (firstSet_congr t k) (endSet_congr t (n-k))
  · exact fun _ _ _ _ h => h
  · intro a ha b hb
    dsimp
    omega
  · intro a ha b hb
    dsimp
    omega

end
#print axioms CyclicResets.first_probability
#print axioms CyclicResets.measurableSet_extremes
#print axioms CyclicResets.extremes_probability
#print axioms CyclicResets.first_hit_renewal
end CyclicResets

namespace CyclicResets
open MeasureTheory ProbabilityTheory PowerSeries

/-- Logarithmic derivative of the persistence series for iid innovations.
The real series is formal. Its degree n corresponds to a word of length n+1.
No summability, atomlessness or recurrence hypothesis is needed. -/
theorem ar_periodic_coefficient {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
    [IsProbabilityMeasure μ] {Z : ℕ → Ω → ℝ} {t : ℝ}
    (hZ : iIndepFun Z μ) (hm : ∀ i, Measurable (Z i))
    (hd : ∀ i, μ.map (Z i) = μ.map (Z 0)) (ht : 0 ≤ t) (ht' : t ≤ 1) (n : ℕ) :
    let P := PowerSeries.mk (persist μ Z t)
    coeff n (derivative ℝ P * P⁻¹) =
      μ.real {ω | Safe (ar (fun i => Z i ω) t) (n+1)} := by
  let p := persist μ Z t
  let u := hitMass μ Z t
  let P := PowerSeries.mk p
  let U := PowerSeries.mk u
  let W := fun (ω : Ω) (i : ℕ) => Z i ω
  have hp : p 0 = 1 := persist_zero μ Z t
  have hr : ((1-X)*P)*U = 1 :=
    renewal_inverse p u hp (hitMass_zero μ Z t) (first_hit_renewal hZ hm hd t)
  have hc : constantCoeff P ≠ 0 := by
    change p 0 ≠ 0
    rw [hp]
    exact one_ne_zero
  have hi : P⁻¹ = (1-X)*U := by
    apply (PowerSeries.inv_eq_iff_mul_eq_one hc).mpr
    calc
      _ = ((1-X)*P)*U := by ring
      _ = 1 := hr
  have e := renewal_coefficient P U hr n
  have s := measureReal_not_safe μ W ht ht' (fun k => p k - p (k+1)) u
    (measurableSet_extremes hm t) (extremes_probability hZ hm hd t) n
  have hme := measurableSet_not_safe W ht ht' (measurableSet_extremes hm t) n
  have hs := measureReal_add_measureReal_compl (μ := μ) hme
  rw [measureReal_univ_eq_one] at hs
  have ec : {ω | ¬ Safe (ar (W ω) t) (n+1)}ᶜ =
      {ω | Safe (ar (W ω) t) (n+1)} := by ext ω; exact not_not
  rw [ec, s, add_comm] at hs
  change coeff n (derivative ℝ P * P⁻¹) = μ.real {ω | Safe (ar (W ω) t) (n+1)}
  rw [hi]
  simp only [P, U, coeff_mk] at e
  apply add_right_cancel (e.trans hs.symm)

#print axioms CyclicResets.ar_periodic_coefficient
end CyclicResets
