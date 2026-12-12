import Sahbi.EvenCore
import Sahbi.EvenReduction

open Sahbi Sahbi.Crossing
#check core_le_zero
#print axioms core_le_zero
#print axioms Tile.capacity
#print axioms Tile.route
#print axioms Tile.starts_le_charges

theorem audit_even_upper {m n : Nat} (he : m % 2 = 0 ∨ n % 2 = 0) : Upper m n :=
  upper_of_even_core core_le_zero he

theorem audit_even_goal {m n : Nat} (hm : 1 ≤ m) (hn : 1 ≤ n) (he : m % 2 = 0 ∨ n % 2 = 0) :
    Goal m n := goal_of_upper hm hn (audit_even_upper he)

#print axioms audit_even_upper
#print axioms audit_even_goal
