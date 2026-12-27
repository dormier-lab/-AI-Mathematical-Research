module

public import Sahbi.Crossing

@[expose] public section

/- Geometry for two systems of requests and bridges. O is the occupied set
   in ordinary integer coordinates, A and B the two disjoint bridge supports.
   These predicates may be extended by false outside a finite grid. -/
namespace Sahbi.Crossing

def flipSet (S : Point → Prop) (z : Point) : Prop := S z.swap

def site (x y : Int) : Point := (2*x, 2*y)
def center (x y : Int) : Point := (2*x, 2*y+1)
def middle (x y : Int) : Point := (2*x+1, 2*y)
def face (x y : Int) : Point := (2*x+1, 2*y+1)

def Full (O : Point → Prop) (x y : Int) : Prop := O (x,y) ∧ O (x,y+1)
def EmptyPair (O : Point → Prop) (x y : Int) : Prop := ¬ O (x,y) ∧ ¬ O (x,y+1)
def Request (O : Point → Prop) (x y : Int) : Prop :=
  (Full O x y ∧ EmptyPair O (x+1) y) ∨ (EmptyPair O x y ∧ Full O (x+1) y)

/- An envelope for every horizontal route. At an odd-odd point the two
   columns must be full and empty in either order. A vertical midpoint
   may be used only when it is not internal to the other bridge support. -/
def Allowed (O A B : Point → Prop) (z : Point) : Prop :=
  let x := z.1 / 2
  let y := z.2 / 2
  if z.1 % 2 = 0 then
    if z.2 % 2 = 0 then A (x,y)
    else ¬ (B (x,y) ∧ B (x,y+1))
  else
    if z.2 % 2 = 0 then A (x,y) ∧ A (x+1,y)
    else Request O x y

def Strip (O A B : Point → Prop) (h : Int) (z : Point) : Prop :=
  0 ≤ z.2 ∧ z.2 < 2*h-1 ∧ Allowed O A B z

def Across (O A B : Point → Prop) (w h : Int) : Prop :=
  ∃ l r : Point, l.1 = -1 ∧ r.1 = 2*w-1 ∧ Walk (Strip O A B h) l r

variable {O A B : Point → Prop} {x y w h : Int} {u v z : Point}

theorem Step.swap (hs : Step u v) : Step u.swap v.swap := by
  rcases hs with hh | hv
  · exact Or.inr hh
  · exact Or.inl hv

theorem Walk.swap (hw : Walk A u v) : Walk (flipSet A) u.swap v.swap := by
  induction hw with
  | start ha => exact .start (by simpa [flipSet])
  | next _ hs ha ih => exact ih.next hs.swap (by simpa [flipSet])

private theorem request_incompatible (hh : Request O x y)
    (hv : Request (flipSet O) y x) : False := by
  rcases hh with ⟨hl, hr⟩ | ⟨hl, hr⟩ <;> rcases hv with ⟨hb, ht⟩ | ⟨hb, ht⟩
  · exact hr.1 hb.2
  · exact hb.1 hl.1
  · exact hl.1 hb.1
  · exact hb.2 hr.1

theorem separated (sep : ∀ t, A t → ¬ B t) (ha : Allowed O A B z)
    (hb : Allowed (flipSet O) (flipSet B) (flipSet A) z.swap) : False := by
  by_cases hx : z.1 % 2 = 0 <;> by_cases hy : z.2 % 2 = 0 <;>
    simp only [Allowed, Prod.fst_swap, Prod.snd_swap, hx, hy,
      ↓reduceIte] at ha hb
  · exact sep _ ha hb
  · exact ha hb
  · exact hb ha
  · exact request_incompatible ha hb

/-- Two families with disjoint bridge supports cannot both traverse their
    opposite sides. The arguments of the second family are transposed. -/
theorem not_both (sep : ∀ t, A t → ¬ B t) (hh : Across O A B w h)
    (hv : Across (flipSet O) (flipSet B) (flipSet A) h w) : False := by
  obtain ⟨a, b, ha, hb, hH⟩ := hh
  obtain ⟨p, q, hp, hq, hV⟩ := hv
  have hy : ∀ z, Strip O A B h z → p.swap.2 ≤ z.2 ∧ z.2 < q.swap.2 := by
    intro z hz
    change p.1 ≤ z.2 ∧ z.2 < q.1
    have := hz.1
    have := hz.2.1
    omega
  have hx : ∀ z, flipSet (Strip (flipSet O) (flipSet B) (flipSet A) w) z →
      a.1 < z.1 ∧ z.1 ≤ b.1 := by
    intro z hz
    have h₀ : 0 ≤ z.1 := hz.1
    have h₁ : z.1 < 2*w-1 := hz.2.1
    omega
  obtain ⟨z, hz, hz'⟩ := meet hH hV.swap hy hx
  exact separated sep hz.2.2 hz'.2.2

