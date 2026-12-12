import Bridge
import Sahbi.Assembly

theorem frozen_of_obligations (hodd : Sahbi.Assembly.OddComponents)
    (heven : Sahbi.Assembly.EvenUpper) : wishpool_target_prop :=
  target_bridge.mpr (Sahbi.Assembly.assemble hodd heven)

theorem frozen_of_split (hodd : Sahbi.Assembly.OddComponents)
    (hee : Sahbi.Assembly.EvenEvenUpper)
    (hmix : Sahbi.Assembly.MixedUpper) : wishpool_target_prop :=
  target_bridge.mpr (Sahbi.Assembly.assemble_split hodd hee hmix)

#print Sahbi.Assembly.OddComponents
#print Sahbi.Assembly.EvenUpper
#print Sahbi.Assembly.EvenEvenUpper
#print Sahbi.Assembly.MixedUpper
#check frozen_of_obligations
#check frozen_of_split
#print axioms Sahbi.Assembly.assemble
#print axioms Sahbi.Assembly.even_of_split
#print axioms frozen_of_obligations
#print axioms frozen_of_split
