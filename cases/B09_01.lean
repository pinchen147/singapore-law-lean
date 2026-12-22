/-!
# Under a 2025 law not yet started, a 31st egg makes holiday groceries an unlicensed import

Provisions: Food Safety and Security Act 2025, ss 42(1), 43(2)(a), 44(1), 44(3), 48(1), 48(3)(a).

Assumptions: the sections quoted are treated as in force, though no start notice was found as of December 2026; no order under s 44(5) has changed the limits; no exemption under
s 320 or 321; every item is an import-controlled item; no defence under s 67 is made out.
Weight in grams. One `Load` is everything one person brings in on one occasion.
-/
namespace B09_01

/-- What one importer brings in on one occasion, and the licences held. -/
structure Load where
  grams : Nat
  eggs : Nat
  tradeOrFoodBusiness : Bool  -- s 44(1)(a)
  forDonation : Bool          -- s 44(1)(b)
  singleIndividual : Bool     -- s 44(1)(d)
  higherConcern : Bool        -- s 44(3) and (4)
  licenceAndPermit : Bool     -- s 48(1)(c)(i)
  deriving DecidableEq

/-- s 44: taken to be imported for private consumption. -/
def PrivateConsumption (l : Load) : Prop :=
  l.tradeOrFoodBusiness = false ∧ l.forDonation = false ∧
  l.grams ≤ 15000 ∧ (0 < l.eggs → l.eggs ≤ 30) ∧
  l.singleIndividual = true ∧ l.higherConcern = false

/-- s 48(1) with s 43(2)(a): importing without licence and permit something Part 3 applies to. -/
def StrictOffence (l : Load) : Prop := ¬ PrivateConsumption l ∧ l.licenceAndPermit = false

instance (l : Load) : Decidable (PrivateConsumption l) := by
  unfold PrivateConsumption; infer_instance
instance (l : Load) : Decidable (StrictOffence l) := by
  unfold StrictOffence; infer_instance

/-- Whatever else is in the bag and however light it is, more than 30 eggs is an offence. -/
theorem over_thirty_eggs_is_always_an_offence (l : Load) (h : 30 < l.eggs)
    (hl : l.licenceAndPermit = false) : StrictOffence l := by
  refine ⟨?_, hl⟩
  rintro ⟨_, _, _, he, _, _⟩
  have := he (by omega)
  omega

/-- For any lawful personal load, raising the egg count to `n` is an offence exactly when n > 30. -/
theorem the_line_is_exactly_at_thirty (l : Load) (h : PrivateConsumption l)
    (hl : l.licenceAndPermit = false) (n : Nat) :
    StrictOffence { l with eggs := n } ↔ 30 < n := by
  obtain ⟨h1, h2, h3, _, h5, h6⟩ := h
  constructor
  · rintro ⟨hn, _⟩
    apply Nat.lt_of_not_le
    intro hle
    exact hn ⟨h1, h2, h3, fun _ => hle, h5, h6⟩
  · intro hn
    exact over_thirty_eggs_is_always_an_offence _ hn hl

/-- A 2 kg tray carried by an ordinary traveller. -/
def tray (n : Nat) : Load := ⟨2000, n, false, false, true, false, false⟩

theorem thirty_fine_thirty_one_not : ¬ StrictOffence (tray 30) ∧ StrictOffence (tray 31) := by
  decide

/-- A couple with 60 eggs: 30 each is lawful, all 60 with one of them is not. -/
theorem sharing_the_eggs_saves_the_couple :
    (¬ StrictOffence (tray 30) ∧ ¬ StrictOffence (tray (60 - 30))) ∧ StrictOffence (tray 60) := by
  decide

#print axioms over_thirty_eggs_is_always_an_offence
#print axioms the_line_is_exactly_at_thirty
#print axioms thirty_fine_thirty_one_not
#print axioms sharing_the_eggs_saves_the_couple
end B09_01
