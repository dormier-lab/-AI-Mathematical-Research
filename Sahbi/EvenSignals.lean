module

public import Sahbi.EvenLabels

@[expose] public section

/- Count all eligible signals, not only the ones reachable from starts.
   A source corner determines the direction of its signal by its mate.
   The decoder below is a single-valued predecessor on the target set,
   so the global estimate does not need an iteration bound. -/
namespace Sahbi.Crossing.Tile
open Finset
open scoped Classical

variable {x y z : Point} {w h : Nat} {O P : Point → Prop} {M : Point → Point} {d : Bool}

structure Pulse (O P : Point → Prop) (M : Point → Point) (d : Bool) (x : Point) : Prop where
  src : P x
  go : M x = out d x
  full : Both O x
  clear : ¬ O (ins (!d) (out d x))
  rear : ¬ Linked P M (ins d x) (out (!d) (ins d x))

def Signal (O P : Point → Prop) (M : Point → Point) (x : Point) : Prop :=
  ∃ d, Pulse O P M d x

def Output (O P : Point → Prop) (M : Point → Point) (x : Point) : Prop :=
  (Signal O P M x ∧ ¬ Start O P x) ∨ Charge O P M x

noncomputable def decode (O : Point → Prop) (M : Point → Point) (z : Point) : Point :=
  if Both O z then
    if O (diag z) then M (out (dir (diag z) (M (diag z))) (diag z))
    else M (ins (dir z (M z)) z)
  else if O z then M z else M (far z)

def Lands (O P : Point → Prop) (M : Point → Point) (w h : Nat) (x : Point) : Prop :=
  ∃ z ∈ rect w h, Output O P M z ∧ decode O M z = x

theorem single_outer (hc : EvenRules O P M) (hx : O x) (a : Bool)
    (hs : Single O P (ins a x)) (d : Bool) : ¬ O (out d (ins a x)) := by
  intro ho
  have he := hc.single _ hs _ _ hx ho (ins_step a x).symm (out_step d _)
  apply ins_out_ne a d (ins a x)
  rw [ins_ins]
  exact he

theorem start_signal (hc : EvenRules O P M) (hu : Start O P x) : Signal O P M x := by
  have hf : ∀ a, M x ≠ ins a x := by
    intro a he
    exact (hu.2.get a).2 (mate_back hc hu.1 he).1
  obtain ⟨d,hd⟩ := cross_mate hc hu.1 hf
  refine ⟨d,hu.1,hd,⟨hu.2.1.1,hu.2.2.1⟩,?_,?_⟩
  · rw [ins_out]
    exact single_outer hc (hc.sub x hu.1) (!d) (hu.2.get (!d)) d
  · exact fun hr => (hu.2.get d).2 hr.1

theorem full_other (ho : O x) (ht : O (diag x)) (d : Bool) : Both O (ins d x) := by
  rw [both_iff d, ins_ins, ins_cross]
  exact ⟨ho,ht⟩

theorem full_diag (hb : Both O x) : Both O (diag x) := by
  unfold Both
  rw [ins_diag,ins_diag]
  exact ⟨hb.2,hb.1⟩

theorem outer_unique (he : out d x = out b x) : d = b := by
  have hh := congrArg (dir x) he
  rwa [dir_out, dir_out] at hh

theorem turn_corner_in (d : Bool) (hx : out d y ∈ rect w h)
    (hl : out (!d) y ∈ rect w h) : out (!d) (out d y) ∈ rect w h := by
  rw [mem_rect] at hx hl ⊢
  cases d
  · exact ⟨hl.1,hx.2⟩
  · exact ⟨hx.1,hl.2⟩

/- The bottom-left position of the receiving tile is now the origin y.
   In particular the crossed edge is recovered as M y. -/
structure Arrival (O P : Point → Prop) (M : Point → Point) (d : Bool) (y : Point) : Prop where
  dest : P y
  back : M y = out d y
  hole : ¬ O (ins (!d) y)
  outsideHole : ¬ O (out (!d) (out d y))
  occupiedRear : O (ins d (out d y))
  noPair : ¬ Linked P M (ins d (out d y)) (out (!d) (ins d (out d y)))

theorem arrival_of_pulse (hc : EvenRules O P M) (hu : Pulse O P M d x) :
    Arrival O P M d (out d x) := by
  obtain ⟨hy,hm⟩ := mate_back hc hu.src hu.go
  constructor
  · exact hy
  · rw [out_out,hm]
  · exact hu.clear
  · rw [out_out]
    exact blank4 hc hu.src hu.full d (hc.sub _ hy)
  · rw [out_out]
    exact hu.full.get d
  · rw [out_out]
    exact hu.rear

theorem pulse_in (hc : EvenRules O P M)
    (ho : ∀ a, O a → a ∈ rect ((w : Int)+1) ((h : Int)+1))
    (hx : x ∈ rect w h) (hu : Pulse O P M d x) : out d x ∈ rect w h := by
  apply out_core ho hx d
  exact hc.occupied (mate_back hc hu.src hu.go).1 (ins_step (!d) _) (ins_step d _)
    (ins_other d _).symm hu.clear

theorem land_stop (hc : EvenRules O P M) (hy : y ∈ rect w h) (har : Arrival O P M d y)
    (he : O (ins d y) → O (diag y) → P (diag y) ∧ M (ins d y) ≠ out (!d) (ins d y)) :
    Lands O P M w h (M y) := by
  refine ⟨y,hy,Or.inr (Or.inl ⟨har.dest,d,har.back,har.hole,he⟩),?_⟩
  have hn : ¬Both O y := fun b => har.hole (b.get (!d))
  rw [decode, ite_eq_right hn, ite_eq_left (hc.sub _ har.dest)]

theorem land_straight (hw : w%2 = 0) (hh : h%2 = 0) (hc : EvenRules O P M)
    (hy : y ∈ rect w h) (har : Arrival O P M d y)
    (hz : P (ins d y)) (hu : Single O P (diag y)) (hm : M (ins d y) ≠ out (!d) (ins d y)) :
    Lands O P M w h (M y) := by
  have hg : M (ins d y) = out d (ins d y) := by
    rcases step_cases d (hc.mate _ hz).2.1 with h₁ | h₁ | h₁ | h₁
    · rw [ins_ins] at h₁
      have ht := (mate_back hc hz h₁).2
      rw [har.back] at ht
      exact (ins_out_ne d d y ht.symm).elim
    · rw [ins_cross] at h₁
      exact (hu.2 (mate_back hc hz h₁).1).elim
    · exact h₁
    · exact (hm h₁).elim
  have hb := full_other (hc.sub _ har.dest) hu.1 d
  have hpu : Pulse O P M d (ins d y) := by
    refine ⟨hz,hg,hb,?_,?_⟩
    · rw [ins_out]
      apply single_outer hc (hc.sub _ hz)
      rw [ins_cross]
      exact hu
    · rw [ins_ins]
      intro he
      exact out_other d _ (har.back.symm.trans he.2)
  have hn : ¬ Start O P (ins d y) := by
    intro hs
    have hs' := hs.2.get d
    rw [ins_ins] at hs'
    exact hs'.2 har.dest
  refine ⟨ins d y,ins_core hw hh hy d,Or.inl ⟨⟨d,hpu⟩,hn⟩,?_⟩
  rw [decode, ite_eq_left hb, diag_ins, ite_eq_right har.hole, hg, dir_out, ins_ins]

end Sahbi.Crossing.Tile
