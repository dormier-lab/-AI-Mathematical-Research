module

public import Sahbi.FourCore

@[expose] public section

/- A horizontal boundary run pays for its sites using two rows of
   vertices in the four-cycle core. Tips use the inward neighbor of
   the next site. Interior sites use themselves. -/
namespace Sahbi.Crossing
open Finset
open scoped Classical

def inward (_h : Int) (z : Point) : Point :=
  if z.2 = 0 then north z else south z

def LongRuns (P : Point → Prop) (h : Int) : Prop :=
  ∀ z, P z → rimH h z →
    (¬P (west z) → P (east z) ∧ P (east (east z)) ∧ P (east (east (east z)))) ∧
    (¬P (east z) → P (west z) ∧ P (west (west z)) ∧ P (west (west (west z))))

def sendsTip (P : Point → Prop) (z a : Point) : Prop :=
  (z = west a ∧ ¬P (west z) ∧ P (east (east a))) ∨
  (z = east a ∧ ¬P (east z) ∧ P (west (west a)))

def paysRim (P : Point → Prop) (h : Int) (z y : Point) : Prop :=
  railPay P y ∧ ((z = y ∧ rimH h y) ∨
    ∃ a, P a ∧ y = inward h a ∧ ¬rimH h y ∧ sendsTip P z a)

variable {O P : Point → Prop} {M : Point → Point} {w h : Int}
  {u z x y a b : Point}

theorem inward_ver (h : Int) (z : Point) : Ver z (inward h z) := by
  simp only [inward, Ver, north, south]
  split <;> dsimp <;> omega

theorem inward_hor (h : Int) (hx : Hor z x) : Hor (inward h z) (inward h x) := by
  simp only [inward, hx.1]
  split
  · exact ⟨congrArg (· + 1) hx.1,hx.2⟩
  · exact ⟨congrArg (· - 1) hx.1,hx.2⟩

theorem inward_off (hh : 3 ≤ h) (hb : rimH h z) : ¬rimH h (inward h z) := by
  unfold rimH at hb ⊢
  unfold inward
  split <;> dsimp [north, south] <;> omega

theorem Board.inward_occupied (B : Board O P M w h) (hz : P z) (hb : rimH h z) :
    O (inward h z) := by
  have ht := B.triple z hz
  have hw := (bit_range (O (west z))).2
  have he := (bit_range (O (east z))).2
  unfold inward
  split
  · have hs : ¬O (south z) := by
      intro hi
      have := mem_rect.mp (B.inside _ hi)
      dsimp [south] at this
      omega
    rw [bit_not hs] at ht
    by_contra hn
    rw [bit_not hn] at ht
    omega
  · unfold rimH at hb
    have hn : ¬O (north z) := by
      intro hi
      have := mem_rect.mp (B.inside _ hi)
      dsimp [north] at this
      omega
    rw [bit_not hn] at ht
    by_contra hs
    rw [bit_not hs] at ht
    omega

