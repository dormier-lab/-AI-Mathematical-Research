module

public import Sahbi.Model

@[expose] public section

namespace Sahbi

open Finset
open scoped Classical

variable {m n k : ℕ}

noncomputable def pick (n : ℕ) (p : ℕ → Prop) : Finset (Fin n) :=
  univ.filter (fun i : Fin n => p i.val)

theorem pick_count (n : ℕ) (p : ℕ → Prop) :
    (pick n p).card = ((range n).filter p).card := by
  refine card_bij (fun i _ => i.val) ?_ ?_ ?_
  · intro i hi
    exact mem_filter.mpr ⟨mem_range.mpr i.isLt, (mem_filter.mp hi).2⟩
  · intro i _ j _ h
    exact Fin.ext h
  · intro x hx
    obtain ⟨hx, hP⟩ := mem_filter.mp hx
    exact ⟨⟨x, mem_range.mp hx⟩, mem_filter.mpr ⟨mem_univ _, hP⟩, rfl⟩

noncomputable def rows (m : ℕ) := pick m (fun i => i % 2 = 0)
noncomputable def cols (n : ℕ) := pick n (fun j => j % 3 ≠ 2)

theorem count_rows (m : ℕ) : (rows m).card = (m + 1) / 2 := by
  rw [rows, pick_count]
  induction m with
  | zero => simp
  | succ m ih =>
    rw [range_add_one, filter_insert]
    split
    · rw [card_insert_of_notMem (by simp)]
      omega
    · omega

theorem count_cols (n : ℕ) : (cols n).card = (2 * n + 2) / 3 := by
  rw [cols, pick_count]
  induction n with
  | zero => simp
  | succ n ih =>
    rw [range_add_one, filter_insert]
    split
    · rw [card_insert_of_notMem (by simp)]
      by_cases h : n % 3 = 0 <;> omega
    · omega

noncomputable def periodic (m n : ℕ) : Finset (Grid m n) :=
  ((rows m) ×ˢ (cols n)) ∪ ((rows m)ᶜ ×ˢ (cols n)ᶜ)

theorem periodic_mem (v : Grid m n) :
    v ∈ periodic m n ↔ (v.1.val % 2 = 0 ↔ v.2.val % 3 ≠ 2) := by
  simp only [periodic, mem_union, mem_product, mem_compl, rows, cols, pick,
    mem_filter, mem_univ, true_and]
  tauto

theorem periodic_count (m n : ℕ) : (periodic m n).card = oriented m n := by
  have hd : Disjoint ((rows m) ×ˢ (cols n)) ((rows m)ᶜ ×ˢ (cols n)ᶜ) := by
    refine disjoint_left.mpr ?_
    intro v hv hw
    exact mem_compl.mp (mem_product.mp hw).1 (mem_product.mp hv).1
  have hr : (rows m)ᶜ.card = m / 2 := by
    rw [card_compl, Fintype.card_fin, count_rows]
    omega
  have hc : (cols n)ᶜ.card = n / 3 := by
    rw [card_compl, Fintype.card_fin, count_cols]
    omega
  rw [periodic, card_union_of_disjoint hd, card_product, card_product,
    count_rows, count_cols, hr, hc, oriented]

theorem periodic_adj {v w : Grid m n}
    (hv : v ∈ periodic m n) (hw : w ∈ periodic m n) (h : Adj v w) :
    w.1 = v.1 ∧
      ((v.2.val % 3 = 0 ∧ w.2.val = v.2.val + 1) ∨
       (v.2.val % 3 = 1 ∧ v.2.val = w.2.val + 1)) := by
  rw [periodic_mem] at hv hw
  rcases h with ⟨he, h⟩ | ⟨he, h⟩
  · rw [he] at hv
    exact ⟨he.symm, by omega⟩
  · rw [he] at hv
    omega

theorem oriented_diss (m n : ℕ) : oriented m n ∈ Diss (@Adj m n) := by
  refine ⟨periodic m n, periodic_count m n, ?_⟩
  intro v hv
  apply card_le_one_iff.mpr
  intro w z hw hz
  obtain ⟨hw, haw⟩ := mem_filter.mp hw
  obtain ⟨hz, haz⟩ := mem_filter.mp hz
  obtain ⟨hwe, hw'⟩ := periodic_adj hv hw haw
  obtain ⟨hze, hz'⟩ := periodic_adj hv hz haz
  exact Prod.ext (hwe.trans hze.symm) (Fin.ext (by omega))

theorem diss_swap (h : k ∈ Diss (@Adj m n)) : k ∈ Diss (@Adj n m) := by
  obtain ⟨S, hcard, hdeg⟩ := h
  refine ⟨S.image Prod.swap, ?_, ?_⟩
  · rw [card_image_of_injective S Prod.swap_injective, hcard]
  · intro v hv
    obtain ⟨x, hx, rfl⟩ := mem_image.mp hv
    apply card_le_one_iff.mpr
    intro w z hw hz
    obtain ⟨hw, haw⟩ := mem_filter.mp hw
    obtain ⟨hz, haz⟩ := mem_filter.mp hz
    obtain ⟨y, hy, rfl⟩ := mem_image.mp hw
    obtain ⟨t, ht, rfl⟩ := mem_image.mp hz
    have hyt : y = t := card_le_one_iff.mp (hdeg x hx)
      (mem_filter.mpr ⟨hy, (adj_swap _ _).mp haw⟩)
      (mem_filter.mpr ⟨ht, (adj_swap _ _).mp haz⟩)
    rw [hyt]

theorem bound_diss (m n : ℕ) : bound m n ∈ Diss (@Adj m n) := by
  rcases le_total (oriented m n) (oriented n m) with h | h
  · rw [bound, max_eq_right h]
    exact diss_swap (oriented_diss n m)
  · rw [bound, max_eq_left h]
    exact oriented_diss m n

theorem bound_pos (hm : 1 ≤ m) (hn : 1 ≤ n) : 0 < bound m n := by
  apply lt_of_lt_of_le _ (le_max_left _ _)
  have h : 0 < ((m + 1) / 2) * ((2 * n + 2) / 3) := Nat.mul_pos (by omega) (by omega)
  exact lt_of_lt_of_le h (Nat.le_add_right _ _)

theorem bound_colors (hm : 1 ≤ m) (hn : 1 ≤ n) : bound m n ∈ Colors (@Adj m n) :=
  diss_to_colors (bound_pos hm hn) (bound_diss m n)

end Sahbi
