/-!
# Read literally, the ban on fake cigarettes also bans real ones

Provisions: Tobacco and Vaporisers Control Act 1993, new s 16A(1)(a), (2) and (6)
(Act 9 of 2026, s 7, in force since 1 May 2026; s 16(1), (3) and (8) before that), s 18(3), (4) and (11) as amended by Act 9 of 2026, s 9.

Assumptions
* "Article" has its ordinary meaning, so a cigarette is an article.
* Paragraphs (i) to (iv) of s 16A(1)(a) are alternatives.
* The section heading ("imitation tobacco products") is not used to narrow the words.
* No exemption order under s 22 applies.
* We consider whole articles, devices and food products in Singapore, excluding vaporisers.
* The retail example meets all other licence, product, packaging and sale requirements.
* Each cigarette is sold as part of a compliant pack to a buyer aged 21 or over.
-/
namespace B12_02

/-- The facts about an item that the two sections look at. -/
structure Item where
  foodToyDeviceOrArticle : Bool
  tobaccoProduct : Bool
  resemblesTobacco : Bool
  capableOfBeingSmoked : Bool
  canMimicSmoking : Bool
  packagingResembles : Bool
  bannedBySection14 : Bool
  bannedBySection15 : Bool

/-- s 16A(1)(a) and (2): the ban on selling. Whether the item is a tobacco product is never asked. -/
def Section16A (i : Item) : Prop :=
  i.foodToyDeviceOrArticle = true ∧
    (i.resemblesTobacco = true ∨ i.capableOfBeingSmoked = true ∨
      i.canMimicSmoking = true ∨ i.packagingResembles = true)

/-- s 18(3) and (11): what a retail licence covers. -/
def LicenceCovers (i : Item) : Prop :=
  i.tobaccoProduct = true ∧ i.bannedBySection14 = false ∧ i.bannedBySection15 = false

/-- A lawful retail sale needs the licence to cover it and s 16A not to forbid it. -/
def LawfulSale (licensed : Prop) (i : Item) : Prop :=
  licensed ∧ LicenceCovers i ∧ ¬ Section16A i

/-- No article that can be smoked may be sold, licence or no licence. -/
theorem no_lawful_smokable (licensed : Prop) (i : Item)
    (ha : i.foodToyDeviceOrArticle = true) (hs : i.capableOfBeingSmoked = true) :
    ¬ LawfulSale licensed i :=
  fun h => h.2.2 ⟨ha, Or.inr (Or.inl hs)⟩

/-- Being real tobacco makes no difference to s 16A. -/
theorem real_tobacco_is_no_defence (i : Item) (t : Bool) :
    Section16A { i with tobaccoProduct := t } ↔ Section16A i := Iff.rfl

/-- An ordinary cigarette sold in a compliant pack of 20. -/
def cigarette : Item := {
  foodToyDeviceOrArticle := true
  tobaccoProduct := true
  resemblesTobacco := false
  capableOfBeingSmoked := true
  canMimicSmoking := false
  packagingResembles := false
  bannedBySection14 := false
  bannedBySection15 := false
}

/-- The licence covers the cigarette and s 16A forbids its sale: both at once. -/
theorem licensed_and_forbidden : LicenceCovers cigarette ∧ Section16A cigarette := by
  simp [LicenceCovers, Section16A, cigarette]

#print axioms no_lawful_smokable
#print axioms real_tobacco_is_no_defence
#print axioms licensed_and_forbidden
end B12_02
