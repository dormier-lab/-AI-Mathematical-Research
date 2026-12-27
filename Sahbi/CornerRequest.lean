module

public import Sahbi.Board

@[expose] public section

/- A corner with signed contribution s requests the unit at the adjacent
   site of its square on the same row. -/
namespace Sahbi.Crossing

def CornerRequest (O P : Point → Prop) (M : Point → Point) (s : Int) (a v : Point) : Prop :=
  P a ∧ P v ∧ ∃ d : Int, (d = 1 ∨ d = -1) ∧ v = (a.1+d,a.2) ∧ ¬ O (a.1-d,a.2) ∧
    ∃ t : Int, (t = 1 ∨ t = -1) ∧ P (a.1,a.2+t) ∧ P (v.1,v.2+t) ∧ ¬ O (v.1,v.2-t) ∧
      ((s = d ∧ (M a = v ∨ M a = (a.1,a.2+t))) ∨ (s = -d ∧ M a = (a.1,a.2-t)))

end Sahbi.Crossing
