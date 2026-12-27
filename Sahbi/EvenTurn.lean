module

public import Sahbi.EvenSignals

@[expose] public section

/- Write l for the near corner of the second receiving tile. Its neighbors
   in that tile are r = ins d l and s = ins (!d) l; w = diag l is opposite.
   The corner h of the side tile is out d l. -/
namespace Sahbi.Crossing.Tile
open Finset
open scoped Classical

variable {l y x : Point} {w h : Nat} {O P : Point → Prop} {M : Point → Point} {d : Bool}

structure Bend (O P : Point → Prop) (M : Point → Point) (d : Bool) (l : Point) : Prop where
  pl : P l
  pr : P (ins d l)
  ml : M l = ins (!d) l
  mr : M (ins d l) = out (!d) (ins d l)
  hole : ¬ O (out d l)
  rear : O (out (!d) (ins d (out d l)))
  skip : ¬ Linked P M (ins d (out d l)) (out (!d) (ins d (out d l)))

theorem make_bend (hc : EvenRules O P M) (har : Arrival O P M d y)
    (hz : P (ins d y)) (hm : M (ins d y) = out (!d) (ins d y)) :
    Bend O P M d (out (!d) y) := by
  have hr := mate_back hc hz hm
  have h₀ : O (out (!d) y) :=
    hc.occupied har.dest (ins_step (!d) _) (out_step (!d) _) (ins_out_ne _ _ _) har.hole
  have hr₀ : O (ins d (out (!d) y)) := by
    rw [ins_out']
    exact hc.sub _ hr.1
  have hl := force hc h₀ (hc.sub _ har.dest) hr₀ (out_step (!d) y).symm
    (ins_step d _) (by
      intro he
      apply ins_out_ne d (!d) (out (!d) y)
      rw [out_out, ← he])
  have hh : out d (out (!d) y) = out (!d) (out d y) := by cases d <;> rfl
  have hg : ¬ O (out d (out (!d) y)) := by
    rw [hh]
    exact har.outsideHole
  have ml : M (out (!d) y) = ins (!d) (out (!d) y) := by
    rcases step_cases d (hc.mate _ hl).2.1 with h₁ | h₁ | h₁ | h₁
    · rw [ins_out'] at h₁
      have ht := (mate_back hc hl h₁).2
      rw [hr.2] at ht
      exact (ins_out_ne d (!d) _ ht).elim
    · exact h₁
    · exact (hg (hc.sub _ (mate_back hc hl h₁).1)).elim
    · rw [out_out] at h₁
      have ht := (mate_back hc hl h₁).2
      rw [har.back] at ht
      exact (out_other d _ ht).elim
  refine ⟨hl,?_,ml,?_,hg,?_,?_⟩
  · rw [ins_out']
    exact hr.1
  · rw [ins_out',out_out]
    exact hr.2
  · rw [hh,ins_out',out_out]
    exact har.occupiedRear
  · rw [hh,ins_out',out_out]
    intro he
    apply har.noPair
    exact mate_back hc he.1 he.2

theorem bend_core (hc : EvenRules O P M)
    (ho : ∀ a, O a → a ∈ rect ((w : Int)+1) ((h : Int)+1))
    (hy : y ∈ rect w h) (hb : Bend O P M d (out (!d) y)) : out (!d) y ∈ rect w h :=
  out_core ho hy (!d) (hc.sub _ (mate_back hc hb.pl hb.ml).1)

theorem bend_ends (hc : EvenRules O P M) (hb : Bend O P M d l) : Both P l :=
  (both_iff d).mpr ⟨hb.pr,(mate_back hc hb.pl hb.ml).1⟩

theorem bend_full (hc : EvenRules O P M) (hb : Bend O P M d l) : Both O (diag l) := by
  have hp := bend_ends hc hb
  exact full_diag ⟨hc.sub _ hp.1,hc.sub _ hp.2⟩

theorem decode_bend (hc : EvenRules O P M) (hb : Bend O P M d l) :
    decode O M (diag l) = M (out (!d) l) := by
  rw [decode, ite_eq_left (bend_full hc hb), diag_diag, ite_eq_left (hc.sub _ hb.pl),
    hb.ml, dir_ins]

theorem bend_no_stops (hc : EvenRules O P M) (hb : Bend O P M d l) :
    Both (fun a => ¬ Stop O P M a) (diag l) := by
  apply full_diag
  rw [both_iff d]
  constructor
  · rintro ⟨_,i,hm,ho,_⟩
    have hi := outer_unique (hm.symm.trans hb.mr)
    rw [hi,Bool.not_not,ins_ins] at ho
    exact ho (hc.sub _ hb.pl)
  · rintro ⟨_,i,hm,_⟩
    rw [(mate_back hc hb.pl hb.ml).2] at hm
    apply ins_out_ne (!d) i (ins (!d) l)
    rw [ins_ins, ← hm]

theorem land_down (hw : w%2 = 0) (hh : h%2 = 0) (hc : EvenRules O P M)
    (hl : l ∈ rect w h) (hb : Bend O P M d l) (hv : ¬O (diag l)) :
    Lands O P M w h (M (out (!d) l)) := by
  have hd : Down O P M (diag l) := by
    refine ⟨hv,?_,full_diag (bend_ends hc hb),bend_no_stops hc hb⟩
    rw [diag_diag]
    exact hb.pl
  exact ⟨diag l,diag_core hw hh hl,Or.inr (Or.inr (Or.inl hd)),decode_bend hc hb⟩

theorem land_side (hb : Bend O P M d l) (hh : out d l ∈ rect w h)
    (hg : ¬O (ins (!d) (out d l))) : Lands O P M w h (M (out (!d) l)) := by
  have hs : Side O P M (out d l) := by
    refine ⟨hb.hole,!d,hg,?_⟩
    rw [Bool.not_not]
    exact ⟨hb.rear,hb.skip⟩
  have hn : ¬Both O (out d l) := fun h => hg (h.get (!d))
  refine ⟨out d l,hh,Or.inr (Or.inr (Or.inr hs)),?_⟩
  rw [decode,ite_eq_right hn,ite_eq_right hb.hole,← out_cross d,out_out]

theorem bend_pulse (hc : EvenRules O P M) (hb : Bend O P M d l)
    (hv : O (diag l)) (hg : O (ins (!d) (out d l))) : Signal O P M (diag l) := by
  have hf := bend_full hc hb
  have hp := force_full hc hv hf
  obtain ⟨ps,ms⟩ := mate_back hc hb.pl hb.ml
  have ol := hc.sub _ hb.pl
  have oz := hc.sub _ (mate_back hc hb.pr hb.mr).1
  rcases step_cases d (hc.mate _ hp).2.1 with hi | hi | hi | hi
  · rw [ins_diag] at hi
    have he := (mate_back hc hp hi).2
    rw [ms,← ins_cross d] at he
    have ht := congrArg (ins (!d)) he
    rw [ins_ins] at ht
    exact (ins_other d l ht.symm).elim
  · rw [ins_diag,Bool.not_not] at hi
    have he := (mate_back hc hp hi).2
    rw [hb.mr,← ins_cross d] at he
    exact (ins_out_ne (!d) (!d) _ he.symm).elim
  · refine ⟨d,hp,hi,hf,?_,?_⟩
    · rw [ins_out,ins_diag,Bool.not_not]
      have ht := blank4 hc hb.pr (full_other ol hv d) (!d) oz
      rw [Bool.not_not] at ht
      exact ht
    · rw [ins_diag]
      intro he
      have he' := ms.symm.trans he.2
      apply ins_out_ne (!d) (!d) (ins (!d) l)
      rw [ins_ins]
      exact he'
  · refine ⟨!d,hp,hi,hf,?_,?_⟩
    · rw [Bool.not_not,ins_out',ins_diag]
      rw [ins_out] at hg
      exact blank4 hc ps (full_other ol hv (!d)) d hg
    · rw [ins_diag,Bool.not_not]
      intro he
      exact out_other d _ (he.2.symm.trans hb.mr)

theorem land_bend (hw : w%2 = 0) (hh : h%2 = 0) (hc : EvenRules O P M)
    (hl : l ∈ rect w h) (hside : out d l ∈ rect w h) (hb : Bend O P M d l) :
    Lands O P M w h (M (out (!d) l)) := by
  by_cases hv : O (diag l)
  · by_cases hg : O (ins (!d) (out d l))
    · have hp : Both P (diag l) := full_diag (bend_ends hc hb)
      have hn : ¬ Start O P (diag l) := fun hs => hs.2.1.2 hp.1
      exact ⟨diag l,diag_core hw hh hl,Or.inl ⟨bend_pulse hc hb hv hg,hn⟩,decode_bend hc hb⟩
    · exact land_side hb hside hg
  · exact land_down hw hh hc hl hb hv

end Sahbi.Crossing.Tile
