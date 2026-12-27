module

public import Sahbi.Model

@[expose] public section

namespace Sahbi

open Finset
open scoped Classical

variable {V : Type} {k : ℕ} {R : V → V → Prop} {A B : Finset V}
  {c : V → Fin k} {v : V}

def DegBound (R : V → V → Prop) (d : ℕ) : Prop :=
  ∀ (T : Finset V) (x : V), (T.filter (R x)).card ≤ d

def hits (A : Finset V) (c : V → Fin k) : Prop :=
  ∀ i, ∃ x ∈ A, c x = i

noncomputable def different (R : V → V → Prop) (A : Finset V)
    (c : V → Fin k) (v : V) : ℕ :=
  (A.filter fun w => R v w ∧ c w ≠ c v).card

def feasible (R : V → V → Prop) (A : Finset V) (c : V → Fin k) : Prop :=
  hits A c ∧ ∀ v ∈ A,
    different R A c v ≤ 1 ∨
    (different R A c v ≤ 2 ∧ ∃ w ∈ A, R v w ∧ c w = c v)

def reduced (R : V → V → Prop) (A : Finset V) (c : V → Fin k) : Prop :=
  hits A c ∧ ∀ v ∈ A,
    ((A.filter (R v)).card ≤ 1 ∧ ∀ w ∈ A, c w = c v → w = v) ∨
    ((A.filter (R v)).card = 3 ∧ ∃ w ∈ A, R v w ∧ c w = c v ∧
      ∀ z ∈ A, c z = c v → z = v ∨ z = w)

theorem split_degree (R : V → V → Prop) (A : Finset V)
    (c : V → Fin k) (v : V) :
    (A.filter (fun w => R v w ∧ c w = c v)).card + different R A c v =
      (A.filter (R v)).card := by
  simpa only [different, filter_filter] using
    (card_filter_add_card_filter_not (s := A.filter (R v)) (fun w => c w = c v))

theorem open_counts (hir : ∀ v, ¬ R v v) (hv : v ∈ A)
    (hc : 2 * (A.filter (fun w => (v = w ∨ R v w) ∧ c w = c v)).card ≥
      (A.filter (fun w => v = w ∨ R v w)).card) :
    different R A c v ≤ (A.filter (fun w => R v w ∧ c w = c v)).card + 1 := by
  have he : A.filter (fun w => v = w ∨ R v w) = insert v (A.filter (R v)) := by
    ext w
    by_cases hw : w = v
    · subst w
      simp [hv]
    · simp [hw, Ne.symm hw]
  have hs : A.filter (fun w => (v = w ∨ R v w) ∧ c w = c v) =
      insert v (A.filter (fun w => R v w ∧ c w = c v)) := by
    ext w
    by_cases hw : w = v
    · subst w
      simp [hv]
    · simp [hw, Ne.symm hw]
  rw [he, hs, card_insert_of_notMem (by simp [hir v]),
    card_insert_of_notMem (by simp [hir v])] at hc
  have h := split_degree R A c v
  omega

theorem feasible_of_coloring (hir : ∀ v, ¬ R v v) (hd : DegBound R 4)
    (h : k ∈ Colors R) : ∃ (A : Finset V) (c : V → Fin k), feasible R A c := by
  obtain ⟨hk, A, f, hf, hc⟩ := h
  let c : V → Fin k := fun x => if hx : x ∈ A then f ⟨x, hx⟩ else ⟨0, hk⟩
  have hfc (x : A) : c x.val = f x := by simp [c, x.property]
  refine ⟨A, c, ?_, ?_⟩
  · intro i
    obtain ⟨x, hx⟩ := hf i
    exact ⟨x.val, x.property, (hfc x).trans hx⟩
  intro v hv
  have hcl : 2 * (A.filter (fun w => (v = w ∨ R v w) ∧ c w = c v)).card ≥
      (A.filter (fun w => v = w ∨ R v w)).card := by
    rw [← count_attach A, ← count_attach A]
    simpa only [hfc, show c v = f ⟨v, hv⟩ from hfc ⟨v, hv⟩] using hc ⟨v, hv⟩
  have hs := open_counts hir hv hcl
  have hdeg := hd A v
  have hsum := split_degree R A c v
  by_cases h1 : different R A c v ≤ 1
  · exact Or.inl h1
  refine Or.inr ⟨by omega, ?_⟩
  have hpos : 0 < (A.filter (fun w => R v w ∧ c w = c v)).card := by omega
  obtain ⟨w, hw⟩ := card_pos.mp hpos
  exact ⟨w, mem_filter.mp hw⟩

