/-!
# Bringing a 31st egg into Singapore can mean up to 12 months in jail

Part 1, the law today: Animals and Birds Act 1965, ss 2 and 8(1), (3). A "bird" includes its eggs, and importing one
without a licence is an offence. The Act sets no number. The 30 eggs for personal use are the Singapore Food Agency's
published limit, taken here as the only import without a licence that is allowed.

Part 2, a 2025 law: Food Safety and Security Act 2025, ss 42(1), 43(2)(a), 44(1), 44(3), 48(1), 48(3)(a). These sections have
not started (Singapore Food Agency, 2 November 2026). Assumptions: they are in force; no order under s 44(5) has changed the limits; no
exemption under s 320 or 321; every item is an import-controlled item; nobody with a licence and permit is importing for the
traveller; no defence under s 67 is made out.
Weight in grams. One `Load` is everything one person brings in on one occasion.
-/
namespace B09_01

/-! ## Part 1: the law today -/

/-- The Singapore Food Agency's limit for one traveller's own use. -/
def personalLimit : Nat := 30

/-- Importing eggs outside the personal limit and without a licence. -/
def OffenceToday (eggs : Nat) (licence : Bool) : Prop := personalLimit < eggs ∧ licence = false

instance (n : Nat) (l : Bool) : Decidable (OffenceToday n l) := by unfold OffenceToday; infer_instance

/-- Animals and Birds Act s 8(3): the longest jail term, in months. -/
def maxJailToday (eggs : Nat) (licence : Bool) : Nat := if OffenceToday eggs licence then 12 else 0

/-- Without a licence, the longest jail term is 12 months exactly when there are more than 30 eggs. -/
theorem today_the_line_is_at_thirty (n : Nat) : maxJailToday n false = 12 ↔ 30 < n := by
  by_cases h : 30 < n <;> simp [maxJailToday, OffenceToday, personalLimit, h]

theorem today_thirty_fine_thirty_one_not : maxJailToday 30 false = 0 ∧ maxJailToday 31 false = 12 := by decide

theorem today_a_licence_is_enough (n : Nat) : maxJailToday n true = 0 := by simp [maxJailToday, OffenceToday]

/-! ## Part 2: the 2025 law -/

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

/-- s 48(3)(a): the longest jail term under the 2025 law when the traveller did not know, in months. -/
def maxJailUnder2025Law (l : Load) : Nat := if StrictOffence l then 3 else 0

/-- For every tray over the limit, the 2025 law's maximum for that offence is a quarter of today's. -/
theorem the_2025_law_cuts_the_maximum (n : Nat) (h : 30 < n) :
    4 * maxJailUnder2025Law (tray n) = maxJailToday n false := by
  have hs : StrictOffence (tray n) := over_thirty_eggs_is_always_an_offence _ h rfl
  simp [maxJailUnder2025Law, hs, maxJailToday, OffenceToday, personalLimit, h]

#print axioms the_2025_law_cuts_the_maximum
#print axioms today_the_line_is_at_thirty
#print axioms today_thirty_fine_thirty_one_not
#print axioms today_a_licence_is_enough
#print axioms over_thirty_eggs_is_always_an_offence
#print axioms the_line_is_exactly_at_thirty
#print axioms thirty_fine_thirty_one_not
#print axioms sharing_the_eggs_saves_the_couple
end B09_01
