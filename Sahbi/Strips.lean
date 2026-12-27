module

public import Sahbi.Ends

@[expose] public section

namespace Sahbi.Rungs

open Finset
open scoped Classical

variable {V : Type} {R : V → V → Prop} {A : Finset V}
  {W : V → Prop} {M : V → V} {d : ℕ}

variable (L : Rungs R A (Fin d))

def lined : Prop := ∀ i j : Fin d, i.val + 1 = j.val → L.rail i j

def first (h : 1 ≤ d) : Fin d := ⟨0, h⟩

def last (h : 1 ≤ d) : Fin d := ⟨d - 1, by omega⟩

theorem interior_closed (hm : perfect R A M) (hs : ∀ {x y}, R x y → R y x)
    (hl : L.lined) (b : Bool) (i : Fin d)
    (hi : 0 < i.val) (hj : i.val + 1 < d) :
    M (L.pt (b, i)) ∈ Set.range L.pt := by
  let u : Fin d := ⟨i.val - 1, by omega⟩
  let w : Fin d := ⟨i.val + 1, hj⟩
  let x := L.pt (b, i)
  let a := L.pt (!b, i)
  let p := L.pt (b, u)
  let q := L.pt (b, w)
  have he : u.val + 1 = i.val := by dsimp [u]; omega
  have hw : i.val + 1 = w.val := rfl
  have ha : a ∈ A.filter (R x) := mem_filter.mpr ⟨(L.ends _).1, L.rung (b, i)⟩
  have hp : p ∈ A.filter (R x) := mem_filter.mpr ⟨(L.ends _).1, hs (hl u i he b)⟩
  have hq : q ∈ A.filter (R x) := mem_filter.mpr ⟨(L.ends _).1, hl i w hw b⟩
  have hap : a ≠ p := by
    intro h
    have hc : (!b) = b := congrArg Prod.fst (L.inj h)
    cases b <;> contradiction
  have haq : a ≠ q := by
    intro h
    have hc : (!b) = b := congrArg Prod.fst (L.inj h)
    cases b <;> contradiction
  have hpq : p ≠ q := by
    intro h
    have hc : u = w := congrArg Prod.snd (L.inj h)
    omega
  have hcard : ({a, p, q} : Finset V).card = 3 := by
    rw [card_insert_of_notMem (by simp [hap, haq]), card_pair hpq]
  have hsub : ({a, p, q} : Finset V) ⊆ A.filter (R x) := by
    intro y hy
    simp only [mem_insert, mem_singleton] at hy
    rcases hy with rfl | rfl | rfl <;> assumption
  have hx : endpoint R A x := L.ends _
  have heq := eq_of_subset_of_card_le hsub (by rw [hcard, hx.2])
  have hy : M x ∈ A.filter (R x) := mem_filter.mpr ⟨(hm x hx).1.1, (hm x hx).2.1⟩
  rw [← heq] at hy
  simp only [mem_insert, mem_singleton] at hy
  rcases hy with hy | hy | hy
  · exact ⟨(!b, i), hy.symm⟩
  · exact ⟨(b, u), hy.symm⟩
  · exact ⟨(b, w), hy.symm⟩

theorem corners_only (hm : perfect R A M) (hs : ∀ {x y}, R x y → R y x)
    (hl : L.lined) (hd : 1 ≤ d) (q : Bool × Fin d) (h : L.outside M q) :
    q.2 = first hd ∨ q.2 = last hd := by
  by_cases h0 : q.2.val = 0
  · exact Or.inl (Fin.ext h0)
  by_cases h1 : q.2.val = d - 1
  · exact Or.inr (Fin.ext h1)
  exact (h (L.interior_closed hm hs hl q.1 q.2 (by omega) (by omega))).elim

