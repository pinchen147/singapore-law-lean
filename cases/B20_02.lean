/-!
# The smallest drink-driving fine strips a Senior Counsel's title, not an MP's seat

Legal Profession Act 1966, s 30(5)(d); Road Traffic Act 1961, s 67(1); Constitution, Art 45(1)(e)(i) as
replaced by Act 19 of 2022.

Assumptions: a first conviction punished by a fine alone; no free pardon. Whole dollars.
-/
namespace B20_02

/-- LPA s 30(5)(d): the appointment is deemed revoked on "a fine of not less than $2,000". -/
def seniorCounselRevoked (fine : Nat) : Prop := 2000 ≤ fine

/-- Constitution Art 45(1)(e)(i): disqualified on "a fine of not less than $10,000". -/
def mpDisqualified (fine : Nat) : Prop := 10000 ≤ fine

/-- RTA s 67(1), first conviction: a fine "of not less than $2,000 and not more than $10,000". -/
def lawfulFirstFine (fine : Nat) : Prop := 2000 ≤ fine ∧ fine ≤ 10000

/-- Every fine a court may impose for a first drink-driving offence removes the title. -/
theorem every_fine_revokes (f : Nat) (h : lawfulFirstFine f) : seniorCounselRevoked f := h.1

/-- Among those fines, the MP is disqualified only at the very top one. -/
theorem mp_only_at_maximum (f : Nat) (h : lawfulFirstFine f) : mpDisqualified f ↔ f = 10000 := by
  unfold lawfulFirstFine at h; unfold mpDisqualified; omega

/-- For any offence, the title goes and the seat stays exactly when the fine is $2,000 to $9,999. -/
theorem treated_differently_iff (f : Nat) :
    (seniorCounselRevoked f ∧ ¬ mpDisqualified f) ↔ (2000 ≤ f ∧ f ≤ 9999) := by
  unfold seniorCounselRevoked mpDisqualified; omega

/-- The minimum $2,000 fine: title lost, seat kept. A $1,999 fine for another offence: title kept. -/
theorem example_minimum : lawfulFirstFine 2000 ∧ seniorCounselRevoked 2000 ∧ ¬ mpDisqualified 2000 ∧
    ¬ seniorCounselRevoked 1999 := by
  unfold lawfulFirstFine seniorCounselRevoked mpDisqualified; omega

#print axioms every_fine_revokes
#print axioms mp_only_at_maximum
#print axioms treated_differently_iff
#print axioms example_minimum
end B20_02
