/-!
# Forced glue-sniffing rehab stops at 12 months; the limit for volunteers is unclear

Intoxicating Substances Act 1987, ss 2, 17(1), (3), (5), (6).

Assumptions: a volunteer is an "inmate" (a person detained in an approved centre, s 2); the first period is
the full 6 months; each extension order is for the full 3 months. The Act does not say whether s 17(3) or
s 17(5) prevails for volunteers, so both readings are modelled. Lengths are in months.
-/
namespace B26_15

inductive Entry | ordered | volunteer
deriving DecidableEq

/-- Six months, then n extensions of 3 months under s 17(5). -/
def stay (n : Nat) : Nat := 6 + 3 * n

/-- s 17(6): the 12-month cap covers only people admitted under an order. -/
def withinCap (e : Entry) (months : Nat) : Prop := e = .ordered → months ≤ 12

/-- s 17(3): a volunteer "must not be detained" for more than 6 months. -/
def withinVolunteerLimit (e : Entry) (months : Nat) : Prop := e = .volunteer → months ≤ 6

/-- An ordered inmate can be extended twice at most. -/
theorem ordered_at_most_twice (n : Nat) : withinCap .ordered (stay n) ↔ n ≤ 2 := by
  unfold withinCap stay
  exact ⟨fun h => by have := h rfl; omega, fun h _ => by omega⟩

/-- Reading 1, extensions override s 17(3): for any length, some volunteer stay is longer and no cap bites. -/
theorem volunteer_no_ceiling (limit : Nat) :
    ∃ n, limit < stay n ∧ withinCap .volunteer (stay n) :=
  ⟨limit, by unfold stay; omega, fun h => by cases h⟩

/-- Reading 2, s 17(3) prevails: no extension of a volunteer's stay is ever lawful. -/
theorem volunteer_no_extension (n : Nat) : withinVolunteerLimit .volunteer (stay n) ↔ n = 0 := by
  unfold withinVolunteerLimit stay
  exact ⟨fun h => by have := h rfl; omega, fun h _ => by omega⟩

/-- Two extensions make 12 months, three make 15: barred for the ordered inmate, uncapped for the volunteer. -/
theorem example_15_months :
    stay 2 = 12 ∧ stay 3 = 15 ∧ ¬ withinCap .ordered (stay 3) ∧ withinCap .volunteer (stay 3) := by
  refine ⟨rfl, rfl, fun h => ?_, fun h => by cases h⟩
  have := h rfl; unfold stay at this; omega

#print axioms ordered_at_most_twice
#print axioms volunteer_no_ceiling
#print axioms volunteer_no_extension
#print axioms example_15_months
end B26_15
