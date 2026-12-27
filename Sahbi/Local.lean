module

public import Sahbi.Count

@[expose] public section

namespace Sahbi

open Finset
open scoped Classical

variable {m n : ℕ} {A : Finset (Grid m n)} {M : Grid m n → Grid m n}
  {u v w x : Grid m n} {b : Bool}

def coord (b : Bool) (x : Grid m n) : ℕ :=
  if b then x.2.val else x.1.val

def axis (b : Bool) (v w : Grid m n) : Prop :=
  coord (!b) v = coord (!b) w ∧
  (coord b v + 1 = coord b w ∨ coord b w + 1 = coord b v)

theorem coord_ext (b : Bool) (h : coord b v = coord b w) (g : coord (!b) v = coord (!b) w) :
    v = w := by
  cases b
  · exact Prod.ext (Fin.ext h) (Fin.ext g)
  · exact Prod.ext (Fin.ext g) (Fin.ext h)

theorem axis_iff (b : Bool) (v w : Grid m n) :
    Adj v w ↔ axis b v w ∨ axis (!b) v w := by
  cases b <;> simp only [axis, coord, Adj, Bool.not_false, Bool.not_true, Bool.false_eq_true,
    ite_false, ite_true, Fin.val_inj]
  · exact or_comm

theorem axis_cap (b : Bool) : DegBound (@axis m n b) 2 := by
  intro T v
  refine two_slots _ (coord b) (coord b v) ?_ ?_
  · intro x hx y hy he
    have h1 := (mem_filter.mp hx).2.1
    have h2 := (mem_filter.mp hy).2.1
    exact coord_ext b he (h1.symm.trans h2)
  · intro x hx
    exact (mem_filter.mp hx).2.2

theorem single_restrict (hc : controlled Adj A) (hv : v ∈ singles Adj A)
    (hu : u ∈ A) (hw : w ∈ A) (hvu : Adj v u) (hvw : Adj v w) : u = w := by
  obtain ⟨hv, hnot⟩ := mem_filter.mp hv
  have hd := (hc v hv).resolve_right (fun h => hnot ⟨hv, h⟩)
  exact card_le_one_iff.mp hd (mem_filter.mpr ⟨hu, hvu⟩) (mem_filter.mpr ⟨hw, hvw⟩)

theorem forced_endpoint (hc : controlled Adj A) (hv : v ∈ A)
    (hu : u ∈ A) (hw : w ∈ A) (hvu : Adj v u) (hvw : Adj v w) (hne : u ≠ w) :
    endpoint Adj A v := by
  refine ⟨hv, (hc v hv).resolve_left ?_⟩
  intro hlow
  exact hne (card_le_one_iff.mp hlow (mem_filter.mpr ⟨hu, hvu⟩) (mem_filter.mpr ⟨hw, hvw⟩))

theorem axis_choices (hu : axis b v u) (hw : axis b v w) (hne : u ≠ w)
    (a : ℕ) (ha : coord b v + 1 = a ∨ a + 1 = coord b v) :
    a = coord b u ∨ a = coord b w := by
  have hdiff : coord b u ≠ coord b w :=
    fun he => hne (coord_ext b he (hu.1.symm.trans hw.1))
  have h1 := hu.2
  have h2 := hw.2
  omega

theorem perpendicular_mate (hu : u ∈ singles Adj A) (hw : w ∈ singles Adj A)
    (hvu : axis b v u) (hvw : axis b v w) (hne : u ≠ w)
    (hx : endpoint Adj A x) (h : Adj v x) : axis (!b) v x := by
  refine ((axis_iff b v x).mp h).resolve_left ?_
  intro hax
  rcases axis_choices hvu hvw hne _ hax.2 with he | he
  · have hh := coord_ext b he (hax.1.symm.trans hvu.1)
    exact (mem_filter.mp hu).2 (hh ▸ hx)
  · have hh := coord_ext b he (hax.1.symm.trans hvw.1)
    exact (mem_filter.mp hw).2 (hh ▸ hx)

theorem displaced_neighbor {y : Grid m n} (hc : controlled Adj A)
    (hu : u ∈ singles Adj A) (hv : v ∈ A)
    (hvu : axis b v u) (hvx : axis (!b) v x) (hxy : axis b x y)
    (hy : y ∈ A) (he : coord b y = coord b u) : False := by
  have hback : Adj u v := adj_symm ((axis_iff b v u).mpr (Or.inl hvu))
  have hside : Adj u y := by
    apply (axis_iff b u y).mpr
    right
    unfold axis
    rw [Bool.not_not]
    refine ⟨he.symm, ?_⟩
    rw [← hvu.1, ← hxy.1]
    exact hvx.2
  have hvy := single_restrict hc hu hv hy hback hside
  have hh := hvx.2
  have hq := hxy.1
  rw [← hvy] at hq
  omega

