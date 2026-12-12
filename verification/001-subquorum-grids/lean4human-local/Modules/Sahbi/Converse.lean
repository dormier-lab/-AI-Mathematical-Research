import Sahbi.Count

namespace Sahbi

open Finset
open scoped Classical

variable {V : Type} {k m n : ℕ} {R : V → V → Prop} {A : Finset V}
  {W : V → Prop} {M : V → V} {c : V → Fin k}

theorem reduced_to_colors (hir : ∀ v, ¬ R v v) (hk : 0 < k)
    (h : reduced R A c) : k ∈ Colors R := by
  let f : A → Fin k := fun x => c x.val
  refine ⟨hk, A, f, ?_, ?_⟩
  · intro i
    obtain ⟨x, hx, hc⟩ := h.1 i
    exact ⟨⟨x, hx⟩, hc⟩
  intro v
  let F := A.attach.filter (fun w : A => (v.val = w.val ∨ R v.val w.val) ∧ f w = f v)
  have hv : v ∈ F := mem_filter.mpr ⟨mem_attach _ _, Or.inl rfl, rfl⟩
  have hs : A.filter (fun w => v.val = w ∨ R v.val w) ⊆ insert v.val (A.filter (R v.val)) := by
    intro w hw
    obtain ⟨hw, he | he⟩ := mem_filter.mp hw
    · exact mem_insert.mpr (Or.inl he.symm)
    · exact mem_insert.mpr (Or.inr (mem_filter.mpr ⟨hw, he⟩))
  have hl := (card_le_card hs).trans (card_insert_le _ _)
  rw [count_attach A (fun w => v.val = w ∨ R v.val w)]
  change 2 * F.card ≥ _
  rcases h.2 v.val v.property with ⟨h1, _⟩ | ⟨h3, w, hw, hr, hc, _⟩
  · have hp : 0 < F.card := card_pos.mpr ⟨v, hv⟩
    omega
  · let u : A := ⟨w, hw⟩
    have hu : u ∈ F := mem_filter.mpr ⟨mem_attach _ _, Or.inr hr, hc⟩
    have hne : v ≠ u := by
      intro he
      have h' : v.val = w := congrArg Subtype.val he
      exact hir w (h' ▸ hr)
    have hsub : ({v, u} : Finset A) ⊆ F := by
      intro x hx
      simp only [mem_insert, mem_singleton] at hx
      rcases hx with rfl | rfl <;> assumption
    have hle := card_le_card hsub
    rw [card_pair hne] at hle
    omega

noncomputable def anchor (R : V → V → Prop) (A : Finset V) (W : V → Prop)
    (M : V → V) (x : V) : V :=
  if endpoint R A x ∧ ¬ W x then M x else x

theorem anchor_in (hb : bipartition R W) (hm : perfect R A M)
    (x : V) (hx : x ∈ A) : anchor R A W M x ∈ half R A W := by
  unfold anchor
  split
  · next h =>
      have hy := hm x h.1
      exact mem_filter.mpr ⟨hy.1.1, fun _ => not_not.mp (mt (hb hy.2.1).mpr h.2)⟩
  · next h =>
      exact mem_filter.mpr ⟨hx, fun hp => not_not.mp (fun hn => h ⟨hp, hn⟩)⟩

theorem anchor_eq {x y : V} (hm : perfect R A M)
    (he : anchor R A W M y = anchor R A W M x) :
    y = x ∨ (endpoint R A x ∧ y = M x) := by
  unfold anchor at he
  split at he
  · next hy =>
      split at he
      · next hx =>
          have hy' := (hm y hy.1).2.2
          have hx' := (hm x hx.1).2.2
          exact Or.inl (hy'.symm.trans ((congrArg M he).trans hx'))
      · have hy' := hm y hy.1
        rw [← he]
        exact Or.inr ⟨hy'.1, hy'.2.2.symm⟩
  · split at he
    · next hx => exact Or.inr ⟨hx.1, he⟩
    · exact Or.inl he

theorem anchor_mate (hb : bipartition R W) (hm : perfect R A M)
    (x : V) (hx : endpoint R A x) : anchor R A W M (M x) = anchor R A W M x := by
  obtain ⟨hy, hxy, hi⟩ := hm x hx
  have ht := hb hxy
  unfold anchor
  split_ifs <;> tauto

theorem color_from_matching (hb : bipartition R W) (hc : controlled R A)
    (hm : perfect R A M) (hA : A.Nonempty) :
    ∃ (k : ℕ) (c : V → Fin k), 0 < k ∧ reduced R A c := by
  let B := half R A W
  let f : B ≃ Fin B.card := Fintype.equivFinOfCardEq (Fintype.card_coe B)
  obtain ⟨x₀, hx₀⟩ := hA
  let b₀ : B := ⟨anchor R A W M x₀, anchor_in (R := R) (W := W) hb hm x₀ hx₀⟩
  let c : V → Fin B.card := fun x =>
    if h : x ∈ A then f ⟨anchor R A W M x, anchor_in (R := R) (W := W) hb hm x h⟩ else f b₀
  have ceq {x y : V} (hx : x ∈ A) (hy : y ∈ A) :
      c y = c x ↔ anchor R A W M y = anchor R A W M x := by
    simp [c, hx, hy, Subtype.ext_iff]
  refine ⟨B.card, c, card_pos.mpr ⟨_, b₀.property⟩, ?_, ?_⟩
  · intro i
    obtain ⟨b, rfl⟩ := f.surjective i
    obtain ⟨hx, hw⟩ := mem_filter.mp b.property
    have ha : anchor R A W M b.val = b.val := by
      unfold anchor
      exact ite_eq_right (fun h => h.2 (hw h.1))
    refine ⟨b.val, hx, ?_⟩
    dsimp only [c]
    rw [dite_eq_left hx]
    exact congrArg f (Subtype.ext ha)
  · intro x hx
    rcases hc x hx with hd | hd
    · refine Or.inl ⟨hd, ?_⟩
      intro y hy he
      rcases anchor_eq (R := R) (W := W) hm ((ceq hx hy).mp he) with h | h
      · exact h
      · have h3 := h.1.2
        omega
    · have hp : endpoint R A x := ⟨hx, hd⟩
      obtain ⟨hy, hr, _⟩ := hm x hp
      refine Or.inr ⟨hd, M x, hy.1, hr, (ceq hx hy.1).mpr (anchor_mate (R := R) (W := W) hb hm x hp), ?_⟩
      intro z hz he
      exact (anchor_eq (R := R) (W := W) hm ((ceq hx hz).mp he)).imp_right And.right

theorem upper_of_goal (hg : Goal m n) : Upper m n := by
  intro A M hc hm
  by_cases ha : A.Nonempty
  · obtain ⟨k, c, hk, hr⟩ := color_from_matching (R := @Adj m n) (W := @white m n) checkerboard hc hm.1 ha
    have hle : k ≤ bound m n := hg.1.2 (reduced_to_colors adj_irrefl hk hr)
    have hscore := score_eq adj_irrefl adj_symm hr checkerboard
    omega
  · have he := not_nonempty_iff_eq_empty.mp ha
    simp [he, singles]

theorem interior_iff :
    (∀ m n : ℕ, 1 ≤ m → 1 ≤ n → Goal m n) ↔
    (∀ m n : ℕ, 2 ≤ m → 2 ≤ n → Upper m n) := by
  refine ⟨?_, all_of_interior⟩
  intro h m n hm hn
  exact upper_of_goal (h m n (by omega) (by omega))

end Sahbi