def Port (B : Point → Prop) (h x y : Int) : Prop :=
  0 ≤ y ∧ y+1 < h ∧ ¬ Full B x y

private theorem odd_half (x : Int) : (2*x+1)/2 = x := by omega

theorem strip_site (ht : 0 ≤ y ∧ y < h) (ha : A (x,y)) :
    Strip O A B h (site x y) := by
  refine ⟨?_, ?_, ?_⟩
  · dsimp [site]; omega
  · dsimp [site]; omega
  · simpa [site, Allowed] using ha

theorem strip_center (hp : Port B h x y) : Strip O A B h (center x y) := by
  obtain ⟨h₀, h₁, h₂⟩ := hp
  refine ⟨?_, ?_, ?_⟩
  · dsimp [center]; omega
  · dsimp [center]; omega
  · simpa [center, Allowed, odd_half, Full] using h₂

theorem strip_middle (ht : 0 ≤ y ∧ y < h) (hl : A (x,y)) (hr : A (x+1,y)) :
    Strip O A B h (middle x y) := by
  refine ⟨?_, ?_, ?_⟩
  · dsimp [middle]; omega
  · dsimp [middle]; omega
  · simpa [middle, Allowed, odd_half] using And.intro hl hr

theorem strip_face (ht : 0 ≤ y ∧ y+1 < h) (hs : Request O x y) :
    Strip O A B h (face x y) := by
  refine ⟨?_, ?_, ?_⟩
  · dsimp [face]; omega
  · dsimp [face]; omega
  · simpa [face, Allowed, odd_half] using hs

def InHeight (A : Point → Prop) (h : Int) : Prop :=
  ∀ t, A t → 0 ≤ t.2 ∧ t.2 < h

private theorem lift_right (hh : InHeight A h) (hl : A (x,y)) (hr : A (x+1,y)) :
    Walk (Strip O A B h) (site x y) (site (x+1) y) := by
  have ht := hh _ hl
  have h₁ : Step (site x y) (middle x y) := Or.inl ⟨rfl, Or.inl rfl⟩
  have h₂ : Step (middle x y) (site (x+1) y) :=
    Or.inl ⟨rfl, Or.inl (by dsimp [middle, site]; omega)⟩
  exact ((Walk.start (strip_site ht hl)).next h₁ (strip_middle ht hl hr)).next
    h₂ (strip_site (hh _ hr) hr)

private theorem lift_up (sep : ∀ t, A t → ¬ B t) (hh : InHeight A h)
    (hl : A (x,y)) (hr : A (x,y+1)) :
    Walk (Strip O A B h) (site x y) (site x (y+1)) := by
  have hp : Port B h x y :=
    ⟨(hh _ hl).1, (hh _ hr).2, fun hf => sep _ hl hf.1⟩
  have h₁ : Step (site x y) (center x y) := Or.inr ⟨rfl, Or.inl rfl⟩
  have h₂ : Step (center x y) (site x (y+1)) :=
    Or.inr ⟨rfl, Or.inl (by dsimp [center, site]; omega)⟩
  exact ((Walk.start (strip_site (hh _ hl) hl)).next h₁ (strip_center hp)).next
    h₂ (strip_site (hh _ hr) hr)

private theorem lift_step (sep : ∀ t, A t → ¬ B t) (hh : InHeight A h)
    (hu : A u) (hv : A v) (hs : Step u v) :
    Walk (Strip O A B h) (site u.1 u.2) (site v.1 v.2) := by
  obtain ⟨i,j⟩ := u
  obtain ⟨k,l⟩ := v
  simp only [Step, Hor, Ver] at hs
  rcases hs with ⟨rfl, e | e⟩ | ⟨rfl, e | e⟩
  · subst k; exact lift_right hh hu hv
  · subst i; exact (lift_right hh hv hu).symm
  · subst l; exact lift_up sep hh hu hv
  · subst j; exact (lift_up sep hh hv hu).symm

/-- Subdivide each edge of a bridge walk into two unit steps. -/
theorem lift_walk (sep : ∀ t, A t → ¬ B t) (hh : InHeight A h)
    (hw : Walk A u v) :
    Walk (Strip O A B h) (site u.1 u.2) (site v.1 v.2) := by
  induction hw with
  | start hu => exact .start (strip_site (hh _ hu) hu)
  | next hw hs hv ih => exact ih.trans (lift_step sep hh hw.last hv hs)

def Touches (p u : Point) : Prop := u = p ∨ u = (p.1,p.2+1)