theorem no_tpt (hc : controlled Adj A) (hm : perfect Adj A M)
    (hu : u ∈ singles Adj A) (hv : v ∈ A) (hw : w ∈ singles Adj A)
    (hvu : axis b v u) (hvw : axis b v w) (hne : u ≠ w) : False := by
  have h1 := (axis_iff b v u).mpr (Or.inl hvu)
  have h2 := (axis_iff b v w).mpr (Or.inl hvw)
  have hp := forced_endpoint hc hv (mem_filter.mp hu).1 (mem_filter.mp hw).1 h1 h2 hne
  obtain ⟨hx, hmate, _⟩ := hm v hp
  have hvx := perpendicular_mate hu hw hvu hvw hne hx hmate
  have he := hvx.1
  rw [Bool.not_not] at he
  have hs : A.filter (Adj (M v)) ⊆ A.filter (axis (!b) (M v)) := by
    intro y hy
    obtain ⟨hy, hxy⟩ := mem_filter.mp hy
    refine mem_filter.mpr ⟨hy, ((axis_iff b (M v) y).mp hxy).resolve_left ?_⟩
    intro hax
    have hy' := hax.2
    rw [← he] at hy'
    rcases axis_choices hvu hvw hne _ hy' with he' | he'
    · exact displaced_neighbor hc hu hv hvu hvx hax hy he'
    · exact displaced_neighbor hc hw hv hvw hvx hax hy he'
  have hcap := (card_le_card hs).trans (axis_cap (!b) A (M v))
  have hthree := hx.2
  omega

noncomputable def site (A : Finset (Grid m n)) (x : Grid m n) : ℤ :=
  if x ∈ singles Adj A then 1 else if x ∈ A then 0 else -1

theorem site_le (A : Finset (Grid m n)) (x : Grid m n) : site A x ≤ 1 := by
  unfold site
  split_ifs <;> omega

theorem site_nonpos (hx : x ∉ singles Adj A) : site A x ≤ 0 := by
  unfold site
  rw [ite_eq_right hx]
  split <;> omega

theorem site_blank (hx : x ∉ A) : site A x = -1 := by
  have hs : x ∉ singles Adj A := fun h => hx (mem_filter.mp h).1
  simp [site, hs, hx]

theorem axis_triple (hc : controlled Adj A) (hm : perfect Adj A M)
    (hvu : axis b v u) (hvw : axis b v w) (hne : u ≠ w) :
    site A u + site A v + site A w ≤ 1 := by
  have h1 := site_le A u
  have h2 := site_le A v
  have h3 := site_le A w
  by_cases hu : u ∈ A
  · by_cases hv : v ∈ A
    · by_cases hw : w ∈ A
      · have hv' : v ∉ singles Adj A := by
          intro h
          exact hne (single_restrict hc h hu hw ((axis_iff b _ _).mpr (Or.inl hvu))
            ((axis_iff b _ _).mpr (Or.inl hvw)))
        have hmid := site_nonpos hv'
        by_cases hu' : u ∈ singles Adj A
        · have hw' : w ∉ singles Adj A := fun h => no_tpt hc hm hu' hv h hvu hvw hne
          have hr := site_nonpos hw'
          omega
        · have hl := site_nonpos hu'
          omega
      · rw [site_blank hw]
        omega
    · rw [site_blank hv]
      omega
  · rw [site_blank hu]
    omega

theorem row_triple (hc : controlled Adj A) (hm : perfect Adj A M)
    (i : Fin m) (x y z : Fin n) (hxy : x.val + 1 = y.val) (hyz : y.val + 1 = z.val) :
    site A (i,x) + site A (i,y) + site A (i,z) ≤ 1 := by
  apply axis_triple (u := (i,x)) (v := (i,y)) (w := (i,z)) (b := true) hc hm ⟨rfl, Or.inr hxy⟩ ⟨rfl, Or.inl hyz⟩
  intro he
  have hxz : x = z := congrArg Prod.snd he
  omega

theorem column_triple (hc : controlled Adj A) (hm : perfect Adj A M)
    (j : Fin n) (x y z : Fin m) (hxy : x.val + 1 = y.val) (hyz : y.val + 1 = z.val) :
    site A (x,j) + site A (y,j) + site A (z,j) ≤ 1 := by
  apply axis_triple (u := (x,j)) (v := (y,j)) (w := (z,j)) (b := false) hc hm ⟨rfl, Or.inr hxy⟩ ⟨rfl, Or.inl hyz⟩
  intro he
  have hxz : x = z := congrArg Prod.fst he
  omega

end Sahbi
