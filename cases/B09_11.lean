/-!
# The law tells four kinds of accountant to answer, then punishes only three

Provisions: Accountants Act 2004, ss 2(1), 18, 18A, 41(5), 41(7).

Assumptions: an accounting LLP (approved under s 18A) is not also an accounting firm (approved under s 18);
penal words are read strictly, so only those named as guilty are guilty.
-/
namespace B09_11

inductive Practice
  | publicAccountant | accountingCorporation | accountingFirm | accountingLLP
  deriving DecidableEq

/-- s 41(7), first half: "If any ... refuses or fails, without reasonable excuse". -/
def namedAsRefuser : List Practice :=
  [.publicAccountant, .accountingCorporation, .accountingFirm, .accountingLLP]

/-- s 41(7), second half: "the ... (as the case may be) shall be guilty of an offence". -/
def namedAsGuilty : List Practice :=
  [.publicAccountant, .accountingCorporation, .accountingFirm]

/-- Guilt needs a refusal without reasonable excuse, and a name in both halves. -/
def Guilty (p : Practice) (refused excused : Bool) : Prop :=
  refused = true ∧ excused = false ∧ p ∈ namedAsRefuser ∧ p ∈ namedAsGuilty

/-- Every practice is told to answer. -/
theorem all_four_are_named_as_refusers (p : Practice) : p ∈ namedAsRefuser := by
  cases p <;> decide

/-- An unexcused refusal makes a practice guilty unless it is an accounting LLP. -/
theorem guilty_unless_an_llp (p : Practice) : Guilty p true false ↔ p ≠ .accountingLLP := by
  cases p <;> simp [Guilty, namedAsRefuser, namedAsGuilty]

/-- No refusal of any kind makes an accounting LLP guilty. -/
theorem llp_is_never_guilty (r e : Bool) : ¬ Guilty .accountingLLP r e := by
  simp [Guilty, namedAsGuilty]

#print axioms all_four_are_named_as_refusers
#print axioms guilty_unless_an_llp
#print axioms llp_is_never_guilty
end B09_11
