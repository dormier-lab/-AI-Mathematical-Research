module

public import Sahbi.Reduction

@[expose] public section

namespace Sahbi

open Finset
open scoped Classical

variable {V : Type} {m n k : ℕ}

theorem two_slots (T : Finset V) (f : V → ℕ) (a : ℕ)
    (hi : Set.InjOn f ↑T) (h : ∀ x ∈ T, a + 1 = f x ∨ f x + 1 = a) :
    T.card ≤ 2 := by
  have hs : T.image f ⊆ {a + 1, a - 1} := by
    intro b hb
    obtain ⟨x, hx, rfl⟩ := mem_image.mp hb
    have hh := h x hx
    simp only [mem_insert, mem_singleton]
    omega
  rw [← card_image_of_injOn hi]
  exact (card_le_card hs).trans card_le_two

def Horiz (v w : Grid m n) : Prop :=
  v.1 = w.1 ∧ (v.2.val + 1 = w.2.val ∨ w.2.val + 1 = v.2.val)

def Vert (v w : Grid m n) : Prop :=
  v.2 = w.2 ∧ (v.1.val + 1 = w.1.val ∨ w.1.val + 1 = v.1.val)

theorem horizontal_cap : DegBound (@Horiz m n) 2 := by
  intro T v
  refine two_slots _ (fun x => x.2.val) v.2.val ?_ ?_
  · intro x hx y hy he
    have h1 := (mem_filter.mp hx).2.1
    have h2 := (mem_filter.mp hy).2.1
    exact Prod.ext (h1.symm.trans h2) (Fin.ext he)
  · intro x hx
    exact (mem_filter.mp hx).2.2

theorem vertical_cap : DegBound (@Vert m n) 2 := by
  intro T v
  refine two_slots _ (fun x => x.1.val) v.1.val ?_ ?_
  · intro x hx y hy he
    have h1 := (mem_filter.mp hx).2.1
    have h2 := (mem_filter.mp hy).2.1
    exact Prod.ext (Fin.ext he) (h1.symm.trans h2)
  · intro x hx
    exact (mem_filter.mp hx).2.2

theorem grid_degree : DegBound (@Adj m n) 4 := by
  intro T v
  have hs : T.filter (Adj v) ⊆ (T.filter (Horiz v)) ∪ (T.filter (Vert v)) := by
    intro x hx
    obtain ⟨hx, h | h⟩ := mem_filter.mp hx
    · exact mem_union.mpr (Or.inl (mem_filter.mpr ⟨hx, h⟩))
    · exact mem_union.mpr (Or.inr (mem_filter.mpr ⟨hx, h⟩))
  exact (card_le_card hs).trans ((card_union_le _ _).trans
    (Nat.add_le_add (horizontal_cap T v) (vertical_cap T v)))

theorem grid_reduction (h : k ∈ Colors (@Adj m n)) :
    ∃ (T : Finset (Grid m n)) (c : Grid m n → Fin k), reduced Adj T c :=
  reduction adj_irrefl adj_symm grid_degree h

theorem row_degree : DegBound (@Adj 1 n) 2 := by
  intro T v
  have hs : T.filter (Adj v) ⊆ T.filter (Horiz v) := by
    intro x hx
    obtain ⟨hx, h | ⟨_, h⟩⟩ := mem_filter.mp hx
    · exact mem_filter.mpr ⟨hx, h⟩
    · omega
  exact (card_le_card hs).trans (horizontal_cap T v)

theorem column_degree : DegBound (@Adj m 1) 2 := by
  intro T v
  have hs : T.filter (Adj v) ⊆ T.filter (Vert v) := by
    intro x hx
    obtain ⟨hx, ⟨_, h⟩ | h⟩ := mem_filter.mp hx
    · omega
    · exact mem_filter.mpr ⟨hx, h⟩
  exact (card_le_card hs).trans (vertical_cap T v)

end Sahbi
