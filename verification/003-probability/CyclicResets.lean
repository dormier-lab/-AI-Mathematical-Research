import Mathlib

/-!
The deterministic core of the cyclic reset argument.
Indices run from 0 to n - 1. A fixed starting value determines the entire
labelled trajectory. Equality to zero is never a strict reset.
-/

namespace CyclicResets

noncomputable section

def orbit (F : ℕ → ℝ → ℝ) (x : ℝ) : ℕ → ℝ
  | 0 => x
  | k + 1 => max (F k (orbit F x k)) 0

def Reset (F : ℕ → ℝ → ℝ) (n : ℕ) (x : ℝ) : Prop :=
  ∃ k < n, F k (orbit F x k) < 0

def Closed (F : ℕ → ℝ → ℝ) (n : ℕ) (x : ℝ) : Prop :=
  0 ≤ x ∧ orbit F x n = x

def Safe (F : ℕ → ℝ → ℝ) (n : ℕ) : Prop :=
  ∃ u : ℕ → ℝ, 0 ≤ u 0 ∧ u n = u 0 ∧
    ∀ k < n, u (k + 1) = F k (u k) ∧ 0 ≤ u (k + 1)

lemma clip_bound (x y : ℝ) : |max x 0 - max y 0| ≤ |x - y| := by
  simp only [max_def] <;> split_ifs <;>
    apply abs_le.mpr <;> constructor <;> linarith [le_abs_self (x-y), neg_le_abs (x-y)]

lemma clip_strict {x y : ℝ} (hx : x < 0) (hne : max x 0 ≠ max y 0) :
    |max x 0 - max y 0| < |x - y| := by
  have hy : 0 < y := by
    by_contra! h
    exact hne ((max_eq_right hx.le).trans (max_eq_right h).symm)
  rw [max_eq_right hx.le, max_eq_left hy.le, abs_of_neg (by linarith : 0-y < 0),
    abs_of_neg (by linarith : x-y < 0)]
  linarith

variable {F : ℕ → ℝ → ℝ} {x y : ℝ} {n : ℕ}

theorem reset_unique
    (lip : ∀ i u v, |F i u - F i v| ≤ |u-v|)
    (cx : Closed F n x) (cy : Closed F n y) (rx : Reset F n x) : x = y := by
  let d : ℕ → ℝ := fun i => |orbit F x i - orbit F y i|
  have mono : Antitone d := by
    apply antitone_nat_of_succ_le
    intro i
    dsimp [d]
    rw [orbit, orbit]
    exact (clip_bound _ _).trans (lip i _ _)
  have last : d n = |x-y| := by simp only [d, cx.2, cy.2]
  obtain ⟨i, hi, hneg⟩ := rx
  by_contra hne
  have hp : 0 < d (i+1) := by
    apply lt_of_lt_of_le _ (mono (show i + 1 ≤ n from hi))
    rw [last]
    exact abs_pos.mpr (sub_ne_zero.mpr hne)
  have hs : d (i+1) < d i := by
    change 0 < |orbit F x (i+1) - orbit F y (i+1)| at hp
    rw [orbit, orbit] at hp
    have ne := sub_ne_zero.mp (abs_pos.mp hp)
    dsimp [d]
    rw [orbit, orbit]
    exact (clip_strict hneg ne).trans_le (lip i _ _)
  have bad := lt_of_le_of_lt (mono (show i + 1 ≤ n from hi)) (hs.trans_le (mono (Nat.zero_le i)))
  rw [last] at bad
  simp only [d, orbit] at bad
  exact (lt_irrefl _) bad

