module

public import Sahbi.JointExcess

@[expose] public section

/- The core is the union of four-cycles. A bonus is available whenever
   the site has three neighbors in this core. No decomposition into
   maximal strips or enumeration of all squares is needed. -/
namespace Sahbi.Crossing
open Finset
open scoped Classical

def onFour (P : Point → Prop) (z : Point) : Prop :=
  P z ∧ ∃ x y t, P x ∧ P y ∧ P t ∧
    Step z x ∧ Step z y ∧ Step x t ∧ Step y t ∧ x ≠ y ∧ z ≠ t

def railPay (P : Point → Prop) (z : Point) : Prop :=
  onFour P z ∧ onFour P (west z) ∧ onFour P (east z) ∧
    (onFour P (south z) ∨ onFour P (north z))

def coreBonus (P : Point → Prop) (z : Point) : Prop :=
  railPay P z ∨ railPay (flipSet P) z.swap

variable {O P K : Point → Prop} {M : Point → Point} {w h : Int} {u z x y t : Point}

theorem four_swap (hz : onFour P z) : onFour (flipSet P) z.swap := by
  obtain ⟨hp,x,y,t,hx,hy,ht,h₁,h₂,h₃,h₄,h₅,h₆⟩ := hz
  exact ⟨hp,x.swap,y.swap,t.swap,hx,hy,ht,h₁.swap,h₂.swap,h₃.swap,h₄.swap,
    fun h => h₅ (Prod.swap_inj.mp h), fun h => h₆ (Prod.swap_inj.mp h)⟩

theorem four_swap_iff : onFour (flipSet P) z.swap ↔ onFour P z :=
  ⟨fun h => four_swap h, four_swap⟩

theorem railPay_swap : railPay (flipSet P) z.swap ↔
    onFour P z ∧ onFour P (south z) ∧ onFour P (north z) ∧
    (onFour P (west z) ∨ onFour P (east z)) := by
  change (onFour (flipSet P) z.swap ∧ onFour (flipSet P) (south z).swap ∧
    onFour (flipSet P) (north z).swap ∧ (onFour (flipSet P) (west z).swap ∨
    onFour (flipSet P) (east z).swap)) ↔ _
  simp only [four_swap_iff]

theorem four_two (hz : onFour P z) :
    ∃ x y, onFour P x ∧ onFour P y ∧ Step z x ∧ Step z y ∧ x ≠ y := by
  obtain ⟨hp,x,y,t,hx,hy,ht,h₁,h₂,h₃,h₄,h₅,h₆⟩ := hz
  exact ⟨x,y,⟨hx,z,t,y,hp,ht,hy,h₁.symm,h₃,h₂,h₄.symm,h₆,h₅⟩,
    ⟨hy,z,t,x,hp,ht,hx,h₂.symm,h₄,h₁,h₃.symm,h₆,h₅.symm⟩,h₁,h₂,h₅⟩

private theorem deg_two (hx : K x) (hy : K y)
    (hs : Step z x) (hs' : Step z y) (hne : x ≠ y) : 2 ≤ degAt K z := by
  have hw := (bit_range (K (west z))).1
  have he := (bit_range (K (east z))).1
  have hs₀ := (bit_range (K (south z))).1
  have hn := (bit_range (K (north z))).1
  have h₁ := bit_of hx
  have h₂ := bit_of hy
  simp only [degAt, around]
  rcases step_dirs hs with rfl | rfl | rfl | rfl <;>
    rcases step_dirs hs' with rfl | rfl | rfl | rfl <;> first | contradiction | omega

theorem coreBonus.core (hz : coreBonus P z) : onFour P z := by
  rcases hz with hh | hv
  · exact hh.1
  · exact (railPay_swap.mp hv).1

theorem coreBonus.degree (hz : coreBonus P z) : 3 ≤ degAt (onFour P) z := by
  have hw := (bit_range (onFour P (west z))).1
  have he := (bit_range (onFour P (east z))).1
  have hs := (bit_range (onFour P (south z))).1
  have hn := (bit_range (onFour P (north z))).1
  simp only [degAt, around]
  rcases hz with hh | hv
  · obtain ⟨_,h₁,h₂,h₃|h₃⟩ := hh <;> rw [bit_of h₁, bit_of h₂, bit_of h₃] <;> omega
  · obtain ⟨_,h₁,h₂,h₃|h₃⟩ := railPay_swap.mp hv <;>
      rw [bit_of h₁, bit_of h₂, bit_of h₃] <;> omega

theorem Board.exclusive_bonus (B : Board O P M w h) (z : Point) :
    ¬ (railPay P z ∧ railPay (flipSet P) z.swap) := by
  rintro ⟨⟨hp, hw, he, _⟩, hv⟩
  obtain ⟨_,hs,hn,_⟩ := railPay_swap.mp hv
  have ht := B.triple z hp.1
  rw [bit_of (B.sub _ hw.1), bit_of (B.sub _ he.1), bit_of (B.sub _ hs.1),
    bit_of (B.sub _ hn.1)] at ht
  omega

theorem bonus_cap (hz : Walk P u z) (hq : onFour P z) :
    2 + bit (coreBonus P z) ≤ degAt (fun y => Walk P u y ∧ onFour P y) z := by
  have eq {y} (hs : Step z y) : (Walk P u y ∧ onFour P y) ↔ onFour P y :=
    ⟨fun h => h.2, fun h => ⟨hz.next hs h.1,h⟩⟩
  have hc : degAt (fun y => Walk P u y ∧ onFour P y) z = degAt (onFour P) z := by
    simp only [degAt, around, eq (step_west z), eq (step_east z),
      eq (step_south z), eq (step_north z)]
  rw [hc]
  by_cases hb : coreBonus P z
  · rw [bit_of hb]
    exact hb.degree
  · rw [bit_not hb, Int.add_zero]
    obtain ⟨_,_,h₁,h₂,h₃,h₄,h₅⟩ := four_two hq
    exact deg_two h₁ h₂ h₃ h₄ h₅

theorem Board.degree_four (B : Board O P M w h) (hx : Walk P u x) (hq : onFour P x) :
    (∑ z ∈ mass (Walk P u) w h, (2 + bit (coreBonus P z))) ≤
      ∑ z ∈ mass (Walk P u) w h, degAt (Walk P u) z :=
  degree_core_budget (B.mass_walk u) (fun _ hz => hx.internal.symm.trans hz.internal)
    hq (fun _ _ hb => hb.core) (fun _ hz => bonus_cap hz)

theorem Board.four_of_box (B : Board O P M w h)
    (hz : P z) (hx : P x) (hy : O y) (ht : O t)
    (h₁ : Step z x) (h₂ : Step z y) (h₃ : Step x t) (h₄ : Step y t)
    (h₅ : x ≠ y) (h₆ : z ≠ t) :
    onFour P z ∧ onFour P y := by
  have hp := B.two hy (B.sub z hz) ht h₂.symm h₄ h₆
  have hp' := B.two ht (B.sub x hx) hy h₃.symm h₄.symm h₅
  exact ⟨⟨hz,x,y,t,hx,hp,hp',h₁,h₂,h₃,h₄,h₅,h₆⟩,
    ⟨hp,z,t,x,hz,hp',hx,h₂.symm,h₄,h₁,h₃.symm,h₆,h₅.symm⟩⟩

end Sahbi.Crossing