private theorem half_bridge (hp : Port B h z.1 z.2) (hu : A u)
    (ht : Touches z u) : Walk (Strip O A B h) (center z.1 z.2) (site u.1 u.2) := by
  have hh : 0 ≤ u.2 ∧ u.2 < h := by
    obtain ⟨hl, hr, _⟩ := hp
    rcases ht with rfl | rfl <;> omega
  have hs : Step (center z.1 z.2) (site u.1 u.2) := by
    rcases ht with rfl | rfl
    · exact Or.inr ⟨rfl, Or.inr rfl⟩
    · exact Or.inr ⟨rfl, Or.inl (by dsimp [site, center]; omega)⟩
  exact (Walk.start (strip_center hp)).next hs (strip_site hh hu)

private theorem face_left (x y : Int) : Step (center x y) (face x y) :=
  Or.inl ⟨rfl, Or.inl rfl⟩

private theorem face_right (x y : Int) : Step (face x y) (center (x+1) y) :=
  Or.inl ⟨rfl, Or.inl (by dsimp [face, center]; omega)⟩

/-- A route between port centers. Requests cross to the adjacent column.
    A bridge joins two vertical pairs through endpoints in the same component
    of A. Revisiting a port and reversing or concatenating routes are legal. -/
inductive Route (O A B : Point → Prop) (h : Int) : Point → Point → Prop where
  | stay {x y : Int} (hp : Port B h x y) : Route O A B h (x,y) (x,y)
  | send {x y : Int} (hl : Port B h x y) (hr : Port B h (x+1) y) (hs : Request O x y) :
      Route O A B h (x,y) (x+1,y)
  | bridge {s t u v : Point} (hs : Port B h s.1 s.2) (ht : Port B h t.1 t.2)
      (hu : Touches s u) (hv : Touches t v) (hw : Walk A u v) : Route O A B h s t
  | symm {s t : Point} (r : Route O A B h s t) : Route O A B h t s
  | trans {s t r : Point} (r₁ : Route O A B h s t) (r₂ : Route O A B h t r) : Route O A B h s r

theorem Route.realize (sep : ∀ t, A t → ¬ B t) (hh : InHeight A h)
    (r : Route O A B h u v) :
    Walk (Strip O A B h) (center u.1 u.2) (center v.1 v.2) := by
  induction r with
  | stay hp => exact .start (strip_center hp)
  | send hl hr hs =>
    have hf := strip_face (A := A) (B := B) ⟨hl.1, hl.2.1⟩ hs
    exact ((Walk.start (strip_center hl)).next (face_left _ _) hf).next
      (face_right _ _) (strip_center hr)
  | bridge hs ht hu hv hw =>
    exact ((half_bridge hs hw.first hu).trans (lift_walk sep hh hw)).trans
      (half_bridge ht hw.last hv).symm
  | symm _ ih => exact ih.symm
  | trans _ _ i j => exact i.trans j

/-- An abstract route whose two outer half-requests lie on opposite sides. -/
def Traversal (O A B : Point → Prop) (w h : Int) : Prop :=
  ∃ y z : Int, Port B h 0 y ∧ Port B h (w-1) z ∧
    Request O (-1) y ∧ Request O (w-1) z ∧ Route O A B h (0,y) (w-1,z)

theorem Traversal.realize (sep : ∀ t, A t → ¬ B t) (hh : InHeight A h)
    (r : Traversal O A B w h) : Across O A B w h := by
  obtain ⟨i, j, hl, hr, sl, sr, hw⟩ := r
  have lf : Strip O A B h (face (-1) i) := strip_face ⟨hl.1, hl.2.1⟩ sl
  have rf : Strip O A B h (face (w-1) j) := strip_face ⟨hr.1, hr.2.1⟩ sr
  have h₀ : Step (face (-1) i) (center 0 i) := face_right (-1) i
  refine ⟨face (-1) i, face (w-1) j, rfl, by dsimp [face]; omega, ?_⟩
  exact (((Walk.start lf).next h₀ (strip_center hl)).trans
    (hw.realize sep hh)).next (face_left _ _) rf

/-- The noncrossing argument for the two port systems. -/
theorem incompatible (sep : ∀ t, A t → ¬ B t)
    (hA : InHeight A h) (hB : InHeight (flipSet B) w)
    (r : Traversal O A B w h)
    (s : Traversal (flipSet O) (flipSet B) (flipSet A) h w) : False := by
  have sep' : ∀ t, flipSet B t → ¬ flipSet A t := fun t hb ha => sep t.swap ha hb
  exact not_both sep (r.realize sep hA) (s.realize sep' hB)

end Sahbi.Crossing



