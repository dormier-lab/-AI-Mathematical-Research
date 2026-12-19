import Divisibility

namespace CyclicResets
noncomputable section

/-- Linear trajectory with a freely chosen initial state. -/
def fromStart (w : ℕ → ℝ) (t x : ℝ) (i : ℕ) : ℝ :=
  rawPath w t i + (-t)^i * x

theorem fromStart_step (w : ℕ → ℝ) (t x : ℝ) (i : ℕ) :
    fromStart w t x (i+1) = w i - t * fromStart w t x i := by
  simp only [fromStart, rawPath, pow_succ]
  ring

def feasibleStart (w : ℕ → ℝ) (t : ℝ) (n : ℕ) (x : ℝ) : Prop :=
  ∀ i ≤ n, 0 ≤ fromStart w t x i

/-- First contact at index k among indices of its own parity. -/
def firstContact (w : ℕ → ℝ) (t : ℝ) (n k : ℕ) : Prop :=
  ∃ x, feasibleStart w t n x ∧ fromStart w t x k = 0 ∧
    ∀ i < k, i % 2 = k % 2 → 0 < fromStart w t x i

private def wall (w : ℕ → ℝ) (t : ℝ) (i : ℕ) : ℝ := -rawPath w t i / t^i

private lemma level (w : ℕ → ℝ) {t : ℝ} (ht : 0 < t) (x : ℝ) (i : ℕ) :
    fromStart w t x i = t^i * ((if i % 2 = 0 then x else -x) - wall w t i) := by
  unfold fromStart wall
  rw [mul_sub, mul_div_cancel₀ _ (pow_ne_zero _ ht.ne')]
  split
  · next h => rw [(Nat.even_iff.mpr h).neg_pow]; ring
  · next h => rw [(Nat.not_even_iff_odd.mp (mt Nat.even_iff.mp h)).neg_pow]; ring

/-- For each parity present, feasible words partition by a unique contact label.
At a singleton feasible interval the two parities are still counted separately. -/
theorem ar_endpoint_partition (w : ℕ → ℝ) {t : ℝ} (ht : 0 < t)
    {n b : ℕ} (hb : b < 2) (hn : b ≤ n) :
    (∃ x, feasibleStart w t n x) ↔
      ∃! k, k ≤ n ∧ k % 2 = b ∧ firstContact w t n k := by
  let S := (Finset.range (n+1)).filter (fun i => i % 2 = b)
  have mem (i : ℕ) : i ∈ S ↔ i ≤ n ∧ i % 2 = b := by
    simp [S, Nat.lt_succ_iff]
  have ne : S.Nonempty := ⟨b, (mem b).mpr ⟨hn, Nat.mod_eq_of_lt hb⟩⟩
  let f := wall w t
  obtain ⟨j, hj, hjmax⟩ := Finset.exists_max_image S f ne
  let D := S.filter fun i => f i = f j
  have dn : D.Nonempty := ⟨j, Finset.mem_filter.mpr ⟨hj, rfl⟩⟩
  let k := D.min' dn
  obtain ⟨hk, hkj⟩ := Finset.mem_filter.mp (show k ∈ D from D.min'_mem dn)
  obtain ⟨hkn, hkb⟩ := (mem k).mp hk
  have cmp (i : ℕ) (hi : i ∈ S) : f i ≤ f k := by rw [hkj]; exact hjmax i hi
  constructor
  · rintro ⟨x, hx⟩
    let y := if b = 0 then f k else -f k
    have same (i : ℕ) (hi : i % 2 = b) :
        fromStart w t y i = t^i * (f k - f i) := by
      rw [level w ht, hi]
      by_cases h : b = 0 <;> simp [y, h, f]
    have hmove : f k ≤ if b = 0 then x else -x := by
      have e := hx k hkn
      rw [level w ht, hkb] at e
      exact sub_nonneg.mp (nonneg_of_mul_nonneg_right e (pow_pos ht k))
    refine ⟨k, ⟨hkn, hkb, y, ?_, by rw [same k hkb, sub_self, mul_zero], ?_⟩, ?_⟩
    · intro i hi
      by_cases he : i % 2 = b
      · rw [same i he]
        exact mul_nonneg (pow_pos ht i).le (sub_nonneg.mpr (cmp i ((mem i).mpr ⟨hi, he⟩)))
      · apply (hx i hi).trans
        rw [level w ht, level w ht]
        apply mul_le_mul_of_nonneg_left _ (pow_pos ht i).le
        apply sub_le_sub_right
        by_cases h : b = 0
        · simp only [y, if_pos h, if_neg (show i % 2 ≠ 0 by omega), neg_le_neg_iff]
          simpa [h] using hmove
        · simp only [y, if_neg h, if_pos (show i % 2 = 0 by omega)]
          simp only [if_neg h] at hmove
          linarith
    · intro i hi he
      rw [hkb] at he
      rw [same i he]
      apply mul_pos (pow_pos ht i)
      have hs := (mem i).mpr ⟨by omega, he⟩
      apply sub_pos.mpr
      refine lt_of_le_of_ne (cmp i hs) fun e => ?_
      exact (not_le.mpr hi) (D.min'_le i (Finset.mem_filter.mpr ⟨hs, e.trans hkj⟩))
    · rintro l ⟨hl, hlb, z, hz, he, hf⟩
      have e : (if b = 0 then z else -z) = f l := by
        rw [level w ht, hlb] at he
        exact sub_eq_zero.mp ((mul_eq_zero.mp he).resolve_left (pow_ne_zero _ ht.ne'))
      have eq := hz k hkn
      rw [level w ht, hkb, e] at eq
      have ee : f l = f k := le_antisymm (cmp l ((mem l).mpr ⟨hl, hlb⟩))
        (sub_nonneg.mp (nonneg_of_mul_nonneg_right eq (pow_pos ht k)))
      have kl : k ≤ l := D.min'_le l (Finset.mem_filter.mpr
        ⟨(mem l).mpr ⟨hl, hlb⟩, ee.trans hkj⟩)
      by_contra h
      have hpos := hf k (by omega) (hkb.trans hlb.symm)
      rw [level w ht, hkb, e, ee] at hpos
      exact (lt_irrefl (f k)) (sub_pos.mp (pos_of_mul_pos_right hpos (pow_pos ht k).le))
  · rintro ⟨k', ⟨_, _, z, hz, _⟩, _⟩
    exact ⟨z, hz⟩

#print axioms CyclicResets.fromStart_step
#check CyclicResets.ar_endpoint_partition
#print axioms CyclicResets.ar_endpoint_partition

/-- The suffix runs forward. Reverse the prefix, multiply its states by t,
and require strict positivity only at positive even reverse distances. -/
def splitAtZero (w : ℕ → ℝ) (t : ℝ) (n k : ℕ) : Prop :=
  (∀ i ≤ n-k, 0 ≤ rawPath (fun j => w (k+j)) t i) ∧
  (∀ i ≤ k, 0 ≤ rawPath (fun j => w (k-1-j)) t⁻¹ i) ∧
  ∀ i ≤ k, 0 < i → i % 2 = 0 → 0 < rawPath (fun j => w (k-1-j)) t⁻¹ i

private lemma sides (w : ℕ → ℝ) {t x : ℝ} (ht : 0 < t) (k : ℕ)
    (hz : fromStart w t x k = 0) :
    (∀ i, rawPath (fun j => w (k+j)) t i = fromStart w t x (k+i)) ∧
    ∀ i ≤ k, rawPath (fun j => w (k-1-j)) t⁻¹ i = t * fromStart w t x (k-i) := by
  constructor
  · intro i
    induction i with
    | zero => simp [rawPath, hz]
    | succ i ih => rw [rawPath, ih, ← Nat.add_assoc, fromStart_step]
  · intro i
    induction i with
    | zero => intro _; simp [rawPath, hz]
    | succ i ih =>
      intro hi
      rw [rawPath, ih (by omega), inv_mul_cancel_left₀ ht.ne',
        show k-i = k-(i+1)+1 by omega, fromStart_step, show k-1-i = k-(i+1) by omega]
      ring

theorem ar_contact_split (w : ℕ → ℝ) {t : ℝ} (ht : 0 < t) {k n : ℕ} (hk : k ≤ n) :
    firstContact w t n k ↔ splitAtZero w t n k := by
  constructor
  · rintro ⟨x, hx, hz, he⟩
    obtain ⟨f, r⟩ := sides w ht k hz
    refine ⟨?_, ?_, ?_⟩
    · intro i hi
      rw [f]
      exact hx _ (by omega)
    · intro i hi
      rw [r i hi]
      exact mul_nonneg ht.le (hx _ (by omega))
    · intro i hi hp hb
      rw [r i hi]
      exact mul_pos ht (he _ (by omega) (by omega))
  · rintro ⟨hf, hr, he⟩
    let x := -rawPath w t k / (-t)^k
    have hz : fromStart w t x k = 0 := by
      unfold fromStart x
      rw [mul_div_cancel₀ _ (pow_ne_zero _ (neg_ne_zero.mpr ht.ne')), add_neg_cancel]
    obtain ⟨f, r⟩ := sides w ht k hz
    refine ⟨x, ?_, hz, ?_⟩
    · intro i hi
      rcases le_total i k with h | h
      · have a := hr (k-i) (by omega)
        rw [r _ (by omega), show k-(k-i) = i by omega] at a
        exact nonneg_of_mul_nonneg_right a ht
      · have a := hf (i-k) (by omega)
        rw [f, show k+(i-k) = i by omega] at a
        exact a
    · intro i hi hb
      have a := he (k-i) (by omega) (by omega) (by omega)
      rw [r _ (by omega), show k-(k-i) = i by omega] at a
      exact pos_of_mul_pos_right a ht.le

#check CyclicResets.ar_contact_split
#print axioms CyclicResets.ar_contact_split

theorem ar_free_split (w : ℕ → ℝ) {t : ℝ} (ht : 0 < t)
    {n b : ℕ} (hb : b < 2) (hn : b ≤ n) :
    (∃ x, feasibleStart w t n x) ↔
      ∃! k, k ≤ n ∧ k % 2 = b ∧ splitAtZero w t n k := by
  rw [ar_endpoint_partition w ht hb hn]
  have e : (fun k => k ≤ n ∧ k % 2 = b ∧ firstContact w t n k) =
      (fun k => k ≤ n ∧ k % 2 = b ∧ splitAtZero w t n k) := by
    funext k
    by_cases h : k ≤ n
    · simp only [ar_contact_split w ht h]
    · simp [h]
  exact Iff.of_eq (congrArg ExistsUnique e)

#check CyclicResets.ar_free_split
#print axioms CyclicResets.ar_free_split
end
end CyclicResets
