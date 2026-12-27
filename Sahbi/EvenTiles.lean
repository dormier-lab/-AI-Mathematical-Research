module

public import Sahbi.EvenRules

@[expose] public section

/- The two internal and two external steps at a corner of a paired tile.
   All coordinates are lattice coordinates; the Boolean axis is horizontal
   when true. The same pairing is used beyond the actual board. -/
namespace Sahbi.Crossing.Tile
open Finset
open scoped Classical

variable {x y z : Point} {w h : Nat} {O P : Point → Prop} {M : Point → Point}

def inside (n : Int) : Int := n + 1 - 2 * (n % 2)
def outside (n : Int) : Int := n - 1 + 2 * (n % 2)

def ins (d : Bool) (x : Point) : Point :=
  if d then (inside x.1,x.2) else (x.1,inside x.2)
def out (d : Bool) (x : Point) : Point :=
  if d then (outside x.1,x.2) else (x.1,outside x.2)
def diag (x : Point) : Point := (inside x.1,inside x.2)
def far (x : Point) : Point := (outside x.1,outside x.2)
def dir (x y : Point) : Bool := decide (x.2 = y.2)

def Both (O : Point → Prop) (x : Point) : Prop := O (ins true x) ∧ O (ins false x)

theorem both_iff (d : Bool) : Both O x ↔ O (ins d x) ∧ O (ins (!d) x) := by
  cases d
  · exact and_comm
  · exact Iff.rfl

theorem Both.get (b : Both O x) (d : Bool) : O (ins d x) := ((both_iff d).mp b).1

theorem ins_ins (d : Bool) (x : Point) : ins d (ins d x) = x := by
  cases d <;> simp [ins, inside, Prod.ext_iff] <;> omega

theorem out_out (d : Bool) (x : Point) : out d (out d x) = x := by
  cases d <;> simp [out, outside, Prod.ext_iff] <;> omega

theorem ins_cross (d : Bool) (x : Point) : ins (!d) (ins d x) = diag x := by
  cases d <;> rfl

theorem ins_cross' (d : Bool) (x : Point) : ins d (ins (!d) x) = diag x := by
  cases d <;> rfl

theorem out_cross (d : Bool) (x : Point) : out (!d) (out d x) = far x := by
  cases d <;> rfl

theorem ins_out (d : Bool) (x : Point) : ins (!d) (out d x) = out d (ins (!d) x) := by
  cases d <;> rfl

theorem ins_out' (d : Bool) (x : Point) : ins d (out (!d) x) = out (!d) (ins d x) := by
  cases d <;> rfl

theorem diag_ins (d : Bool) (x : Point) : diag (ins d x) = ins (!d) x := by
  rw [← ins_cross d, ins_ins]

