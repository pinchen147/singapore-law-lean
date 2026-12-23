/-!
# As written, agencies need approval to take jobs trailing workers in government buildings

Provisions: Private Security Industry Act 2007, s 11(1), (2)(b), (2)(c)(iii), (3), (5).

Assumptions: an agency is asked to supply a private investigator for reward. The premises are in
Singapore. No exemption or other ground for approval applies. On the literal reading, surveillance
of someone working there need not relate to the building. The defence concerns a charge under
s 11(1) relating to a listed individual.
-/
namespace B07_05

/-- The person to be watched. -/
structure Target where
  listedIndividual : Bool       -- s 11(2)(b): political figure, diplomat, or household family member
  worksInGovBuilding : Bool     -- s 11(2)(c)(iii): resides or works in a building the Government owns or occupies

/-- Purpose and place are arbitrary types. Neither restricts the workplace ground in this reading. -/
structure Job (Purpose Place : Type) where
  target : Target
  purpose : Purpose
  place : Place

variable {P L : Type}

/-- s 11(2): the job is a "security assignment", so s 11(1) demands prior written approval. -/
def NeedsApproval (j : Job P L) : Prop :=
  j.target.listedIndividual = true ∨ j.target.worksInGovBuilding = true

/-- s 11(5): the defence concerns only an individual mentioned in s 11(2)(b). -/
def WrittenDefence (j : Job P L) (provedUnaware provedCouldNotReasonablyKnow : Bool) : Prop :=
  j.target.listedIndividual = true ∧ provedUnaware = true ∧ provedCouldNotReasonablyKnow = true

/-- For any purpose and place, an unlisted worker triggers approval without the s 11(5) defence. -/
theorem ordinary_worker_approval_and_no_defence (p : P) (l : L) (u r : Bool) :
    NeedsApproval ⟨⟨false, true⟩, p, l⟩ ∧ ¬ WrittenDefence ⟨⟨false, true⟩, p, l⟩ u r := by
  simp [NeedsApproval, WrittenDefence]

/-- For a listed target, the agency must prove both elements of s 11(5). -/
theorem listed_individual_has_the_defence (w : Bool) (p : P) (l : L) (u r : Bool) :
    NeedsApproval ⟨⟨true, w⟩, p, l⟩ ∧
    (WrittenDefence ⟨⟨true, w⟩, p, l⟩ u r ↔ u = true ∧ r = true) := by
  simp [NeedsApproval, WrittenDefence]

/-- Two cashiers, same divorce job, both watched at a restaurant: only the workplace differs. -/
theorem two_cashiers :
    ¬ NeedsApproval ⟨⟨false, false⟩, "divorce", "restaurant"⟩ ∧
    NeedsApproval ⟨⟨false, true⟩, "divorce", "restaurant"⟩ := by
  simp [NeedsApproval]

#print axioms ordinary_worker_approval_and_no_defence
#print axioms listed_individual_has_the_defence
#print axioms two_cashiers
end B07_05
