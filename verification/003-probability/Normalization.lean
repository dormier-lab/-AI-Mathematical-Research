import Mathlib
namespace CyclicResets
open Finset

/-- A uniform forcing block bounds every partial sum, even for atomic laws. -/
theorem tail_summable (p : ℕ → ℝ) (hp : ∀ n, 0 ≤ p n)
    (L : ℕ) {r : ℝ} (hr : r < 1) (step : ∀ n, p (L+n) ≤ r * p n) :
    Summable p := by
  refine summable_of_sum_range_le hp (c := (∑ i ∈ range L, p i) / (1-r)) ?_
  intro n
  have hm : (∑ i ∈ range n, p i) ≤ ∑ i ∈ range (L+n), p i :=
    sum_le_sum_of_subset_of_nonneg (range_mono (by omega)) (fun i _ _ => hp i)
  rw [sum_range_add] at hm
  have h : (∑ i ∈ range n, p (L+i)) ≤ r * ∑ i ∈ range n, p i := by
    rw [mul_sum]
    exact sum_le_sum (fun i _ => step i)
  apply (le_div_iff₀ (by linarith : 0 < 1-r)).mpr
  linarith

theorem normalize_tail (p : ℕ → ℝ) (hp : ∀ n, 0 ≤ p n)
    (h0 : p 0 = 1) (hs : Summable p) :
    (0 < ∑' i, p i) ∧ (∀ n, 0 ≤ p n / ∑' i, p i) ∧
    HasSum (fun n => p n / ∑' i, p i) 1 := by
  have h : 0 < ∑' i, p i := by
    have e := hs.le_tsum 0 (fun i _ => hp i)
    linarith
  refine ⟨h, fun n => div_nonneg (hp n) h.le, ?_⟩
  simpa only [div_self h.ne'] using hs.hasSum.div_const (∑' i, p i)

#print axioms CyclicResets.tail_summable
#print axioms CyclicResets.normalize_tail
end CyclicResets
