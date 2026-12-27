module

public import Sahbi.Matching
public import Sahbi.Paths

@[expose] public section

namespace Sahbi

open Finset
open scoped Classical

variable {V : Type} {k m n : ℕ} {R : V → V → Prop} {A : Finset V}
  {c : V → Fin k} {W : V → Prop}

noncomputable def singles (R : V → V → Prop) (A : Finset V) : Finset V :=
  A.filter (fun x => ¬ endpoint R A x)

noncomputable def half (R : V → V → Prop) (A : Finset V)
    (W : V → Prop) : Finset V :=
  A.filter (fun x => endpoint R A x → W x)

def controlled (R : V → V → Prop) (A : Finset V) : Prop :=
  ∀ x ∈ A, (A.filter (R x)).card ≤ 1 ∨ (A.filter (R x)).card = 3

theorem reduced_controlled (h : reduced R A c) : controlled R A := by
  intro x hx
  rcases h.2 x hx with hh | hh
  · exact Or.inl hh.1
  · exact Or.inr hh.1

theorem half_card (hir : ∀ v, ¬ R v v) (hs : ∀ {x y}, R x y → R y x)
    (h : reduced R A c) (hb : bipartition R W) : (half R A W).card = k := by
  have him : (half R A W).image c = univ := by
    ext i
    refine iff_of_true ?_ (mem_univ i)
    obtain ⟨x, hx, hc⟩ := h.1 i
    by_cases hw : endpoint R A x → W x
    · exact mem_image.mpr ⟨x, mem_filter.mpr ⟨hx, hw⟩, hc⟩
    have hp : endpoint R A x := by
      by_contra hn
      exact hw (fun hx => (hn hx).elim)
    obtain ⟨y, hy, hr, hcy⟩ := (mate_unique hir hs h hp).exists
    have hyW := (hb (hs hr)).mpr (show ¬ W x from fun hx => hw (fun _ => hx))
    exact mem_image.mpr ⟨y, mem_filter.mpr ⟨hy.1, fun _ => hyW⟩, hcy.trans hc⟩
  have hi : Set.InjOn c ↑(half R A W) := by
    intro x hx y hy he
    obtain ⟨hx, hxW⟩ := mem_filter.mp hx
    obtain ⟨hy, hyW⟩ := mem_filter.mp hy
    rcases h.2 y hy with hh | ⟨hd, w, hw, hr, hc, hu⟩
    · exact hh.2 x hx he
    rcases hu x hx he with hh | hh
    · exact hh
    subst w
    have hxp := endpoint_of_pair hir h hx hy (hs hr) hc.symm
    exact ((hb hr).mp (hyW ⟨hy, hd⟩) (hxW hxp)).elim
  rw [← card_image_of_injOn hi, him, card_univ, Fintype.card_fin]

theorem half_balance (R : V → V → Prop) (A : Finset V) (W : V → Prop) :
    A.card + (singles R A).card =
      (half R A W).card + (half R A (fun x => ¬ W x)).card := by
  have hun : half R A W ∪ half R A (fun x => ¬ W x) = A := by
    ext x
    simp only [half, mem_union, mem_filter]
    tauto
  have hint : half R A W ∩ half R A (fun x => ¬ W x) = singles R A := by
    ext x
    simp only [half, singles, mem_inter, mem_filter]
    tauto
  have h := card_union_add_card_inter (half R A W) (half R A (fun x => ¬ W x))
  rw [hun, hint] at h
  exact h

theorem bipartition_not (hb : bipartition R W) : bipartition R (fun x => ¬ W x) := by
  intro x y h
  exact not_congr (hb h)

theorem score_eq (hir : ∀ v, ¬ R v v) (hs : ∀ {x y}, R x y → R y x)
    (h : reduced R A c) (hb : bipartition R W) :
    A.card + (singles R A).card = 2 * k := by
  rw [half_balance R A W, half_card hir hs h hb, half_card (W := fun x => ¬ W x) hir hs h (bipartition_not (R := R) (W := W) hb)]
  omega

theorem grid_normal_form (h : k ∈ Colors (@Adj m n)) :
    ∃ (A : Finset (Grid m n)) (M : Grid m n → Grid m n),
      controlled Adj A ∧ uniquePerfect Adj A M ∧ A.card + (singles Adj A).card = 2 * k := by
  obtain ⟨A, c, M, hc, hm⟩ := grid_unique_reduction h
  exact ⟨A, M, reduced_controlled hc, hm, score_eq adj_irrefl adj_symm hc checkerboard⟩

def Upper (m n : ℕ) : Prop :=
  ∀ (A : Finset (Grid m n)) (M : Grid m n → Grid m n),
    controlled Adj A → uniquePerfect Adj A M →
    A.card + (singles Adj A).card ≤ 2 * bound m n

theorem goal_of_upper (hm : 1 ≤ m) (hn : 1 ≤ n) (hu : Upper m n) : Goal m n := by
  apply greatest_of_upper (bound_pos hm hn) (bound_diss m n)
  intro k hk
  obtain ⟨A, M, hc, hM, heq⟩ := grid_normal_form hk
  have hle := hu A M hc hM
  omega

theorem all_of_interior (hu : ∀ m n : ℕ, 2 ≤ m → 2 ≤ n → Upper m n) :
    ∀ m n : ℕ, 1 ≤ m → 1 ≤ n → Goal m n := by
  intro m n hm hn
  by_cases he : m = 1
  · subst m
    exact one_row hn
  by_cases hf : n = 1
  · subst n
    exact one_column hm
  exact goal_of_upper hm hn (hu m n (by omega) (by omega))

end Sahbi
