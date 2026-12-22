/-!
# For soldiers, careless flying that endangers people can carry less jail than risking the aircraft

Provisions: Singapore Armed Forces Act 1972, s 36(b), s 41(b), s 54(1), (2).

Assumptions: the conduct is negligent, not wilful or with wilful neglect; each offence is compared by its own
maximum jail term in years.
-/
namespace B16_09

/-- A negligent act by a person subject to military law. -/
structure Act where
  /-- done in flying, or in relation to any aircraft -/
  aircraft : Bool
  likelyToHurtPeople : Bool
  aircraftHazarded : Bool
  /-- done with a thing or substance that may be dangerous to life or property -/
  dangerousThing : Bool

/-- s 54: 4 years, but not more than 2 without wilfulness or wilful neglect. -/
def flyingMax (a : Act) : Nat := if a.aircraft && a.likelyToHurtPeople then min 4 2 else 0

/-- s 36(b): 3 years when not wilful. -/
def hazardMax (a : Act) : Nat := if a.aircraftHazarded then 3 else 0

/-- s 41(b): 3 years when negligent (only the danger to people is modelled). -/
def dangerMax (a : Act) : Nat := if a.dangerousThing && a.likelyToHurtPeople then 3 else 0

theorem people_cost_less_than_the_plane (a b : Act) (h : b.aircraftHazarded = true) :
    flyingMax a < hazardMax b := by
  simp only [flyingMax, hazardMax, h]; split <;> decide

/-- If an aircraft counts as a dangerous thing, s 41 always allows more than the special 2-year flying cap. -/
theorem general_offence_defeats_the_flying_cap (a : Act) (h1 : a.likelyToHurtPeople = true)
    (h2 : a.dangerousThing = true) : flyingMax a < dangerMax a := by
  simp only [flyingMax, dangerMax, h1, h2]; split <;> decide

theorem example_crowd_and_sea :
    flyingMax ⟨true, true, false, false⟩ = 2 ∧ hazardMax ⟨true, false, true, false⟩ = 3 ∧
    dangerMax ⟨false, true, false, true⟩ = 3 := by decide

#print axioms people_cost_less_than_the_plane
#print axioms general_offence_defeats_the_flying_cap
#print axioms example_crowd_and_sea
end B16_09