theorem different_mono (h : B ⊆ A) (R : V → V → Prop)
    (c : V → Fin k) (x : V) : different R B c x ≤ different R A c x :=
  card_le_card (filter_subset_filter _ h)

theorem retain_fiber (h : feasible R A c) (hB : B ⊆ A) (hv : v ∈ B)
    (hrest : ∀ z ∈ A, c z ≠ c v → z ∈ B)
    (hkeep : ∀ z ∈ B, c z = c v →
      different R B c z ≤ 1 ∨
      (different R B c z ≤ 2 ∧ ∃ w ∈ B, R z w ∧ c w = c z)) :
    feasible R B c := by
  constructor
  · intro i
    by_cases hi : c v = i
    · exact ⟨v, hv, hi⟩
    obtain ⟨z, hz, he⟩ := h.1 i
    exact ⟨z, hrest z hz (fun h' => hi (h'.symm.trans he)), he⟩
  · intro z hz
    by_cases he : c z = c v
    · exact hkeep z hz he
    have hm := different_mono hB R c z
    rcases h.2 z (hB hz) with h1 | ⟨h2, w, hw, hr, hc⟩
    · exact Or.inl (hm.trans h1)
    · exact Or.inr ⟨hm.trans h2, w, hrest w hw (fun h' => he (hc.symm.trans h')), hr, hc⟩

theorem minimal_single (h : feasible R A c)
    (hmin : ∀ B ⊆ A, feasible R B c → A.card ≤ B.card)
    (hv : v ∈ A) (hd : different R A c v ≤ 1) :
    ∀ w ∈ A, c w = c v → w = v := by
  let B := A.filter (fun z => c z ≠ c v ∨ z = v)
  have hB : B ⊆ A := filter_subset _ _
  have hvB : v ∈ B := mem_filter.mpr ⟨hv, Or.inr rfl⟩
  have hb : feasible R B c := by
    refine retain_fiber h hB hvB (fun z hz hne => mem_filter.mpr ⟨hz, Or.inl hne⟩) ?_
    intro z hz he
    have heq : z = v := (mem_filter.mp hz).2.resolve_left (not_not.mpr he)
    subst z
    exact Or.inl ((different_mono hB R c v).trans hd)
  have heq := eq_of_subset_of_card_le hB (hmin B hB hb)
  intro w hw he
  have hwB : w ∈ B := heq.symm ▸ hw
  exact (mem_filter.mp hwB).2.resolve_left (not_not.mpr he)

theorem minimal_pair (hsym : ∀ {x y}, R x y → R y x) (h : feasible R A c)
    (hmin : ∀ B ⊆ A, feasible R B c → A.card ≤ B.card)
    (hv : v ∈ A) {w : V} (hw : w ∈ A) (hr : R v w) (hc : c w = c v) :
    ∀ z ∈ A, c z = c v → z = v ∨ z = w := by
  let B := A.filter (fun z => c z ≠ c v ∨ z = v ∨ z = w)
  have hB : B ⊆ A := filter_subset _ _
  have hvB : v ∈ B := mem_filter.mpr ⟨hv, Or.inr (Or.inl rfl)⟩
  have hwB : w ∈ B := mem_filter.mpr ⟨hw, Or.inr (Or.inr rfl)⟩
  have hb : feasible R B c := by
    refine retain_fiber h hB hvB (fun z hz hne => mem_filter.mpr ⟨hz, Or.inl hne⟩) ?_
    intro z hz he
    have h2 : different R A c z ≤ 2 := by
      rcases h.2 z (hB hz) with h1 | h2
      · omega
      · exact h2.1
    refine Or.inr ⟨(different_mono hB R c z).trans h2, ?_⟩
    rcases (mem_filter.mp hz).2.resolve_left (not_not.mpr he) with rfl | rfl
    · exact ⟨w, hwB, hr, hc⟩
    · exact ⟨v, hvB, hsym hr, hc.symm⟩
  have heq := eq_of_subset_of_card_le hB (hmin B hB hb)
  intro z hz he
  have hzB : z ∈ B := heq.symm ▸ hz
  exact (mem_filter.mp hzB).2.resolve_left (not_not.mpr he)