theorem Board.rim_pair (B : Board O P M w h) (hz : P z) (hx : P x)
    (hb : rimH h z) (he : Hor z x) :
    onFour P z ∧ onFour P (inward h z) := by
  have hv := inward_ver h z
  have hv' := inward_ver h x
  have hb' : rimH h x := by unfold rimH at hb ⊢; rw [← he.1]; exact hb
  refine B.four_of_box hz hx (B.inward_occupied hz hb) (B.inward_occupied hx hb')
    (.inl he) (.inr hv) (.inr hv') (.inl (inward_hor h he)) ?_ ?_
  · intro eq
    have hh := he.1
    have := hv.2
    have := congrArg Prod.snd eq
    omega
  · intro eq
    have hh := he.1
    have := hv'.2
    have := congrArg Prod.snd eq
    omega

private theorem west_east_ver (hv : Ver z x) (hx : onFour P x) :
    onFour P (south z) ∨ onFour P (north z) := by
  have : x = south z ∨ x = north z := by
    unfold Ver at hv
    simp only [south, north, Prod.ext_iff]
    omega
  rcases this with rfl | rfl
  · exact .inl hx
  · exact .inr hx

theorem Board.rim_triple (B : Board O P M w h) (hz : P z)
    (hl : P (west z)) (hr : P (east z)) (hb : rimH h z) :
    railPay P z ∧ railPay P (inward h z) := by
  have hw : Hor z (west z) := ⟨rfl, .inr (by dsimp [west]; omega)⟩
  have he : Hor z (east z) := ⟨rfl, .inl rfl⟩
  obtain ⟨h₁,h₂⟩ := B.rim_pair hz hl hb hw
  obtain ⟨h₃,h₄⟩ := B.rim_pair hl hz hb ⟨hw.1.symm,hw.2.symm⟩
  obtain ⟨h₅,h₆⟩ := B.rim_pair hr hz hb ⟨he.1.symm,he.2.symm⟩
  have hv := inward_ver h z
  have ew : inward h (west z) = west (inward h z) := by
    by_cases he : z.2 = 0 <;> simp [inward, west, north, south, he]
  have ee : inward h (east z) = east (inward h z) := by
    by_cases he : z.2 = 0 <;> simp [inward, east, north, south, he]
  rw [ew] at h₄
  rw [ee] at h₆
  exact ⟨⟨h₁,h₃,h₅,west_east_ver hv h₂⟩,
    ⟨h₂,h₄,h₆,west_east_ver ⟨hv.1.symm,hv.2.symm⟩ h₁⟩⟩

theorem Board.rail_unique (B : Board O P M w h) (hp : railPay P y)
    (ha : P a) (hb : P b) (h₁ : Ver a y) (h₂ : Ver b y) : a = b := by
  have hv : a = south y ∧ b = north y ∨
      a = north y ∧ b = south y ∨ a = b := by
    unfold Ver at h₁ h₂
    simp only [south, north, Prod.ext_iff]
    omega
  have ht := B.triple _ hp.1.1
  rw [bit_of (B.sub _ hp.2.1.1), bit_of (B.sub _ hp.2.2.1.1)] at ht
  rcases hv with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | h
  · rw [bit_of (B.sub _ ha), bit_of (B.sub _ hb)] at ht
    omega
  · rw [bit_of (B.sub _ ha), bit_of (B.sub _ hb)] at ht
    omega
  · exact h

theorem sendsTip.inj (h₁ : sendsTip P z a) (h₂ : sendsTip P x a) : z = x := by
  rcases h₁ with ⟨rfl,_,he⟩ | ⟨rfl,_,hw⟩ <;>
    rcases h₂ with ⟨rfl,hl,_⟩ | ⟨rfl,hr,_⟩
  · rfl
  · exact (hr he).elim
  · exact (hl hw).elim
  · rfl

theorem Board.pays_inj (B : Board O P M w h)
    (h₁ : paysRim P h z y) (h₂ : paysRim P h x y) : z = x := by
  obtain ⟨hp, hz⟩ := h₁
  rcases hz with ⟨hz,hb⟩ | ⟨a,ha,ea,hb,hza⟩ <;>
    rcases h₂.2 with ⟨hx,hb'⟩ | ⟨b,hb'',eb,hb',hxb⟩
  · exact hz.trans hx.symm
  · exact (hb' hb).elim
  · exact (hb hb').elim
  · have eq := B.rail_unique hp ha hb'' (ea.symm ▸ inward_ver h a)
      (eb.symm ▸ inward_ver h b)
    exact hza.inj (eq.symm ▸ hxb)

theorem Board.payment_exists (B : Board O P M w h) (hh : 3 ≤ h)
    (hl : LongRuns P h) (hz : Walk P u z) (hb : rimH h z) :
    ∃ y, Walk P u y ∧ paysRim P h z y := by
  obtain ⟨hlw,hle⟩ := hl z hz.last hb
  by_cases hw : P (west z)
  · by_cases he : P (east z)
    · exact ⟨z,hz,(B.rim_triple hz.last hw he hb).1,.inl ⟨rfl,hb⟩⟩
    · obtain ⟨hp,hq,hr⟩ := hle he
      have hb' : rimH h (west z) := hb
      have hi := (B.rim_triple hp hq ((east_west z).symm ▸ hz.last) hb').2
      refine ⟨inward h (west z),
        (hz.next (step_west z) hp).next (.inr (inward_ver _ _)) hi.1.1,
        hi, .inr ⟨west z,hp,rfl,inward_off hh hb',.inr ⟨(east_west z).symm,he,hr⟩⟩⟩
  · obtain ⟨hp,hq,hr⟩ := hlw hw
    have hb' : rimH h (east z) := hb
    have hi := (B.rim_triple hp ((west_east z).symm ▸ hz.last) hq hb').2
    exact ⟨inward h (east z),
      (hz.next (step_east z) hp).next (.inr (inward_ver _ _)) hi.1.1,
      hi, .inr ⟨east z,hp,rfl,inward_off hh hb',.inl ⟨(west_east z).symm,hw,hr⟩⟩⟩

theorem Board.rim_budget (B : Board O P M w h) (hh : 3 ≤ h)
    (hl : LongRuns P h) (u : Point) :
    (∑ z ∈ mass (Walk P u) w h, bit (rimH h z)) ≤
    ∑ z ∈ mass (Walk P u) w h, bit (railPay P z) := by
  let U := (mass (Walk P u) w h).filter (rimH h)
  let V := (mass (Walk P u) w h).filter (railPay P)
  have ex (z : U) : ∃ y : V, paysRim P h z.val y.val := by
    obtain ⟨hz,hb⟩ := mem_filter.mp z.property
    obtain ⟨y,hy,hp⟩ := B.payment_exists hh hl ((B.mass_walk u _).mp hz) hb
    exact ⟨⟨y,mem_filter.mpr ⟨(B.mass_walk _ _).mpr hy,hp.1⟩⟩,hp⟩
  let f : U → V := fun z => Classical.choose (ex z)
  have hspec (z : U) : paysRim P h z.val (f z).val := Classical.choose_spec (ex z)
  have hi : Function.Injective f := by
    intro z x h
    apply Subtype.ext
    have hz := hspec z
    rw [h] at hz
    exact B.pays_inj hz (hspec x)
  have hc : U.card ≤ V.card := Finset.card_le_card_of_injective hi
  unfold bit
  rw [sum_boole, sum_boole]
  exact Int.ofNat_le.mpr hc

end Sahbi.Crossing
