module

public import Sahbi.EvenTurn
public import Sahbi.EvenCapacity

@[expose] public section

/- A single counting argument covers both a whole board and the even
   core with one additional row or column. The pairing never truncates
   a tile. The ambient occupation and matching are left unchanged. -/
namespace Sahbi.Crossing
open Finset
open scoped Classical

variable {O P : Point → Prop} {M : Point → Point} {w h : Nat}

namespace Tile

theorem land_arrival {y : Point} {d : Bool} (hw : w%2 = 0) (hh : h%2 = 0)
    (hc : EvenRules O P M) (ho : ∀ a, O a → a ∈ rect ((w : Int)+1) ((h : Int)+1))
    (hx : out d y ∈ rect w h) (hy : y ∈ rect w h) (har : Arrival O P M d y) :
    Lands O P M w h (M y) := by
  by_cases he : O (ins d y) ∧ O (diag y)
  · have hz := force_full hc he.1 (full_other (hc.sub _ har.dest) he.2 d)
    by_cases hm : M (ins d y) = out (!d) (ins d y)
    · have hb := make_bend hc har hz hm
      have hl := bend_core hc ho hy hb
      have hside : out d (out (!d) y) ∈ rect w h := by
        have hxy : out d (out (!d) y) = out (!d) (out d y) := by cases d <;> rfl
        rw [hxy]
        exact turn_corner_in d hx hl
      have ht := land_bend hw hh hc hl hside hb
      rwa [out_out] at ht
    · by_cases hp : P (diag y)
      · exact land_stop hc hy har (fun _ _ => ⟨hp,hm⟩)
      · exact land_straight hw hh hc hy har hz ⟨he.2,hp⟩ hm
  · exact land_stop hc hy har (fun hz hu => (he ⟨hz,hu⟩).elim)

theorem route {x : Point} (hw : w%2 = 0) (hh : h%2 = 0)
    (hc : EvenRules O P M) (ho : ∀ a, O a → a ∈ rect ((w : Int)+1) ((h : Int)+1))
    (hx : x ∈ rect w h) (hs : Signal O P M x) : Lands O P M w h x := by
  obtain ⟨d,hp⟩ := hs
  have ha := arrival_of_pulse hc hp
  have hr := land_arrival hw hh hc ho (by rwa [out_out]) (pulse_in hc ho hx hp) ha
  rwa [ha.back,out_out] at hr

/- Every signal is in the image of the decoder. Subtract the non-starting
   signals on the two sides. No path, cycle or termination lemma is needed. -/
theorem starts_le_charges (hw : w%2 = 0) (hh : h%2 = 0)
    (hc : EvenRules O P M) (ho : ∀ a, O a → a ∈ rect ((w : Int)+1) ((h : Int)+1)) :
    ((rect w h).filter (Start O P)).card ≤ ((rect w h).filter (Charge O P M)).card := by
  let R := rect w h
  let S := R.filter (Signal O P M)
  let A := R.filter (Start O P)
  let B := R.filter (Charge O P M)
  have has : A ⊆ S := by
    intro x hx
    obtain ⟨hr,ha⟩ := mem_filter.mp hx
    exact mem_filter.mpr ⟨hr,start_signal hc ha⟩
  have hs : S ⊆ ((S \ A) ∪ B).image (decode O M) := by
    intro x hx
    obtain ⟨hr,hp⟩ := mem_filter.mp hx
    obtain ⟨z,hz,hout,he⟩ := route hw hh hc ho hr hp
    refine mem_image.mpr ⟨z,mem_union.mpr ?_,he⟩
    rcases hout with ⟨hs,hn⟩ | hb
    · exact Or.inl (mem_sdiff.mpr ⟨mem_filter.mpr ⟨hz,hs⟩,fun ha => hn (mem_filter.mp ha).2⟩)
    · exact Or.inr (mem_filter.mpr ⟨hz,hb⟩)
  have ht := ((card_le_card hs).trans card_image_le).trans (card_union_le _ _)
  rw [card_sdiff_of_subset has] at ht
  have hle := card_le_card has
  change A.card ≤ B.card
  omega

theorem sum_ins (hw : w%2 = 0) (hh : h%2 = 0) (f : Point → Int) (d : Bool) :
    (∑ x ∈ rect w h, f (ins d x)) = ∑ x ∈ rect w h, f x := by
  refine sum_bij (fun x _ => ins d x) (fun _ hx => ins_core hw hh hx d) ?_ ?_ ?_
  · intro x _ y _ he
    have hg := congrArg (ins d) he
    rwa [ins_ins,ins_ins] at hg
  · intro x hx
    exact ⟨ins d x,ins_core hw hh hx d,ins_ins d x⟩
  · exact fun _ _ => rfl

theorem sum_diag (hw : w%2 = 0) (hh : h%2 = 0) (f : Point → Int) :
    (∑ x ∈ rect w h, f (diag x)) = ∑ x ∈ rect w h, f x := by
  have ht := sum_ins hw hh (fun y => f (ins false y)) true
  simp only [← show (!true) = false by rfl, ins_cross] at ht
  exact ht.trans (sum_ins hw hh f false)

theorem net_nonpos (hw : w%2 = 0) (hh : h%2 = 0) (hc : EvenRules O P M) :
    (∑ x ∈ rect w h, net O P M x) ≤ 0 := by
  have he : (∑ x ∈ rect w h, (net O P M x + net O P M (ins true x) +
      net O P M (ins false x) + net O P M (diag x))) ≤ 0 := by
    exact sum_nonpos (fun x _ => capacity hc x)
  rw [sum_add_distrib,sum_add_distrib,sum_add_distrib,sum_ins hw hh,sum_ins hw hh,
    sum_diag hw hh] at he
  omega

end Tile

theorem core_le_zero (hw : w%2 = 0) (hh : h%2 = 0)
    (hc : EvenRules O P M) (ho : ∀ a, O a → a ∈ rect ((w : Int)+1) ((h : Int)+1)) :
    total O P w h ≤ 0 := by
  have hc₁ := Tile.starts_le_charges hw hh hc ho
  have hc₂ := Tile.net_nonpos hw hh hc
  unfold Tile.net at hc₂
  rw [sum_sub_distrib,sum_add_distrib,sum_boole,sum_boole] at hc₂
  unfold total
  change (∑ x ∈ rect w h, tally O P x) + ((rect w h).filter (Tile.Charge O P M)).card -
    ((rect w h).filter (Tile.Start O P)).card ≤ 0 at hc₂
  omega

end Sahbi.Crossing