theorem ins_diag (d : Bool) (x : Point) : ins d (diag x) = ins (!d) x := by
  rw [← ins_cross' d, ins_ins]

theorem diag_diag (x : Point) : diag (diag x) = x := by
  rw [← ins_cross true x, diag_ins, Bool.not_not, ins_ins]

theorem dir_ins (d : Bool) (x : Point) : dir x (ins d x) = d := by
  cases d <;> simp [dir, ins, inside]; omega

theorem dir_out (d : Bool) (x : Point) : dir x (out d x) = d := by
  cases d <;> simp [dir, out, outside]; omega

theorem ins_step (d : Bool) (x : Point) : Step x (ins d x) := by
  cases d <;> simp [Step, Hor, Ver, ins, inside] <;> omega

theorem out_step (d : Bool) (x : Point) : Step x (out d x) := by
  cases d <;> simp [Step, Hor, Ver, out, outside] <;> omega

theorem ins_ne (d : Bool) (x : Point) : ins d x ≠ x := by
  cases d <;> simp [ins, inside, Prod.ext_iff] <;> omega

theorem out_ne (d : Bool) (x : Point) : out d x ≠ x := by
  cases d <;> simp [out, outside, Prod.ext_iff] <;> omega

theorem ins_other (d : Bool) (x : Point) : ins d x ≠ ins (!d) x := by
  intro he
  have hh := congrArg (dir x) he
  rw [dir_ins, dir_ins] at hh
  cases d <;> contradiction

theorem out_other (d : Bool) (x : Point) : out d x ≠ out (!d) x := by
  intro he
  have hh := congrArg (dir x) he
  rw [dir_out, dir_out] at hh
  cases d <;> contradiction

theorem ins_out_ne (d e : Bool) (x : Point) : ins d x ≠ out e x := by
  cases d <;> cases e <;> simp [ins, out, inside, outside, Prod.ext_iff] <;> omega

theorem step_cases (d : Bool) (ha : Step x y) :
    y = ins d x ∨ y = ins (!d) x ∨ y = out d x ∨ y = out (!d) x := by
  cases d <;> simp only [Step, Hor, Ver, ins, out, inside, outside, Bool.not_true, Bool.not_false,
    Bool.false_eq_true, ite_false, ite_true, Prod.ext_iff] at ha ⊢ <;> omega

theorem ins_core (hw : w%2 = 0) (hh : h%2 = 0) (hx : x ∈ rect w h) (d : Bool) :
    ins d x ∈ rect w h := by
  rw [mem_rect] at hx ⊢
  cases d <;> simp [ins, inside] <;> omega

theorem diag_core (hw : w%2 = 0) (hh : h%2 = 0) (hx : x ∈ rect w h) :
    diag x ∈ rect w h := by
  rw [← ins_cross true]
  exact ins_core hw hh (ins_core hw hh hx true) false

theorem out_core (ho : ∀ a, O a → a ∈ rect ((w : Int)+1) ((h : Int)+1))
    (hx : x ∈ rect w h) (d : Bool) (hz : O (ins d (out d x))) : out d x ∈ rect w h := by
  apply core_midpoint hx (ho _ hz)
  all_goals cases d <;> simp [ins, out, inside, outside] <;> omega

theorem mate_back (hc : EvenRules O P M) (hp : P x) (he : M x = y) :
    P y ∧ M y = x := by
  subst y
  exact ⟨(hc.mate x hp).1,(hc.mate x hp).2.2⟩

theorem mate_ne (hc : EvenRules O P M) (hp : P x) (hy : M y ≠ x) : M x ≠ y :=
  fun h => hy (mate_back hc hp h).2

theorem force (hc : EvenRules O P M) (hx : O x) (hy : O y) (hz : O z)
    (hy' : Step x y) (hz' : Step x z) (hne : y ≠ z) : P x := by
  by_contra hn
  exact hne (hc.single x ⟨hx,hn⟩ y z hy hz hy' hz')

theorem force_full (hc : EvenRules O P M) (hx : O x) (hb : Both O x) : P x :=
  force hc hx hb.1 hb.2 (ins_step true x) (ins_step false x) (ins_other true x)

theorem blank4 (hc : EvenRules O P M) (hp : P x) (hb : Both O x)
    (d : Bool) (ho : O (out d x)) : ¬O (out (!d) x) := by
  intro hn
  have he : (neighbors x).filter O = neighbors x := by
    refine filter_eq_self.mpr ?_
    intro u hu
    rcases step_cases d (mem_neighbors.mp hu) with rfl | rfl | rfl | rfl
    · exact hb.get d
    · exact hb.get (!d)
    · exact ho
    · exact hn
  have ht := hc.three x hp
  rw [he, card_neighbors] at ht
  contradiction

theorem cross_mate (hc : EvenRules O P M) (hp : P x)
    (hf : ∀ d, M x ≠ ins d x) : ∃ d, M x = out d x := by
  rcases step_cases true (hc.mate x hp).2.1 with h | h | h | h
  · exact (hf true h).elim
  · exact (hf false h).elim
  · exact ⟨true,h⟩
  · exact ⟨false,h⟩

end Sahbi.Crossing.Tile
