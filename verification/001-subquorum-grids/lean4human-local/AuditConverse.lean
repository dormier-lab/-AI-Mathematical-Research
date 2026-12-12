import Bridge
import Sahbi.Converse

theorem frozen_iff_interior : wishpool_target_prop ↔
    (∀ m n : ℕ, 2 ≤ m → 2 ≤ n → Sahbi.Upper m n) :=
  target_bridge.trans Sahbi.interior_iff

#check Sahbi.reduced_to_colors
#check Sahbi.color_from_matching
#check Sahbi.upper_of_goal
#check Sahbi.interior_iff
#check frozen_iff_interior
#print axioms Sahbi.reduced_to_colors
#print axioms Sahbi.color_from_matching
#print axioms Sahbi.upper_of_goal
#print axioms Sahbi.interior_iff
#print axioms frozen_iff_interior
