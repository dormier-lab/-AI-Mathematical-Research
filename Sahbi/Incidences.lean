module

public import Mathlib.Data.Int.Interval
public import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Sahbi.PortCut

@[expose] public section

/- Port accounting on the actual finite rectangle. Coordinates are zero based. -/
namespace Sahbi.Crossing
open Finset
open scoped Classical

def rect (w h : Int) : Finset Point := Ico 0 w ×ˢ Ico 0 h
def pairs (w h : Int) : Finset Point := rect w (h-1)
def north (u : Point) : Point := (u.1,u.2+1)

def Single (O P : Point → Prop) (u : Point) : Prop := O u ∧ ¬ P u
def TT (O P : Point → Prop) (u : Point) : Prop :=
  Single O P u ∧ Single O P (north u)
def BB (O : Point → Prop) (u : Point) : Prop := ¬ O u ∧ ¬ O (north u)

noncomputable def tally (O P : Point → Prop) (u : Point) : Int :=
  if P u then 0 else if O u then 1 else -1

noncomputable def total (O P : Point → Prop) (w h : Int) : Int :=
  ∑ z ∈ rect w h, tally O P z

noncomputable def line (O P : Point → Prop) (w y : Int) : Int :=
  ∑ x ∈ Ico 0 w, tally O P (x,y)

noncomputable def incidence (O P K : Point → Prop) (u : Point) : Int :=
  (if K u then tally O P (north u) else 0) +
  (if K (north u) then tally O P u else 0)

noncomputable def excess (O P K : Point → Prop) (w h : Int) : Int :=
  ∑ z ∈ pairs w h, incidence O P K z

/-- A finite partition of the matched sites into connected blocks. -/
structure Blocks (P : Point → Prop) (ι : Type) where
  keys : Finset ι
  mem : ι → Point → Prop
  sub : ∀ i ∈ keys, ∀ z, mem i z → P z
  cover : ∀ z, P z → ∃ i ∈ keys, mem i z
  unique : ∀ i ∈ keys, ∀ j ∈ keys, ∀ z, mem i z → mem j z → i = j
  path : ∀ i ∈ keys, ∀ u v, mem i u → mem i v → Walk (mem i) u v

variable {ι : Type} {O P K : Point → Prop} {w h : Int} {u v : Point}

theorem mem_rect : u ∈ rect w h ↔ (0 ≤ u.1 ∧ u.1 < w) ∧ (0 ≤ u.2 ∧ u.2 < h) := by
  simp only [rect, mem_product, mem_Ico]

theorem mem_pairs : u ∈ pairs w h ↔ (0 ≤ u.1 ∧ u.1 < w) ∧ (0 ≤ u.2 ∧ u.2+1 < h) := by
  rw [pairs, mem_rect]
  omega

theorem flip_total (O P : Point → Prop) (w h : Int) :
    total (flipSet O) (flipSet P) h w = total O P w h := by
  unfold total
  refine sum_bij' (fun z _ => z.swap) (fun z _ => z.swap) ?_ ?_ ?_ ?_ ?_
  · intro z hz
    exact mem_rect.mpr (mem_rect.mp hz).symm
  · intro z hz
    exact mem_rect.mpr (mem_rect.mp hz).symm
  · intro z _
    rfl
  · intro z _
    rfl
  · intro z _
    by_cases hp : P z.swap <;> by_cases ho : O z.swap <;> simp [tally, flipSet, hp, ho]

def Blocks.flip (C : Blocks P ι) : Blocks (flipSet P) ι where
  keys := C.keys
  mem := fun i => flipSet (C.mem i)
  sub := fun i hi z hz => C.sub i hi z.swap hz
  cover := fun z hz => C.cover z.swap hz
  unique := fun i hi j hj z hz hz' => C.unique i hi j hj z.swap hz hz'
  path := fun i hi u v hu hv => (C.path i hi u.swap v.swap hu hv).swap

theorem Walk.internal (r : Walk P u v) : Walk (Walk P u) u v := by
  induction r with
  | start hu => exact .start (.start hu)
  | next r s hv ih => exact ih.next s (r.next s hv)

/-- No ordering of components is needed: use the reachable sets as keys. -/
noncomputable def components (P : Point → Prop) (s : Finset Point)
    (bound : ∀ z, P z → z ∈ s) : Blocks P (Point → Prop) where
  keys := (s.filter P).image (Walk P)
  mem := fun i => i
  sub := by
    intro i hi z hz
    obtain ⟨x, _, rfl⟩ := mem_image.mp hi
    exact hz.last
  cover := by
    intro z hz
    exact ⟨Walk P z, mem_image.mpr ⟨z, mem_filter.mpr ⟨bound z hz, hz⟩, rfl⟩,
      Walk.start hz⟩
  unique := by
    intro i hi j hj z hz hz'
    obtain ⟨x, _, rfl⟩ := mem_image.mp hi
    obtain ⟨y, _, rfl⟩ := mem_image.mp hj
    funext t
    apply propext
    exact ⟨fun h => (hz'.trans hz.symm).trans h, fun h => (hz.trans hz'.symm).trans h⟩
  path := by
    intro i hi u v hu hv
    obtain ⟨x, _, rfl⟩ := mem_image.mp hi
    exact hu.internal.symm.trans hv.internal

