import CyclicResets

namespace CyclicResets
noncomputable section

open MeasureTheory

variable {Ω : Type*}

private lemma sum_ar_lip (w : ℕ → ℝ) {t : ℝ} (ht : 0 ≤ t) (ht' : t ≤ 1) :
    ∀ i u v, |ar w t i u - ar w t i v| ≤ |u-v| := by
  intro i u v
  have e : ar w t i u - ar w t i v = t * (v-u) := by unfold ar; ring
  rw [e, abs_mul, abs_of_nonneg ht, abs_sub_comm v u]
  exact mul_le_of_le_one_left (abs_nonneg _) ht'

/-- For p = (k,j), c is the number of updates following the last hit.
The first hit is then at k-c, and the two hits are j updates apart. -/
private def offsetEvent (W : Ω → ℕ → ℝ) (t : ℝ) (p : ℕ × ℕ) (c : ℕ) : Set Ω :=
  {ω | extremes (ar (W ω) t) (p.1-c) p.2 c}

private def rowEvent (W : Ω → ℕ → ℝ) (t : ℝ) (p : ℕ × ℕ) : Set Ω :=
  ⋃ c ∈ Finset.range (p.1+1), offsetEvent W t p c

private lemma not_safe_union (W : Ω → ℕ → ℝ) {t : ℝ} (ht : 0 ≤ t) (ht' : t ≤ 1)
    (n : ℕ) :
    {ω | ¬ Safe (ar (W ω) t) (n+1)} =
      ⋃ p ∈ Finset.antidiagonal n, rowEvent W t p := by
  ext ω
  simp only [rowEvent, offsetEvent, Set.mem_iUnion, exists_prop, Set.mem_setOf_eq,
    Finset.mem_antidiagonal, Finset.mem_range]
  constructor
  · intro hn
    obtain ⟨i, j, c, len, he⟩ := (extremes_cover (ar (W ω) t) (n+1)).mp
      ((ar_dichotomy (W ω) ht ht' n).mp hn).exists
    refine ⟨(c+i, j), ?_, c, ?_, ?_⟩
    · change c+i+j = n
      omega
    · change c < c+i+1
      omega
    · change extremes (ar (W ω) t) (c+i-c) j c
      rw [show c+i-c = i by omega]
      exact he
  · rintro ⟨p, hp, c, hc, he⟩
    obtain ⟨x, cx, rx⟩ := (extremes_cover (ar (W ω) t) (n+1)).mpr
      ⟨p.1-c, p.2, c, by omega, he⟩
    exact (ar_dichotomy (W ω) ht ht' n).mpr
      ⟨x, ⟨cx, rx⟩, fun y hy => (reset_unique (sum_ar_lip (W ω) ht ht') cx hy.1 rx).symm⟩

private lemma offsetEvent_unique (W : Ω → ℕ → ℝ) {t : ℝ} (ht : 0 ≤ t) (ht' : t ≤ 1)
    {n : ℕ} {p r : ℕ × ℕ} {c d : ℕ} {ω : Ω}
    (hp : p ∈ Finset.antidiagonal n) (hr : r ∈ Finset.antidiagonal n)
    (hc : c ∈ Finset.range (p.1+1)) (hd : d ∈ Finset.range (r.1+1))
    (h : ω ∈ offsetEvent W t p c) (h' : ω ∈ offsetEvent W t r d) :
    p = r ∧ c = d := by
  rw [Finset.mem_antidiagonal] at hp hr
  rw [Finset.mem_range] at hc hd
  change extremes (ar (W ω) t) (p.1-c) p.2 c at h
  change extremes (ar (W ω) t) (r.1-d) r.2 d at h'
  obtain ⟨_, hj, he⟩ := extremes_unique (ar (W ω) t) (sum_ar_lip (W ω) ht ht')
    (i := p.1-c) (j := p.2) (c := c) (a := r.1-d) (b := r.2) (d := d)
    (by omega) h h'
  exact ⟨Prod.ext (by omega) hj, he⟩

variable [MeasurableSpace Ω]

private lemma rowEvent_measurable (W : Ω → ℕ → ℝ) {t : ℝ}
    (me : ∀ i j c, MeasurableSet {ω | extremes (ar (W ω) t) i j c}) (p : ℕ × ℕ) :
    MeasurableSet (rowEvent W t p) := by
  unfold rowEvent
  exact (Finset.range (p.1+1)).measurableSet_biUnion fun c _ => me (p.1-c) p.2 c

theorem measurableSet_not_safe (W : Ω → ℕ → ℝ) {t : ℝ} (ht : 0 ≤ t) (ht' : t ≤ 1)
    (me : ∀ i j c, MeasurableSet {ω | extremes (ar (W ω) t) i j c}) (n : ℕ) :
    MeasurableSet {ω | ¬ Safe (ar (W ω) t) (n+1)} := by
  rw [not_safe_union W ht ht' n]
  exact (Finset.antidiagonal n).measurableSet_biUnion fun p _ => rowEvent_measurable W me p

/-- Summing over the offsets in a row contributes exactly k+1 copies of q k * u j. -/
theorem measureReal_not_safe (μ : Measure Ω) [IsProbabilityMeasure μ] (W : Ω → ℕ → ℝ)
    {t : ℝ} (ht : 0 ≤ t) (ht' : t ≤ 1) (q u : ℕ → ℝ)
    (me : ∀ i j c, MeasurableSet {ω | extremes (ar (W ω) t) i j c})
    (pe : ∀ i j c, μ.real {ω | extremes (ar (W ω) t) i j c} = q (c+i) * u j)
    (n : ℕ) :
    μ.real {ω | ¬ Safe (ar (W ω) t) (n+1)} =
      ∑ ij ∈ Finset.antidiagonal n, q ij.1 * ((ij.1 : ℝ)+1) * u ij.2 := by
  have rows : Set.PairwiseDisjoint (↑(Finset.antidiagonal n)) (rowEvent W t) := by
    intro p hp r hr ne
    apply Set.disjoint_left.mpr
    intro ω h h'
    simp only [rowEvent, Set.mem_iUnion, exists_prop] at h h'
    obtain ⟨c, hc, h⟩ := h
    obtain ⟨d, hd, h'⟩ := h'
    exact ne (offsetEvent_unique W ht ht' (n := n) hp hr hc hd h h').1
  rw [not_safe_union W ht ht' n, measureReal_biUnion_finset (μ := μ) rows
    (fun p _ => rowEvent_measurable W me p)]
  refine Finset.sum_congr rfl ?_
  intro p hp
  have offsets : Set.PairwiseDisjoint (↑(Finset.range (p.1+1))) (offsetEvent W t p) := by
    intro c hc d hd ne
    apply Set.disjoint_left.mpr
    intro ω h h'
    exact ne (offsetEvent_unique W ht ht' hp hp hc hd h h').2
  unfold rowEvent
  rw [measureReal_biUnion_finset (μ := μ) offsets (fun c _ => me (p.1-c) p.2 c)]
  calc
    _ = ∑ _c ∈ Finset.range (p.1+1), q p.1 * u p.2 := by
      refine Finset.sum_congr rfl ?_
      intro c hc
      rw [Finset.mem_range] at hc
      unfold offsetEvent
      rw [pe, show c+(p.1-c) = p.1 by omega]
    _ = _ := by
      rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul, Nat.cast_add, Nat.cast_one]
      ring

end
#print axioms CyclicResets.measurableSet_not_safe
#print axioms CyclicResets.measureReal_not_safe
end CyclicResets
