import Sahbi.ExactBudget

/- Independent payment by an injection, on a set closed under full squares.
   No closure under arbitrary matched-site adjacency is required. -/
namespace Sahbi.Crossing
open Finset
open scoped Classical

variable {O P K : Point → Prop} {M : Point → Point} {w h s : Int} {a b z v : Point}

/-- Include every vertex of a full square if one of its vertices is included. -/
def FaceClosed (P K : Point → Prop) : Prop :=
  ∀ z, K z → ∀ c, unitFace P z c →
    K (z.1+c.1,z.2) ∧ K (z.1,z.2+c.2) ∧ K (z.1+c.1,z.2+c.2)

/-- The smallest union closed under full squares containing the anchor.
    If the anchor lies in no square this is just a singleton. -/
def fullBlock (P : Point → Prop) (a z : Point) : Prop :=
  ∀ K : Point → Prop, FaceClosed P K → K a → K z

theorem block_closed (P : Point → Prop) (a : Point) : FaceClosed P (fullBlock P a) := by
  intro z hz c hc
  exact ⟨fun K hk ha => (hk z (hz K hk ha) c hc).1,
    fun K hk ha => (hk z (hz K hk ha) c hc).2.1,
    fun K hk ha => (hk z (hz K hk ha) c hc).2.2⟩

theorem block_sub (ha : P a) (z : Point) (hz : fullBlock P a z) : P z :=
  hz P (fun _ _ _ hc => hc.2.2.2) ha

/-- At a double request the west source stays, the east one goes across. -/
def Recipient (O P : Point → Prop) (M : Point → Point) (s : Int) (a v : Point) : Prop :=
  (CornerRequest O P M s a v ∧ (a = west v ∨ ¬ CornerRequest O P M s (west v) v)) ∨
    ∃ u, DoubleAt O P M s u ∧ a = east u ∧ Ver u v ∧ P v

private theorem lateral (r : CornerRequest O P M s a v) : a = west v ∨ a = east v := by
  obtain ⟨_,_,d,hd,rfl,_⟩ := r
  simp [west, east, Prod.ext_iff]
  omega

private theorem no_request (hq : QuietAt O P M s v) (r : CornerRequest O P M s a v) : False := by
  rcases lateral r with rfl | rfl
  · exact hq.1 r
  · exact hq.2 r

private theorem Board.unique_vertical (B : Board O P M w h) (hv : P v)
    (hu : UnitSite O P h v) (ha : P a) (hb : P b) (h1 : Ver a v) (h2 : Ver b v) :
    a = b := by
  have ht := B.triple v hv
  rw [bit_of hu.2.2.1, bit_of hu.2.2.2.1] at ht
  have hor (x : Point) (hx : Ver x v) : x = north v ∨ x = south v := by
    simp only [Ver, Prod.ext_iff, north, south] at hx ⊢
    omega
  rcases hor a h1 with rfl|rfl <;> rcases hor b h2 with rfl|rfl
  · rfl
  · rw [bit_of (B.sub _ ha), bit_of (B.sub _ hb)] at ht
    omega
  · rw [bit_of (B.sub _ ha), bit_of (B.sub _ hb)] at ht
    omega
  · rfl