private theorem Blocks.indicator_sum (C : Blocks P ι) (u : Point) (d : Int) :
    (∑ i ∈ C.keys, if C.mem i u then d else 0) = if P u then d else 0 := by
  by_cases hp : P u
  · obtain ⟨i, hi, hu⟩ := C.cover u hp
    rw [sum_eq_single_of_mem i hi, ite_eq_left hu, ite_eq_left hp]
    intro j hj hji
    exact ite_eq_right (fun hj' => hji (C.unique j hj i hi u hj' hu))
  · rw [ite_eq_right hp]
    exact sum_eq_zero (fun i hi => ite_eq_right (fun hu => hp (C.sub i hi u hu)))

private theorem split_point (C : Blocks P ι) (ho : ∀ z, P z → O z) (u : Point) :
    tally O P u + tally O P (north u) =
      (if TT O P u then 2 else 0) - (if BB O u then 2 else 0) +
      ∑ i ∈ C.keys, incidence O P (C.mem i) u := by
  simp only [incidence, sum_add_distrib, Blocks.indicator_sum]
  have h₀ := ho u
  have h₁ := ho (north u)
  by_cases hpu : P u <;> by_cases hpv : P (north u) <;>
    by_cases hou : O u <;> by_cases hov : O (north u) <;>
    simp_all [tally, TT, Single, BB]

private theorem column_sum (f : Int → Int) (hh : 1 ≤ h) :
    (∑ y ∈ Ico 0 (h-1), (f y + f (y+1))) =
      2 * (∑ y ∈ Ico 0 h, f y) - f 0 - f (h-1) := by
  have e₁ : insert (h-1) (Ico 0 (h-1)) = Ico 0 h := by
    ext x; simp only [mem_insert, mem_Ico]; omega
  have e₂ : insert 0 (Ico 1 h) = Ico 0 h := by
    ext x; simp only [mem_insert, mem_Ico]; omega
  have h₁ : (∑ y ∈ Ico 0 h, f y) = f (h-1) + ∑ y ∈ Ico 0 (h-1), f y := by
    rw [← e₁, sum_insert (by simp)]
  have h₂ : (∑ y ∈ Ico 0 h, f y) = f 0 + ∑ y ∈ Ico 1 h, f y := by
    rw [← e₂, sum_insert (by simp)]
  have h₃ : (∑ y ∈ Ico 0 (h-1), f (y+1)) = ∑ y ∈ Ico 1 h, f y := by
    refine sum_bij' (fun z _ => z+1) (fun z _ => z-1) ?_ ?_ ?_ ?_ ?_
    · intro z hz
      rw [mem_Ico] at hz ⊢
      omega
    · intro z hz
      rw [mem_Ico] at hz ⊢
      omega
    · intro z _; omega
    · intro z _; omega
    · intro z _; rfl
  rw [sum_add_distrib]
  omega

theorem pairs_sum (O P : Point → Prop) (w : Int) (hh : 1 ≤ h) :
    (∑ u ∈ pairs w h, (tally O P u + tally O P (north u))) =
      2 * total O P w h - line O P w 0 - line O P w (h-1) := by
  unfold pairs total line rect
  rw [sum_product, sum_product, mul_sum, ← sum_sub_distrib, ← sum_sub_distrib]
  exact sum_congr rfl (fun x _ => column_sum (fun y => tally O P (x,y)) hh)

private theorem sum_twos (S : Finset Point) (f : Point → Prop) :
    (∑ z ∈ S, if f z then (2 : Int) else 0) = 2 * ((S.filter f).card : Int) := by
  rw [← sum_filter, sum_const, nsmul_eq_mul, Int.mul_comm]

theorem incidence_identity (C : Blocks P ι) (ho : ∀ z, P z → O z)
    (w : Int) (hh : 1 ≤ h) :
    2 * total O P w h - line O P w 0 - line O P w (h-1) =
      2 * (((pairs w h).filter (TT O P)).card : Int) -
      2 * (((pairs w h).filter (BB O)).card : Int) +
      ∑ i ∈ C.keys, excess O P (C.mem i) w h := by
  rw [← pairs_sum O P w hh]
  simp only [split_point C ho, sum_add_distrib, sum_sub_distrib, sum_twos]
  rw [sum_comm]
  rfl

end Sahbi.Crossing
