module

public import Sahbi.Degrees
public import Sahbi.Lower

@[expose] public section

namespace Sahbi

open Finset
open scoped Classical

variable {m n k : ℕ}

theorem triple_count (S : Finset ℕ) (n : ℕ)
    (hs : ∀ a ∈ S, a < n)
    (ht : ∀ a, a ∈ S → a + 1 ∈ S → a + 2 ∉ S) :
    S.card ≤ (2 * n + 2) / 3 := by
  induction n using Nat.strong_induction_on generalizing S with
  | h n ih =>
    by_cases hn : n < 3
    · have hsub : S ⊆ range n := fun a ha => mem_range.mpr (hs a ha)
      have hc := card_le_card hsub
      rw [card_range] at hc
      omega
    let p := n - 3
    have hp : p + 3 = n := by omega
    let T := S.filter (fun a => a < p)
    have hb : T.card ≤ (2 * p + 2) / 3 := by
      refine ih p (by omega) T (fun _ ha => (mem_filter.mp ha).2) ?_
      intro a ha hb hc
      exact ht a (mem_filter.mp ha).1 (mem_filter.mp hb).1 (mem_filter.mp hc).1
    have hcap (i j : ℕ) (h : ∀ a ∈ S, p ≤ a → a = i ∨ a = j) :
        S.card ≤ T.card + 2 := by
      have hsub : S ⊆ insert i (insert j T) := by
        intro a ha
        rcases lt_or_ge a p with hp' | hp'
        · exact mem_insert.mpr (Or.inr (mem_insert.mpr (Or.inr (mem_filter.mpr ⟨ha, hp'⟩))))
        · rcases h a ha hp' with h' | h'
          · exact mem_insert.mpr (Or.inl h')
          · exact mem_insert.mpr (Or.inr (mem_insert.mpr (Or.inl h')))
      have h1 := (card_le_card hsub).trans (card_insert_le _ _)
      have h2 := card_insert_le j T
      omega
    have hdrop : S.card ≤ T.card + 2 := by
      by_cases h0 : p ∈ S
      · by_cases h1 : p + 1 ∈ S
        · apply hcap p (p + 1)
          intro a ha hpa
          have ha' := hs a ha
          have hne : a ≠ p + 2 := fun he => ht p h0 h1 (he ▸ ha)
          omega
        · apply hcap p (p + 2)
          intro a ha hpa
          have ha' := hs a ha
          have hne : a ≠ p + 1 := fun he => h1 (he ▸ ha)
          omega
      · apply hcap (p + 1) (p + 2)
        intro a ha hpa
        have ha' := hs a ha
        have hne : a ≠ p := fun he => h0 (he ▸ ha)
        omega
    omega

theorem row_upper (h : k ∈ Diss (@Adj 1 n)) : k ≤ (2 * n + 2) / 3 := by
  obtain ⟨S, hcard, hdeg⟩ := h
  let f : Grid 1 n → ℕ := fun x => x.2.val
  have hi : Function.Injective f := by
    intro x y he
    exact Prod.ext (Subsingleton.elim _ _) (Fin.ext he)
  rw [← hcard, ← card_image_of_injective S hi]
  apply triple_count
  · intro a ha
    obtain ⟨v, _, rfl⟩ := mem_image.mp ha
    exact v.2.isLt
  · intro a ha hb hc
    obtain ⟨u, hu, he⟩ := mem_image.mp ha
    obtain ⟨v, hv, hf⟩ := mem_image.mp hb
    obtain ⟨w, hw, hg⟩ := mem_image.mp hc
    unfold f at he hf hg
    have hu' : Adj v u := Or.inl ⟨Subsingleton.elim _ _, Or.inr (by omega)⟩
    have hw' : Adj v w := Or.inl ⟨Subsingleton.elim _ _, Or.inl (by omega)⟩
    have heq : u = w := card_le_one_iff.mp (hdeg v hv)
      (mem_filter.mpr ⟨hu, hu'⟩) (mem_filter.mpr ⟨hw, hw'⟩)
    rw [heq] at he
    omega

theorem bound_row (n : ℕ) : bound 1 n = (2 * n + 2) / 3 := by
  simp only [bound, oriented, Nat.reduceAdd, Nat.reduceDiv,
    Nat.one_mul, Nat.zero_mul, Nat.add_zero, Nat.mul_zero, Nat.mul_one]
  omega

theorem bound_column (m : ℕ) : bound m 1 = (2 * m + 2) / 3 := by
  rw [← bound_row, bound, max_comm]
  rfl

theorem one_row (hn : 1 ≤ n) : Goal 1 n := by
  apply greatest_of_upper (bound_pos (by decide) hn) (bound_diss 1 n)
  intro k hk
  rw [bound_row]
  exact row_upper (degree_two adj_irrefl adj_symm row_degree hk)

theorem one_column (hm : 1 ≤ m) : Goal m 1 := by
  apply greatest_of_upper (bound_pos hm (by decide)) (bound_diss m 1)
  intro k hk
  rw [bound_column]
  exact row_upper (diss_swap (degree_two adj_irrefl adj_symm column_degree hk))

end Sahbi
