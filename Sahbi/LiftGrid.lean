module

public import Sahbi.Incidences
public import Sahbi.Local

@[expose] public section

/- Transport the fixed finite types to zero-based integer coordinates.
   Site, row and whole-board weights are preserved exactly. -/
namespace Sahbi.Crossing
open Finset
open scoped Classical

variable {m n : Nat} {u v : Grid m n} {S : Finset (Grid m n)} {z : Point}

def coord (v : Grid m n) : Point := ((v.2.val : Int), v.1.val)

def liftSet (S : Finset (Grid m n)) (z : Point) : Prop :=
  ∃ v ∈ S, coord v = z

def liftEnds (S : Finset (Grid m n)) (z : Point) : Prop :=
  ∃ v, endpoint Adj S v ∧ coord v = z

theorem coord_inj (e : coord u = coord v) : u = v := by
  obtain ⟨h₁, h₂⟩ := Prod.mk.inj e
  exact Prod.ext (Fin.ext (by omega)) (Fin.ext (by omega))

theorem coord_step : Step (coord u) (coord v) ↔ Adj u v := by
  simp only [Step, Hor, Ver, coord, Adj, ← Fin.val_inj]
  omega

theorem coord_mem (u : Grid m n) : coord u ∈ rect n m := by
  rw [mem_rect]
  dsimp [coord]
  omega

theorem exists_coord (hz : z ∈ rect n m) : ∃ v : Grid m n, coord v = z := by
  rw [mem_rect] at hz
  refine ⟨(⟨z.2.toNat, by omega⟩, ⟨z.1.toNat, by omega⟩), ?_⟩
  apply Prod.ext <;> dsimp [coord] <;> omega

theorem liftSet_iff : liftSet S (coord u) ↔ u ∈ S := by
  constructor
  · rintro ⟨v, hv, e⟩
    exact coord_inj e ▸ hv
  · exact fun h => ⟨u, h, rfl⟩

theorem liftEnds_iff : liftEnds S (coord u) ↔ endpoint Adj S u := by
  constructor
  · rintro ⟨v, hv, e⟩
    exact coord_inj e ▸ hv
  · exact fun h => ⟨u, h, rfl⟩

theorem liftEnds_sub (S : Finset (Grid m n)) (z : Point) (hz : liftEnds S z) :
    liftSet S z := by
  obtain ⟨v, hv, e⟩ := hz
  exact ⟨v, hv.1, e⟩

theorem liftSet_in (S : Finset (Grid m n)) (z : Point) (hz : liftSet S z) :
    z ∈ rect n m := by
  obtain ⟨v, _, rfl⟩ := hz
  exact coord_mem v

theorem liftEnds_in (S : Finset (Grid m n)) (z : Point) (hz : liftEnds S z) :
    z ∈ rect n m := liftSet_in S z (liftEnds_sub S z hz)

noncomputable def gridBlocks (S : Finset (Grid m n)) : Blocks (liftEnds S) (Point → Prop) :=
  components (liftEnds S) (rect n m) (liftEnds_in S)

theorem lift_single : Single (liftSet S) (liftEnds S) (coord u) ↔ u ∈ singles Adj S := by
  simp only [Single, singles, mem_filter, liftSet_iff, liftEnds_iff]

