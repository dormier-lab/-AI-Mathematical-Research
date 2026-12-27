module

public import Sahbi.Local
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Tactic.Ring

@[expose] public section

namespace Sahbi
open Finset

def lineBound (n : ℕ) : ℤ := n - 2 * (n / 3 : ℕ)

theorem signed_line_bound (s : ℕ → ℤ) (n : ℕ)
    (hu : ∀ i < n, s i ≤ 1) (ht : ∀ i, i + 2 < n → s i + s (i + 1) + s (i + 2) ≤ 1) :
    ∑ i ∈ range n, s i ≤ lineBound n := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    by_cases hn : n < 3
    · have hcases : n = 0 ∨ n = 1 ∨ n = 2 := by omega
      rcases hcases with rfl | rfl | rfl
      · simp [lineBound]
      · have a := hu 0 (by decide)
        simpa [lineBound] using a
      · have a := hu 0 (by decide)
        have b := hu 1 (by decide)
        simp [sum_range_succ, lineBound]
        omega
    · let q := n - 3
      have he : n = q + 1 + 1 + 1 := by dsimp [q]; omega
      have hb := ih q (by omega) (fun i hi => hu i (by omega))
        (fun i hi => ht i (by omega))
      have hc := ht q (by omega)
      have hd : (∑ i ∈ range n, s i) =
          (∑ i ∈ range q, s i) + s q + s (q + 1) + s (q + 1 + 1) := by
        rw [he, sum_range_succ, sum_range_succ, sum_range_succ]
      have hq : q + 1 + 1 = q + 2 := by omega
      rw [hq] at hd
      rw [hd]
      simp only [lineBound] at hb ⊢
      omega

theorem twice_oriented_odd {m n : ℕ} (hm : m % 2 = 1) :
    2 * (oriented m n : ℤ) = (m : ℤ) * n + lineBound n := by
  have ha : (m + 1) / 2 = m / 2 + 1 := by omega
  have hb : (m : ℤ) = 2 * (m / 2 : ℕ) + 1 := by omega
  have hc : ((2 * n + 2) / 3 : ℕ) = n - n / 3 := by omega
  have hd : (n / 3 : ℕ) ≤ n := by omega
  unfold oriented lineBound
  rw [ha, hc]
  simp only [Nat.cast_add, Nat.cast_one, Nat.cast_mul, Nat.cast_sub hd]
  conv_rhs => rw [hb]
  ring

theorem odd_goal_of_boundary {m n : ℕ} (hm : m % 2 = 1) (hn : n % 2 = 1)
    (h : ∀ k ∈ Colors (@Adj m n),
      ∃ (rt rb cl cr : ℤ), rt ≤ lineBound n ∧ rb ≤ lineBound n ∧
        cl ≤ lineBound m ∧ cr ≤ lineBound m ∧
        (2 * (2 * (k : ℤ) - (m : ℤ) * n) ≤ rt + rb ∨
         2 * (2 * (k : ℤ) - (m : ℤ) * n) ≤ cl + cr)) :
    Goal m n := by
  apply greatest_of_upper (bound_pos (by omega) (by omega)) (bound_diss m n)
  intro k hk
  obtain ⟨rt, rb, cl, cr, hrt, hrb, hcl, hcr, hcase⟩ := h k hk
  have hl := twice_oriented_odd (n := n) hm
  have hv := twice_oriented_odd (n := m) hn
  have l : oriented m n ≤ bound m n := le_max_left _ _
  have r : oriented n m ≤ bound m n := le_max_right _ _
  rw [mul_comm (n : ℤ) m] at hv
  rcases hcase with hrow | hcol <;> omega

open scoped Classical

variable {m n : ℕ}

noncomputable def rowScore (A : Finset (Grid m n)) (i : Fin m) : ℤ :=
  ∑ j ∈ range n, if h : j < n then site A (i, ⟨j, h⟩) else 0

noncomputable def columnScore (A : Finset (Grid m n)) (j : Fin n) : ℤ :=
  ∑ i ∈ range m, if h : i < m then site A (⟨i, h⟩, j) else 0

theorem rowScore_le (A : Finset (Grid m n)) (M : Grid m n → Grid m n)
    (hc : controlled Adj A) (hM : perfect Adj A M) (i : Fin m) :
    rowScore A i ≤ lineBound n := by
  apply signed_line_bound
  · intro j hj
    rw [dite_eq_left hj]
    exact site_le A (i, ⟨j, hj⟩)
  · intro j hj
    have h₀ : j < n := by omega
    have h₁ : j + 1 < n := by omega
    rw [dite_eq_left h₀, dite_eq_left h₁, dite_eq_left hj]
    exact row_triple hc hM i ⟨j, h₀⟩ ⟨j + 1, h₁⟩ ⟨j + 2, hj⟩ rfl (by simp)

theorem columnScore_le (A : Finset (Grid m n)) (M : Grid m n → Grid m n)
    (hc : controlled Adj A) (hM : perfect Adj A M) (j : Fin n) :
    columnScore A j ≤ lineBound m := by
  apply signed_line_bound
  · intro i hi
    rw [dite_eq_left hi]
    exact site_le A (⟨i, hi⟩, j)
  · intro i hi
    have h₀ : i < m := by omega
    have h₁ : i + 1 < m := by omega
    rw [dite_eq_left h₀, dite_eq_left h₁, dite_eq_left hi]
    exact column_triple hc hM j ⟨i, h₀⟩ ⟨i + 1, h₁⟩ ⟨i + 2, hi⟩ rfl (by simp)

noncomputable def normalizedScore (A : Finset (Grid m n)) : ℤ :=
  (A.card : ℤ) + (singles Adj A).card - (m : ℤ) * n

theorem odd_goal_of_normalized_boundary (hm : m % 2 = 1) (hn : n % 2 = 1)
    (hb : ∀ (A : Finset (Grid m n)) (M : Grid m n → Grid m n),
      controlled Adj A → uniquePerfect Adj A M →
      2 * normalizedScore A ≤ rowScore A ⟨0, by omega⟩ + rowScore A ⟨m - 1, by omega⟩ ∨
      2 * normalizedScore A ≤ columnScore A ⟨0, by omega⟩ + columnScore A ⟨n - 1, by omega⟩) :
    Goal m n := by
  apply odd_goal_of_boundary hm hn
  intro k hk
  obtain ⟨A, M, hc, hM, heq⟩ := grid_normal_form hk
  let r₀ : Fin m := ⟨0, by omega⟩
  let r₁ : Fin m := ⟨m-1, by omega⟩
  let c₀ : Fin n := ⟨0, by omega⟩
  let c₁ : Fin n := ⟨n-1, by omega⟩
  refine ⟨rowScore A r₀, rowScore A r₁, columnScore A c₀, columnScore A c₁,
    rowScore_le A M hc hM.1 r₀, rowScore_le A M hc hM.1 r₁,
    columnScore_le A M hc hM.1 c₀, columnScore_le A M hc hM.1 c₁, ?_⟩
  have he : normalizedScore A = 2 * (k : ℤ) - (m : ℤ) * n := by
    unfold normalizedScore
    exact congrArg (fun x : ℤ => x - (m : ℤ) * n) (by exact_mod_cast heq)
  rw [← he]
  exact hb A M hc hM

end Sahbi