theorem strip_ends (hm : uniquePerfect R A M) (hb : bipartition R W)
    (hs : ∀ {x y}, R x y → R y x) (hl : L.lined) (hd : 3 ≤ d) :
    let a := first (show 1 ≤ d by omega)
    let b := last (show 1 ≤ d by omega)
    (∀ x, L.outside M (x, a) ∧ L.outside M (x, b)) ∨
      ∃ x y, L.outside M (x, a) ∧ L.outside M (y, b) ∧
        (∀ q, L.outside M q → q = (x, a) ∨ q = (y, b)) ∧
        (W (L.pt (x, a)) ↔ ¬ W (L.pt (y, b))) := by
  have h1 : 1 ≤ d := by omega
  have ha : L.railOff (fun i => i ≠ first h1) := by
    refine ⟨⟨1, by omega⟩, ⟨2, by omega⟩, ?_, ?_, ?_, hl _ _ rfl⟩
    all_goals simp [first]
  have hb' : L.railOff (fun i => i ≠ last h1) := by
    refine ⟨⟨0, by omega⟩, ⟨1, by omega⟩, ?_, ?_, ?_, hl _ _ rfl⟩
    all_goals simp only [last, ne_eq, Fin.mk.injEq]; omega
  have hne : first h1 ≠ last h1 := by
    simp only [first, last, ne_eq, Fin.mk.injEq]
    omega
  exact L.classify_ends hm hb hs hne ha hb' (L.corners_only hm.1 hs hl h1)

theorem long_strip (hm : uniquePerfect R A M) (hb : bipartition R W)
    (hs : ∀ {x y}, R x y → R y x) (hl : L.lined) (hd : 4 ≤ d) :
    let a := first (show 1 ≤ d by omega)
    let b := last (show 1 ≤ d by omega)
    ∃ x y, L.outside M (x, a) ∧ L.outside M (y, b) ∧
      (∀ q, L.outside M q → q = (x, a) ∨ q = (y, b)) ∧
      (W (L.pt (x, a)) ↔ ¬ W (L.pt (y, b))) := by
  have h1 : 1 ≤ d := by omega
  have hi : L.railOff (fun i => i ≠ first h1 ∧ i ≠ last h1) := by
    refine ⟨⟨1, by omega⟩, ⟨2, by omega⟩, ?_, ?_, ?_, hl _ _ rfl⟩
    all_goals simp only [first, last, ne_eq, Fin.mk.injEq]; omega
  have hno := L.interior_excludes_four hm hs hi (L.corners_only hm.1 hs hl h1)
  exact (L.strip_ends hm hb hs hl (by omega)).resolve_left hno

theorem along_rail (hb : bipartition R W) (hl : L.lined)
    (b : Bool) (hd : 1 ≤ d) (i : Fin d) :
    W (L.pt (b, i)) ↔ ((i.val % 2 = 0) ↔ W (L.pt (b, first hd))) := by
  obtain ⟨i, hi⟩ := i
  induction i with
  | zero =>
    change W (L.pt (b, first hd)) ↔ ((0 % 2 = 0) ↔ W (L.pt (b, first hd)))
    simp
  | succ i ih =>
    let u : Fin d := ⟨i, by omega⟩
    let v : Fin d := ⟨i + 1, hi⟩
    have hstep := hb (hl u v rfl b)
    have hprev : W (L.pt (b, u)) ↔ ((i % 2 = 0) ↔ W (L.pt (b, first hd))) := ih (by omega)
    have hpar : ((i + 1) % 2 = 0) ↔ ¬ (i % 2 = 0) := by omega
    change W (L.pt (b, v)) ↔ (((i + 1) % 2 = 0) ↔ W (L.pt (b, first hd)))
    rw [hpar]
    tauto

theorem color_parity (hb : bipartition R W) (hl : L.lined)
    (hd : 1 ≤ d) {x y : Bool}
    (hopp : W (L.pt (x, first hd)) ↔ ¬ W (L.pt (y, last hd))) :
    x = y ↔ d % 2 = 0 := by
  have hpar := L.along_rail hb hl y hd (last hd)
  have hp : ((last hd).val % 2 = 0) ↔ ¬ (d % 2 = 0) := by
    dsimp [last]
    omega
  rw [hp] at hpar
  by_cases hxy : x = y
  · subst x
    simp only [true_iff]
    tauto
  · have hnot : (!x) = y := by
      cases x <;> cases y <;> simp_all
    have he := hb (L.rung (x, first hd))
    change W (L.pt (x, first hd)) ↔ ¬ W (L.pt (!x, first hd)) at he
    rw [hnot] at he
    tauto

end Sahbi.Rungs
