/-!
# Quitting because your boss testified in a labour case looks like a crime

Provisions: Industrial Relations Act 1960, ss 83, 84(1); s 77J (platform workers) has the same words.

Assumptions: "ceases work" includes leaving the job for good; the Public Prosecutor has consented
(s 84(2)); the prosecution proves everything except the reason.
-/
namespace B18_02

/-- Why the worker stopped working. The first three are s 83(a), (b) and (c). -/
inductive Reason where
  | employerInUnion
  | employerHasCollectiveAgreement
  | employerGaveEvidence
  | lowPay
  | anythingElse
  deriving DecidableEq

def listed : Reason → Bool
  | .employerInUnion | .employerHasCollectiveAgreement | .employerGaveEvidence => true
  | .lowPay | .anythingElse => false

structure Case where
  ceasedWork : Bool
  circumstanceTrue : Bool   -- e.g. the employer did in fact give evidence
  trueReason : Reason
  workerProvesOtherReason : Bool
  deriving DecidableEq

/-- s 83: the offence as it really happened. -/
def Offence (c : Case) : Prop :=
  c.ceasedWork = true ∧ c.circumstanceTrue = true ∧ listed c.trueReason = true

/-- s 84(1): once the other facts are proved, the worker must disprove the alleged reason. -/
def Convicted (c : Case) : Prop :=
  c.ceasedWork = true ∧ c.circumstanceTrue = true ∧ c.workerProvesOtherReason = false

instance (c : Case) : Decidable (Offence c) := by unfold Offence; infer_instance
instance (c : Case) : Decidable (Convicted c) := by unfold Convicted; infer_instance

/-- A worker who leaves and cannot prove the reason is convicted, whatever the true reason was. -/
theorem no_proof_means_conviction (r : Reason) : Convicted ⟨true, true, r, false⟩ :=
  ⟨rfl, rfl, rfl⟩

/-- Leaving because the employer testified is the offence; leaving over low pay is not. -/
theorem testimony_yes_low_pay_no (p : Bool) :
    Offence ⟨true, true, .employerGaveEvidence, p⟩ ∧ ¬ Offence ⟨true, true, .lowPay, p⟩ := by
  cases p <;> decide

/-- So there is a worker who committed no offence and is still convicted for lack of proof. -/
theorem innocent_but_convicted : ∃ c : Case, ¬ Offence c ∧ Convicted c :=
  ⟨⟨true, true, .lowPay, false⟩, by decide⟩

#print axioms no_proof_means_conviction
#print axioms testimony_yes_low_pay_no
#print axioms innocent_but_convicted
end B18_02
