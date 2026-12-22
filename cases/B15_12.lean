/-!
After a positive HIV test, taking precautions alone no longer satisfies the law
Provisions: Infectious Diseases Act 1976, s 23(1), (2), (5), as amended by Act 13 of 2024, s 23
(new s 23(1A)).
Assumptions: before the test the person has reason to believe he or she is infected; the test result is
positive and has been communicated; behaviour is otherwise the same.
-/
namespace B15_12

structure Conduct where
  /-- told the partner of the risk, and the partner agreed, beforehand -/
  toldAndAgreed : Bool
  /-- reasonable precautions during the activity -/
  precautions : Bool

/-- s 23(2): has reason to believe but does not know. No negative test, so paragraph (b) is out. -/
def offenceBeforeTest (c : Conduct) : Bool := !(c.toldAndAgreed || c.precautions)

/-- s 23(1) with s 23(5), and the 2024 exception in s 23(1A) for an undetectable viral load. -/
def offenceAfterTest (undetectable : Bool) (c : Conduct) : Bool :=
  !undetectable && !c.toldAndAgreed

/-- The test turns lawful conduct into an offence exactly for those who take precautions, do not tell
the partner, and do not have an undetectable viral load. -/
theorem test_creates_offence_iff (u : Bool) (c : Conduct) :
    (offenceBeforeTest c = false ∧ offenceAfterTest u c = true) ↔
      (c.precautions = true ∧ c.toldAndAgreed = false ∧ u = false) := by
  cases c with | mk t p => cases t <;> cases p <;> cases u <;> decide

/-- After the test, precautions make no difference to guilt. -/
theorem precautions_stop_counting (u t p q : Bool) :
    offenceAfterTest u ⟨t, p⟩ = offenceAfterTest u ⟨t, q⟩ := rfl

/-- Without an undetectable viral load, the test never makes anyone's conduct lawful. -/
theorem test_never_helps (c : Conduct) (h : offenceBeforeTest c = true) :
    offenceAfterTest false c = true := by
  cases c with | mk t p => cases t <;> cases p <;> simp_all [offenceBeforeTest, offenceAfterTest]

#print axioms test_creates_offence_iff
#print axioms precautions_stop_counting
#print axioms test_never_helps
end B15_12
