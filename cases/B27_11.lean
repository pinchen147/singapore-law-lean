/-!
# A 1933 law shuts Christians out of the Ngee Ann Kongsi, even Teochew MPs

Provisions: Ngee Ann Kongsi (Incorporation) Ordinance 1933, ss 3(2), 7(2)(a), 7(11), First Schedule.

Assumptions: the applicant signs the First Schedule form only if it is true; an MP is "eligible for membership" when
s 3(2) could be met. Expulsion, bankruptcy and holding several qualifying posts are left out.
-/
namespace B27_11

inductive Faith
  | christian
  | teochewReligion -- a non-Christian religion professed by members of the Teochew Community
  | none
  deriving DecidableEq

structure Person where
  age : Nat
  yearsResident : Nat
  teochew : Prop        -- of the Teochew Community of, or originating from, one of the Eight Districts
  faith : Faith

/-- First Schedule: "being a non-Christian and a member of the Teochew Community of Singapore". -/
def CanTruthfullySign (p : Person) : Prop := p.faith ≠ .christian ∧ p.teochew

/-- Section 3(2). -/
def EligibleForMembership (p : Person) : Prop :=
  (21 ≤ p.age ∧ 2 ≤ p.yearsResident ∧ p.teochew) ∧ CanTruthfullySign p

/-- Section 7(2)(a): a Teochew MP sits automatically, if eligible for membership. -/
def AutomaticSeat (isMP : Prop) (p : Person) : Prop := isMP ∧ p.teochew ∧ EligibleForMembership p

/-- Section 7(11): age 22, a Teochew religion other than Christianity, and 6 months as a member. -/
def EligibleForElection (p : Person) (monthsMember : Nat) : Prop :=
  22 ≤ p.age ∧ p.faith = .teochewReligion ∧ 6 ≤ monthsMember

/-- No Christian qualifies for membership, an automatic seat or election, whatever else is true of them. -/
theorem christian_excluded (p : Person) (h : p.faith = .christian) (isMP : Prop) (m : Nat) :
    ¬ EligibleForMembership p ∧ ¬ AutomaticSeat isMP p ∧ ¬ EligibleForElection p m := by
  simp [EligibleForMembership, AutomaticSeat, EligibleForElection, CanTruthfullySign, h]

/-- Two Teochew MPs aged 40, resident 2 years, alike except in faith: one sits, the other cannot. -/
theorem same_mp_different_faith :
    AutomaticSeat True ⟨40, 2, True, .teochewReligion⟩ ∧ ¬ AutomaticSeat True ⟨40, 2, True, .christian⟩ := by
  simp [AutomaticSeat, EligibleForMembership, CanTruthfullySign]

/-- Someone with no religion can join, and can sit as an MP, but can never be elected to the committee. -/
theorem no_religion_joins_but_not_elected (m : Nat) :
    EligibleForMembership ⟨40, 2, True, .none⟩ ∧ AutomaticSeat True ⟨40, 2, True, .none⟩ ∧
    ¬ EligibleForElection ⟨40, 2, True, .none⟩ m := by
  simp [AutomaticSeat, EligibleForMembership, EligibleForElection, CanTruthfullySign]

#print axioms christian_excluded
#print axioms same_mp_different_faith
#print axioms no_religion_joins_but_not_elected

end B27_11