theorem reduce_minimum (hir : ∀ v, ¬ R v v) (hsym : ∀ {x y}, R x y → R y x)
    (h : feasible R A c) (hmin : ∀ B ⊆ A, feasible R B c → A.card ≤ B.card) :
    reduced R A c := by
  refine ⟨h.1, ?_⟩
  intro v hv
  have hsum := split_degree R A c v
  by_cases h1 : different R A c v ≤ 1
  · have hu := minimal_single h hmin hv h1
    have he : A.filter (fun w => R v w ∧ c w = c v) = ∅ := by
      apply eq_empty_iff_forall_notMem.mpr
      intro w hw
      obtain ⟨hw, hr, hc⟩ := mem_filter.mp hw
      exact hir v ((hu w hw hc) ▸ hr)
    rw [he, card_empty] at hsum
    exact Or.inl ⟨by omega, hu⟩
  · obtain ⟨h2, w, hw, hr, hc⟩ := (h.2 v hv).resolve_left h1
    have hu := minimal_pair hsym h hmin hv hw hr hc
    have he : A.filter (fun z => R v z ∧ c z = c v) = {w} := by
      ext z
      constructor
      · intro hz
        obtain ⟨hz, hrz, hcz⟩ := mem_filter.mp hz
        exact mem_singleton.mpr ((hu z hz hcz).resolve_left (fun h' => hir v (h' ▸ hrz)))
      · intro hz
        rw [mem_singleton.mp hz]
        exact mem_filter.mpr ⟨hw, hr, hc⟩
    rw [he, card_singleton] at hsum
    exact Or.inr ⟨by omega, w, hw, hr, hc, hu⟩

theorem reduction (hir : ∀ v, ¬ R v v) (hsym : ∀ {x y}, R x y → R y x)
    (hd : DegBound R 4) (h : k ∈ Colors R) :
    ∃ (T : Finset V) (c : V → Fin k), reduced R T c := by
  obtain ⟨A, c, ha⟩ := feasible_of_coloring hir hd h
  let F := A.powerset.filter (fun T => feasible R T c)
  have hF : F.Nonempty := ⟨A, mem_filter.mpr ⟨mem_powerset.mpr (Subset.rfl), ha⟩⟩
  obtain ⟨T, ht, hm⟩ := F.exists_min_image card hF
  obtain ⟨hsub, hT⟩ := mem_filter.mp ht
  refine ⟨T, c, reduce_minimum hir hsym hT ?_⟩
  intro B hB hb
  exact hm B (mem_filter.mpr ⟨mem_powerset.mpr (hB.trans (mem_powerset.mp hsub)), hb⟩)

theorem degree_two (hir : ∀ v, ¬ R v v) (hsym : ∀ {x y}, R x y → R y x)
    (hd : DegBound R 2) (h : k ∈ Colors R) : k ∈ Diss R := by
  have hd4 : DegBound R 4 := fun T x => (hd T x).trans (by decide)
  obtain ⟨T, c, hT⟩ := reduction hir hsym hd4 h
  have hs (v : V) (hv : v ∈ T) :
      (T.filter (R v)).card ≤ 1 ∧ ∀ w ∈ T, c w = c v → w = v := by
    rcases hT.2 v hv with hh | hh
    · exact hh
    · have h2 := hd T v
      have h3 := hh.1
      omega
  have him : T.image c = univ := by
    ext i
    exact iff_of_true (mem_image.mpr (hT.1 i)) (mem_univ i)
  have hinj : Set.InjOn c ↑T := by
    intro x hx y hy he
    exact (hs y hy).2 x hx he
  have hcard := card_image_of_injOn hinj
  rw [him, card_univ, Fintype.card_fin] at hcard
  exact ⟨T, hcard.symm, fun v hv => (hs v hv).1⟩

end Sahbi
