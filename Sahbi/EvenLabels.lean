module

public import Sahbi.EvenTiles

@[expose] public section

/- Local sources and admissible charge certificates. A direct stop occupies
   a matched corner; a lower or side stop marks an empty corner. -/
namespace Sahbi.Crossing.Tile
open scoped Classical

def Start (O P : Point → Prop) (x : Point) : Prop :=
  P x ∧ Both (Single O P) x

def Linked (P : Point → Prop) (M : Point → Point) (x y : Point) : Prop :=
  P x ∧ M x = y

def Stop (O P : Point → Prop) (M : Point → Point) (y : Point) : Prop :=
  P y ∧ ∃ d : Bool, M y = out d y ∧ ¬ O (ins (!d) y) ∧
    (O (ins d y) → O (diag y) → P (diag y) ∧ M (ins d y) ≠ out (!d) (ins d y))

def Down (O P : Point → Prop) (M : Point → Point) (w : Point) : Prop :=
  ¬ O w ∧ P (diag w) ∧ Both P w ∧ Both (fun a => ¬ Stop O P M a) w

def Side (O P : Point → Prop) (M : Point → Point) (h : Point) : Prop :=
  ¬ O h ∧ ∃ d : Bool, ¬ O (ins d h) ∧ O (out d (ins (!d) h)) ∧
    ¬ Linked P M (ins (!d) h) (out d (ins (!d) h))

def Charge (O P : Point → Prop) (M : Point → Point) (x : Point) : Prop :=
  Stop O P M x ∨ Down O P M x ∨ Side O P M x

noncomputable def net (O P : Point → Prop) (M : Point → Point) (x : Point) : Int :=
  tally O P x + (if Charge O P M x then 1 else 0) - (if Start O P x then 1 else 0)

end Sahbi.Crossing.Tile
