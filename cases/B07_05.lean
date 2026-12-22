/-!
# As written, a private eye needs approval to trail anyone working in a government building

Provisions: Private Security Industry Act 2007, s 11(1), (2)(b), (2)(c)(iii), (5).

Assumptions: a private investigation agency accepts the job for reward; no exemption applies; the words
"any person residing or working therein" are read plainly, with no link to the building required. Only the
listed grounds (b) and (c)(iii) are modelled.
-/
namespace B07_05

/-- Where and why the person is watched. The Act does not mention either, so neither affects the result. -/
inductive Purpose | divorce | insurance | spying
inductive Place | atWork | atHome | atRestaurant

/-- The person to be watched. -/
structure Target where
  listedIndividual : Bool       -- s 11(2)(b): political figure, diplomat, or household family member
  worksInGovBuilding : Bool     -- s 11(2)(c)(iii): resides or works in a building the Government owns or occupies

structure Job where
  target : Target
  purpose : Purpose
  place : Place

/-- s 11(2): the job is a "security assignment", so s 11(1) demands prior written approval. -/
def NeedsApproval (j : Job) : Prop :=
  j.target.listedIndividual = true ∨ j.target.worksInGovBuilding = true

/-- s 11(5): the defence concerns only an individual mentioned in s 11(2)(b). -/
def WrittenDefence (j : Job) (couldHaveKnown : Bool) : Prop :=
  j.target.listedIndividual = true ∧ couldHaveKnown = false

/-- An ordinary person who works in a government building: approval is needed whatever the purpose and
place, and the written defence is never open, even to an agency that could not have known. -/
theorem ordinary_worker_approval_and_no_defence (p : Purpose) (l : Place) (couldHaveKnown : Bool) :
    NeedsApproval ⟨⟨false, true⟩, p, l⟩ ∧ ¬ WrittenDefence ⟨⟨false, true⟩, p, l⟩ couldHaveKnown := by
  simp [NeedsApproval, WrittenDefence]

/-- The same agency with the same honest ignorance has the defence for a listed individual. -/
theorem listed_individual_has_the_defence (w : Bool) (p : Purpose) (l : Place) :
    NeedsApproval ⟨⟨true, w⟩, p, l⟩ ∧ WrittenDefence ⟨⟨true, w⟩, p, l⟩ false := by
  simp [NeedsApproval, WrittenDefence]

/-- Two cashiers, same divorce job, both watched at a restaurant: only the workplace differs. -/
theorem two_cashiers :
    ¬ NeedsApproval ⟨⟨false, false⟩, .divorce, .atRestaurant⟩ ∧
    NeedsApproval ⟨⟨false, true⟩, .divorce, .atRestaurant⟩ := by
  simp [NeedsApproval]

#print axioms ordinary_worker_approval_and_no_defence
#print axioms listed_individual_has_the_defence
#print axioms two_cashiers
end B07_05