theorem lift_single_restrict (hc : controlled Adj S) :
    ∀ z, Single (liftSet S) (liftEnds S) z → ∀ u v,
    liftSet S u → liftSet S v → Step z u → Step z v → u = v := by
  rintro z ⟨⟨a, ha, rfl⟩, he⟩ u v ⟨b, hb, rfl⟩ ⟨c, hc', rfl⟩ h₁ h₂
  have hs : a ∈ singles Adj S :=
    lift_single.mp ⟨liftSet_iff.mpr ha, he⟩
  exact congrArg coord (single_restrict hc hs hb hc' (coord_step.mp h₁) (coord_step.mp h₂))

theorem tally_site (S : Finset (Grid m n)) (u : Grid m n) :
    tally (liftSet S) (liftEnds S) (coord u) = Sahbi.site S u := by
  by_cases hp : endpoint Adj S u
  · simp [tally, liftEnds_iff, hp, Sahbi.site, singles, hp.1]
  · by_cases ho : u ∈ S <;> simp [tally, liftEnds_iff, liftSet_iff, hp, Sahbi.site, singles, ho]

theorem total_grid (S : Finset (Grid m n)) :
    total (liftSet S) (liftEnds S) n m = ∑ v : Grid m n, Sahbi.site S v := by
  symm
  unfold total
  refine sum_bij (fun v _ => coord v) (fun v _ => coord_mem v) ?_ ?_ ?_
  · exact fun _ _ _ _ he => coord_inj he
  · intro z hz
    obtain ⟨v, hv⟩ := exists_coord hz
    exact ⟨v, mem_univ v, hv⟩
  · exact fun v _ => (tally_site S v).symm

private theorem score_site (S : Finset (Grid m n)) (v : Grid m n) :
    Sahbi.site S v = (if v ∈ S then 1 else 0) +
      (if v ∈ singles Adj S then 1 else 0) - 1 := by
  by_cases ho : v ∈ S
  · by_cases hs : v ∈ singles Adj S <;> simp [Sahbi.site, ho, hs]
  · have hs : v ∉ singles Adj S := fun h => ho (mem_filter.mp h).1
    simp [Sahbi.site, ho, hs]

private theorem sum_mem (S : Finset (Grid m n)) :
    (∑ v : Grid m n, if v ∈ S then (1 : Int) else 0) = S.card := by
  rw [sum_boole]
  have e : (univ.filter (fun v => v ∈ S)) = S := by ext; simp
  rw [e]

theorem total_score (S : Finset (Grid m n)) :
    total (liftSet S) (liftEnds S) n m =
      (S.card : Int) + (singles Adj S).card - (m : Int) * n := by
  rw [total_grid]
  simp only [score_site, sum_sub_distrib, sum_add_distrib, sum_mem, sum_const,
    nsmul_eq_mul, Int.mul_one, card_univ, Grid, Fintype.card_prod, Fintype.card_fin,
    Nat.cast_mul]

theorem line_row (S : Finset (Grid m n)) (i : Fin m) :
    line (liftSet S) (liftEnds S) n i.val = ∑ j : Fin n, Sahbi.site S (i,j) := by
  symm
  unfold line
  refine sum_bij (fun j _ => (j.val : Int)) ?_ ?_ ?_ ?_
  · intro j _
    rw [mem_Ico]; omega
  · intro j _ k _ e
    exact Fin.ext (by omega)
  · intro x hx
    rw [mem_Ico] at hx
    refine ⟨⟨x.toNat, by omega⟩, mem_univ _, ?_⟩
    dsimp; omega
  · exact fun j _ => (tally_site S (i,j)).symm

theorem line_col (S : Finset (Grid m n)) (j : Fin n) :
    line (flipSet (liftSet S)) (flipSet (liftEnds S)) m j.val =
      ∑ i : Fin m, Sahbi.site S (i,j) := by
  symm
  unfold line
  refine sum_bij (fun i _ => (i.val : Int)) ?_ ?_ ?_ ?_
  · intro i _
    rw [mem_Ico]; omega
  · intro i _ k _ e
    exact Fin.ext (by omega)
  · intro x hx
    rw [mem_Ico] at hx
    refine ⟨⟨x.toNat, by omega⟩, mem_univ _, ?_⟩
    dsimp; omega
  · intro i _
    rw [← tally_site S (i,j)]
    by_cases hp : liftEnds S (coord (i,j)) <;>
      by_cases ho : liftSet S (coord (i,j)) <;>
      simp only [tally, flipSet, coord, Prod.swap] at hp ho ⊢ <;> simp [hp, ho]

end Sahbi.Crossing
