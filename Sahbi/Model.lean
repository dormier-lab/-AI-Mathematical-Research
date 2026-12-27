module

public import Mathlib.Data.Finset.Max
public import Mathlib.Data.Finset.Powerset
public import Mathlib.Data.Finset.Prod
public import Mathlib.Data.Fintype.EquivFin
public import Mathlib.Data.Fintype.Lattice
public import Mathlib.Data.Fintype.Prod
public import Mathlib.Order.Bounds.Defs
public import Mathlib.Tactic.Tauto

@[expose] public section

namespace Sahbi

open Finset
open scoped Classical

variable {V : Type} {m n k : ℕ}

abbrev Grid (m n : ℕ) := Fin m × Fin n

def Adj (u v : Grid m n) : Prop :=
  (u.1 = v.1 ∧ (u.2.val + 1 = v.2.val ∨ v.2.val + 1 = u.2.val)) ∨
  (u.2 = v.2 ∧ (u.1.val + 1 = v.1.val ∨ v.1.val + 1 = u.1.val))

def Colors (R : V → V → Prop) : Set ℕ :=
  {k | 0 < k ∧
    ∃ (S : Finset V) (color : S → Fin k),
      Function.Surjective color ∧
        ∀ v : S,
          2 * (S.attach.filter (fun w : S =>
            (v.val = w.val ∨ R v.val w.val) ∧ color w = color v)).card ≥
            (S.attach.filter (fun w : S => v.val = w.val ∨ R v.val w.val)).card}

def Diss (R : V → V → Prop) : Set ℕ :=
  {k | ∃ S : Finset V, S.card = k ∧ ∀ v ∈ S, (S.filter (R v)).card ≤ 1}

def oriented (h w : ℕ) : ℕ :=
  ((h + 1) / 2) * ((2 * w + 2) / 3) + (h / 2) * (w / 3)

def bound (m n : ℕ) : ℕ := max (oriented m n) (oriented n m)

def Goal (m n : ℕ) : Prop :=
  IsGreatest (Colors (@Adj m n)) (bound m n) ∧
  IsGreatest (Diss (@Adj m n)) (bound m n)

theorem adj_symm {u v : Grid m n} (h : Adj u v) : Adj v u := by
  rcases h with ⟨h, p⟩ | ⟨h, p⟩
  · exact Or.inl ⟨h.symm, p.symm⟩
  · exact Or.inr ⟨h.symm, p.symm⟩

theorem adj_irrefl (v : Grid m n) : ¬ Adj v v := by
  simp [Adj]

theorem adj_swap (u v : Grid m n) : Adj u.swap v.swap ↔ Adj u v := by
  simp only [Adj, Prod.fst_swap, Prod.snd_swap, or_comm]

theorem count_attach (A : Finset V) (P : V → Prop) [DecidablePred P] :
    (A.attach.filter (fun w : A => P w.val)).card = (A.filter P).card := by
  refine card_bij (fun w _ => w.val) ?_ ?_ ?_
  · intro w hw
    exact mem_filter.mpr ⟨w.property, (mem_filter.mp hw).2⟩
  · intro w _ u _ h
    exact Subtype.ext h
  · intro x hx
    obtain ⟨hx, hP⟩ := mem_filter.mp hx
    exact ⟨⟨x, hx⟩, mem_filter.mpr ⟨mem_attach _ _, hP⟩, rfl⟩

theorem diss_to_colors {R : V → V → Prop} (hk : 0 < k) (h : k ∈ Diss R) :
    k ∈ Colors R := by
  obtain ⟨S, hcard, hdeg⟩ := h
  let f : S ≃ Fin k := Fintype.equivFinOfCardEq ((Fintype.card_coe S).trans hcard)
  refine ⟨hk, S, f, f.surjective, ?_⟩
  intro v
  have hp : 0 < (S.attach.filter (fun w : S =>
      (v.val = w.val ∨ R v.val w.val) ∧ f w = f v)).card :=
    card_pos.mpr ⟨v, mem_filter.mpr ⟨mem_attach _ _, Or.inl rfl, rfl⟩⟩
  have hs : S.filter (fun w => v.val = w ∨ R v.val w) ⊆ insert v.val (S.filter (R v.val)) := by
    intro w hw
    obtain ⟨hw, he | he⟩ := mem_filter.mp hw
    · exact mem_insert.mpr (Or.inl he.symm)
    · exact mem_insert.mpr (Or.inr (mem_filter.mpr ⟨hw, he⟩))
  have hl := (card_le_card hs).trans (card_insert_le _ _)
  have hd := hdeg v.val v.property
  rw [count_attach S (fun w => v.val = w ∨ R v.val w)]
  omega

theorem greatest_of_upper {R : V → V → Prop} {b : ℕ}
    (hb : 0 < b) (hB : b ∈ Diss R) (hu : ∀ k ∈ Colors R, k ≤ b) :
    IsGreatest (Colors R) b ∧ IsGreatest (Diss R) b := by
  refine ⟨⟨diss_to_colors hb hB, fun {k} hk => hu k hk⟩, hB, ?_⟩
  intro j hj
  by_cases h : 0 < j
  · exact hu j (diss_to_colors h hj)
  · omega

end Sahbi
