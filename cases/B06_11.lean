/-!
# Under the Moneylenders Act, keeping a credit report risks more than leaking it

Provisions: Moneylenders Act 2008, ss 67(3), 68(2), 69(4), 70(2), 71(4) and 72(2).

Assumptions: no reasonable excuse; the disclosure is outside the exceptions in s 69. Whole dollars and
months.
-/
namespace B06_11

structure MaxPenalty where
  fine : Nat
  months : Nat
  deriving DecidableEq

/-- Duties about borrower information in ss 67 to 72. -/
inductive Breach where
  | keepsReportTooLong
  | failsToReportRepayments
  | requestsWithoutPurpose
  | misuses
  | discloses
  | failsToSecure
  | failsToCorrect
  | ignoresRegistrar
  deriving DecidableEq

/-- ss 67(3); 68(2); 69(4) for requesting, using and disclosing; 70(2); 71(4); 72(2). -/
def maxPenalty : Breach → MaxPenalty
  | .keepsReportTooLong => ⟨30000, 12⟩
  | .failsToReportRepayments => ⟨20000, 6⟩
  | .requestsWithoutPurpose | .misuses | .discloses => ⟨20000, 6⟩
  | .failsToSecure => ⟨20000, 6⟩
  | .failsToCorrect => ⟨20000, 6⟩
  | .ignoresRegistrar => ⟨20000, 6⟩

/-- Late disposal carries a higher maximum fine and jail term than every other breach in ss 67 to 72. -/
theorem keeping_is_worst (b : Breach) (h : b ≠ .keepsReportTooLong) :
    (maxPenalty b).fine < (maxPenalty .keepsReportTooLong).fine ∧
    (maxPenalty b).months < (maxPenalty .keepsReportTooLong).months := by
  cases b <;> first | exact absurd rfl h | decide

/-- Against leaking: one and a half times the fine and twice the jail. -/
theorem ratio_to_leaking :
    2 * (maxPenalty .keepsReportTooLong).fine = 3 * (maxPenalty .discloses).fine ∧
    (maxPenalty .keepsReportTooLong).months = 2 * (maxPenalty .discloses).months := by decide

#print axioms keeping_is_worst
#print axioms ratio_to_leaking
end B06_11
