/-!
# Leaving work because the employer testified under the Industrial Relations Act

Industrial Relations Act 1960, ss 83 and 84. Section 77J has the parallel testimony rule
for platform workers. This model covers the employee cases.

Assume that ceasing work includes quitting. In the burden examples the Public Prosecutor
has consented in writing. The charge alleges that the employee stopped work because
the employer gave evidence in proceedings under this Act. All other facts are proved.
-/
namespace B18_02

inductive Reason where
  | employerInUnion
  | employerHasCollectiveAgreement
  | employerGaveEvidence
  | lowPay
  | anythingElse
  deriving DecidableEq

/-- Examples within s 83(a) to (c). Evidence means evidence in proceedings under this Act. -/
def listed : Reason → Bool
  | .employerInUnion | .employerHasCollectiveAgreement | .employerGaveEvidence => true
  | .lowPay | .anythingElse => false

structure Case where
  ceasedWork : Bool
  circumstanceTrue : Bool
  trueReason : Reason
  disprovesAllegedMotive : Bool

/-- Section 83 concerns the actual reason for stopping work. -/
def Offence (c : Case) : Prop :=
  c.ceasedWork = true ∧ c.circumstanceTrue = true ∧ listed c.trueReason = true

/-- Under s 84(1) the worker must disprove the motive alleged in the charge once
the other facts are proved. This predicate makes no finding about the verdict. -/
def BurdenUnmet (c : Case) : Prop :=
  c.ceasedWork = true ∧ c.circumstanceTrue = true ∧ c.disprovesAllegedMotive = false

instance (c : Case) : Decidable (Offence c) := by unfold Offence; infer_instance

theorem testimony_yes_low_pay_no (p : Bool) :
    Offence ⟨true, true, .employerGaveEvidence, p⟩ ∧ ¬ Offence ⟨true, true, .lowPay, p⟩ := by
  cases p <;> decide

theorem burden_unmet_iff (r : Reason) (p : Bool) :
    BurdenUnmet ⟨true, true, r, p⟩ ↔ p = false :=
  ⟨fun h => h.2.2, fun hp => ⟨rfl, rfl, hp⟩⟩

theorem low_pay_burden_unmet :
    ∃ c : Case, c.trueReason = .lowPay ∧ ¬ Offence c ∧ BurdenUnmet c :=
  ⟨⟨true, true, .lowPay, false⟩, rfl, by decide, (burden_unmet_iff .lowPay false).2 rfl⟩

#print axioms testimony_yes_low_pay_no
#print axioms burden_unmet_iff
#print axioms low_pay_burden_unmet
end B18_02
