/-!
# Habitually associating with prostitutes can lead to a court bond, then jail

Provisions: Criminal Procedure Code 2010, ss 45, 50 and 54(1).

Assumptions: the bond period is in months; "necessary" is the court's finding after the inquiry;
`gives` means the security was given by the start date.
-/
namespace B19_08

structure Person where
  habituallyOffends : Bool
  habituallyWithListed : Bool
  /-- So desperate or dangerous as to pose a risk to the community when at large. -/
  desperateOrDangerousAndCommunityRisk : Bool

/-- s 45(a) to (c): any one is enough to start proceedings. -/
def Ground (p : Person) : Prop :=
  p.habituallyOffends = true ∨ p.habituallyWithListed = true ∨ p.desperateOrDangerousAndCommunityRisk = true

instance (p : Person) : Decidable (Ground p) := by unfold Ground; infer_instance

/-- Longest committal in months under s 54(1), for a bond of `bond` months (s 45: at most 24). -/
def maxPrison (p : Person) (necessary gives : Bool) (bond : Nat) : Nat :=
  if Ground p ∧ necessary = true ∧ gives = false then min bond 24 else 0

theorem company_alone_is_a_ground (p : Person) (h : p.habituallyWithListed = true) : Ground p :=
  Or.inr (Or.inl h)

theorem no_offence_needed (p : Person) (hc : p.habituallyWithListed = true) (bond : Nat)
    (hb : bond ≤ 24) (o d : Bool) :
    maxPrison { p with habituallyOffends := o, desperateOrDangerousAndCommunityRisk := d } true false bond = bond := by
  simp only [maxPrison, Ground, hc]; simp; omega

theorem never_above_two_years (p : Person) (n g : Bool) (bond : Nat) :
    maxPrison p n g bond ≤ 24 := by
  simp only [maxPrison]; split <;> omega

theorem safe_if_given_or_unnecessary (p : Person) (b : Bool) (bond : Nat) :
    maxPrison p b true bond = 0 ∧ maxPrison p false b bond = 0 := by simp [maxPrison]

theorem example_volunteer : maxPrison ⟨false, true, false⟩ true false 24 = 24 := by decide

#print axioms company_alone_is_a_ground
#print axioms no_offence_needed
#print axioms never_above_two_years
#print axioms safe_if_given_or_unnecessary
#print axioms example_volunteer
end B19_08