theorem safe_iff : Safe F n ↔ ∃ x, Closed F n x ∧ ¬ Reset F n x := by
  constructor
  · rintro ⟨u, h0, hclose, hstep⟩
    have eq : ∀ k ≤ n, orbit F (u 0) k = u k := by
      intro k
      induction k with
      | zero => intro _; rfl
      | succ k ih =>
        intro hk
        obtain ⟨h, p⟩ := hstep k hk
        rw [orbit, ih (Nat.le_of_succ_le hk), ← h, max_eq_left p]
    refine ⟨u 0, ⟨h0, (eq n le_rfl).trans hclose⟩, ?_⟩
    rintro ⟨k, hk, hr⟩
    rw [eq k hk.le, ← (hstep k hk).1] at hr
    exact (not_lt.mpr (hstep k hk).2) hr
  · rintro ⟨x, ⟨hx, h⟩, good⟩
    refine ⟨orbit F x, hx, h, ?_⟩
    intro k hk
    have hpos : 0 ≤ F k (orbit F x k) :=
      le_of_not_gt (fun hn => good ⟨k, hk, hn⟩)
    rw [orbit, max_eq_left hpos]
    exact ⟨rfl, hpos⟩

theorem reset_dichotomy (lip : ∀ i u v, |F i u - F i v| ≤ |u-v|)
    (existsClosed : ∃ x, Closed F n x) :
    (¬ Safe F n) ↔ ∃! x, Closed F n x ∧ Reset F n x := by
  constructor
  · intro hn
    obtain ⟨x, hx⟩ := existsClosed
    have hr : Reset F n x := by
      by_contra h
      exact hn (safe_iff.mpr ⟨x, hx, h⟩)
    exact ⟨x, ⟨hx, hr⟩, fun y hy => (reset_unique lip hx hy.1 hr).symm⟩
  · rintro ⟨x, ⟨hx, hr⟩, _⟩ hs
    obtain ⟨y, hy, hn⟩ := safe_iff.mp hs
    have e := reset_unique lip hx hy hr
    exact hn (e ▸ hr)

def ar (w : ℕ → ℝ) (t : ℝ) (i : ℕ) (u : ℝ) : ℝ := w i - t * u

theorem ar_closed (w : ℕ → ℝ) {t : ℝ} (ht : 0 ≤ t) (m : ℕ) :
    ∃ x, Closed (ar w t) (m + 1) x := by
  let g := fun x => orbit (ar w t) x (m + 1)
  let b := max (w m) 0
  have hb : 0 ≤ b := le_max_right _ _
  have horb : ∀ j, Continuous (fun x => orbit (ar w t) x j) := by
    intro j
    induction j with
    | zero => exact continuous_id
    | succ j ih =>
      simp only [orbit, ar]
      exact (continuous_const.sub (continuous_const.mul ih)).max continuous_const
  have hnon : 0 ≤ orbit (ar w t) b m := by
    cases m with
    | zero => exact hb
    | succ j => rw [orbit]; exact le_max_right _ _
  have hg : g b ≤ b := by
    change max (w m - t * orbit (ar w t) b m) 0 ≤ b
    exact max_le ((sub_le_self _ (mul_nonneg ht hnon)).trans (le_max_left _ _)) hb
  have hg0 : 0 ≤ g 0 := by unfold g; rw [orbit]; exact le_max_right _ _
  have hcont : Continuous (fun x => x - g x) := continuous_id.sub (horb (m+1))
  obtain ⟨x, hx, he⟩ := intermediate_value_Icc hb hcont.continuousOn
    (show (0 : ℝ) ∈ Set.Icc (0 - g 0) (b - g b) from
      ⟨sub_nonpos.mpr hg0, sub_nonneg.mpr hg⟩)
  exact ⟨x, hx.1, (sub_eq_zero.mp he).symm⟩

theorem ar_dichotomy (w : ℕ → ℝ) {t : ℝ} (ht : 0 ≤ t) (ht' : t ≤ 1) (m : ℕ) :
    (¬ Safe (ar w t) (m+1)) ↔
      ∃! x, Closed (ar w t) (m+1) x ∧ Reset (ar w t) (m+1) x := by
  apply reset_dichotomy _ (ar_closed w ht m)
  intro i u v
  have e : ar w t i u - ar w t i v = t * (v-u) := by unfold ar; ring
  rw [e, abs_mul, abs_of_nonneg ht, abs_sub_comm v u]
  exact mul_le_of_le_one_left (abs_nonneg _) ht'

end
#print axioms CyclicResets.reset_unique
#print axioms CyclicResets.safe_iff
#print axioms CyclicResets.ar_dichotomy
end CyclicResets