theorem Board.recipient_unique (B : Board O P M w h) (ra : Recipient O P M s a v)
    (rb : Recipient O P M s b v) : a = b := by
  rcases ra with ⟨ha,hwa⟩ | ⟨x,hx,rfl,h1,hv⟩ <;>
    rcases rb with ⟨hb,hwb⟩ | ⟨y,hy,rfl,h2,hv'⟩
  · rcases lateral ha with rfl|rfl <;> rcases lateral hb with rfl|rfl
    · rfl
    · exact (hwb.resolve_right (fun h => h ha)).symm
    · exact hwa.resolve_right (fun h => h hb)
    · rfl
  · exact (no_request ((B.conflict hy).2 v h2 hv').2 ha).elim
  · exact (no_request ((B.conflict hx).2 v h1 hv).2 hb).elim
  · have hu := ((B.conflict hx).2 v h1 hv).1
    exact congrArg east (B.unique_vertical hv hu hx.1.2.1 hy.1.2.1 h1 h2)

theorem Board.recipient_exists (B : Board O P M w h) (hk : FaceClosed P K)
    (ha : K a) (r : CornerRequest O P M s a v) :
    ∃ u ∈ (mass K w h).filter (UnitSite O P h), Recipient O P M s a u := by
  obtain ⟨hp,hv,d,hd,rfl,_,t,ht,hy,hg,_⟩ := id r
  let v : Point := (a.1+d,a.2)
  let u : Point := (a.1+d,a.2+t)
  have hc : unitFace P a (d,t) := ⟨hd,ht,hp,hv,hy,hg⟩
  have hkv : K v := (hk a ha (d,t) hc).1
  have hku : K u := (hk a ha (d,t) hc).2.2
  have hstep : Ver v u := by
    simp [Ver, v, u]
    omega
  by_cases he : a = west v ∨ ¬ CornerRequest O P M s (west v) v
  · exact ⟨v, mem_filter.mpr ⟨mem_mass.mpr ⟨B.pin _ hv,hkv⟩,B.request_unit r⟩, .inl ⟨r,he⟩⟩
  · have hw : CornerRequest O P M s (west v) v := not_not.mp fun h => he (.inr h)
    have hae : a = east v := (lateral r).resolve_left fun h => he (.inl h)
    have hdbl : DoubleAt O P M s v := ⟨hw,hae ▸ r⟩
    exact ⟨u,mem_filter.mpr ⟨mem_mass.mpr ⟨B.pin _ hg,hku⟩,
      ((B.conflict hdbl).2 u hstep hg).1⟩, .inr ⟨v,hdbl,hae,hstep,hg⟩⟩

theorem Board.face_injection (B : Board O P M w h) (hk : FaceClosed P K) (s : Int) :
    ((mass K w h).filter (fun z => ∃ v, CornerRequest O P M s z v)).card ≤
    ((mass K w h).filter (UnitSite O P h)).card := by
  let R := (mass K w h).filter (fun z => ∃ v, CornerRequest O P M s z v)
  let U := (mass K w h).filter (UnitSite O P h)
  have ex (a : R) : ∃ v : U, Recipient O P M s a.1 v.1 := by
    obtain ⟨ha,v,hr⟩ := mem_filter.mp a.2
    obtain ⟨u,hu,hru⟩ := B.recipient_exists hk (mem_mass.mp ha).2 hr
    exact ⟨⟨u,hu⟩,hru⟩
  let f : R → U := fun a => Classical.choose (ex a)
  have hf (a : R) : Recipient O P M s a.1 (f a).1 := Classical.choose_spec (ex a)
  apply card_le_card_of_injective (f:=f)
  intro x y he
  have hx := hf x
  rw [he] at hx
  exact Subtype.ext (B.recipient_unique hx (hf y))

private theorem sum_bit_eq_card (U : Finset Point) (A : Point → Prop) :
    (∑ z ∈ U, bit (A z)) = ((U.filter A).card : Int) := by
  have hc : (∑ _ ∈ U.filter A, (1 : Int)) = ((U.filter A).card : Int) := by
    rw [sum_const, nsmul_eq_mul, Int.mul_one]
  rw [← hc, sum_filter]
  rfl

theorem Board.local_payment (B : Board O P M w h) (hk : FaceClosed P K) (s : Int) :
    (∑ z ∈ mass K w h, bit (∃ v, CornerRequest O P M s z v)) ≤
      (((mass K w h).filter (UnitSite O P h)).card : Int) := by
  rw [sum_bit_eq_card _ (fun z => ∃ v, CornerRequest O P M s z v)]
  exact Int.ofNat_le.mpr (B.face_injection hk s)

theorem Board.site_payment (B : Board O P M w h)
    (kp : ∀ z, K z → P z) (hk : FaceClosed P K) :
    |∑ z ∈ mass K w h, cornerValue O P M z| ≤
      (((mass K w h).filter (UnitSite O P h)).card : Int) := by
  rw [abs_le']
  constructor
  · exact le_trans (sum_le_sum
      (fun z hz => (B.corner_bounds (kp _ (mem_mass.mp hz).2)).1)) (B.local_payment hk 1)
  · rw [← sum_neg_distrib]
    exact le_trans (sum_le_sum
      (fun z hz => (B.corner_bounds (kp _ (mem_mass.mp hz).2)).2)) (B.local_payment hk (-1))

theorem Board.face_quota (B : Board O P M w h)
    (kp : ∀ z, K z → P z) (hk : FaceClosed P K) :
    |∑ z ∈ (mass K w h).filter (loneFace P),
      vacancy O z * (if faceEdge P M z then 1 else -1)| ≤
      (∑ z ∈ (mass K w h).filter (fun z => vacancy O z = 0), vDeg P z) -
        ((mass K w h).filter (rimH h)).card := by
  have lhs : (∑ z ∈ (mass K w h).filter (loneFace P),
      vacancy O z * (if faceEdge P M z then 1 else -1)) =
      ∑ z ∈ mass K w h, cornerValue O P M z := by
    rw [sum_filter]
    exact sum_congr rfl fun z hz => (B.corner_formula (kp _ (mem_mass.mp hz).2)).symm
  have rhs : (((mass K w h).filter (UnitSite O P h)).card : Int) =
      (∑ z ∈ (mass K w h).filter (fun z => vacancy O z = 0), vDeg P z) -
        ((mass K w h).filter (rimH h)).card := by
    have h₁ := B.excess_exact kp
    have h₂ := B.excess_units kp
    omega
  rw [lhs, ← rhs]
  exact B.site_payment kp hk

/-- Per-block inequality: the block need not contain the ends of bare
    edges incident to it. Only full squares are used to close a block. -/
theorem Board.block_quota (B : Board O P M w h) (ha : P a) :
    |∑ z ∈ (mass (fullBlock P a) w h).filter (loneFace P),
      vacancy O z * (if faceEdge P M z then 1 else -1)| ≤
      (∑ z ∈ (mass (fullBlock P a) w h).filter (fun z => vacancy O z = 0), vDeg P z) -
        ((mass (fullBlock P a) w h).filter (rimH h)).card :=
  B.face_quota (block_sub ha) (block_closed _ _)

end Sahbi.Crossing
