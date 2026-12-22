/-!
As written, selling one plucked hair risks ten years; selling your kidney risks one.
Provisions: Human Organ Transplant Act 1987, ss 2 and 13(1), (2); Human Biomedical Research Act 2015,
ss 2 and 32(1), (2), (6), and First Schedule.
Assumptions: the seller sells material from his or her own body for more than expenses; no Government
scheme or exemption order applies; a hair with its root is not itself an "organ"; maximum sentences only.
-/
namespace B15_01

/-- The facts about the material that the two Acts ask about. -/
structure Material where
  organ : Bool
  blood : Bool
  eggSpermEmbryo : Bool
  hasHumanCells : Bool
  hairCutWithoutRoot : Bool
  nailCutWithoutTissue : Bool
  naturallyExcreted : Bool
  identifiable : Bool
  substantiallyProcessed : Bool

/-- Transplant Act s 13(1) and (2): organs and blood. -/
def transplantAct (m : Material) : Bool := m.organ || m.blood

/-- Research Act, First Schedule, paras 1 to 4: what is not "human tissue". -/
def excluded (m : Material) : Bool :=
  m.hairCutWithoutRoot || m.nailCutWithoutTissue || m.naturallyExcreted ||
    (!m.identifiable && m.substantiallyProcessed)

/-- Research Act s 2: "human tissue" is material with human cells, less the First Schedule. -/
def humanTissue (m : Material) : Bool := m.hasHumanCells && !excluded m

/-- Research Act s 32(2), switched off by s 32(6) for organs, blood, eggs, sperm and embryos. -/
def researchAct (m : Material) : Bool :=
  humanTissue m && !(transplantAct m || m.eggSpermEmbryo)

/-- Maximum jail in months under these two Acts: 12 (s 13(2)) or 120 (s 32(2)). -/
def maxMonths (m : Material) : Nat :=
  if transplantAct m then 12 else if researchAct m then 120 else 0

/-- Maximum fine in dollars under these two Acts. -/
def maxFine (m : Material) : Nat :=
  if transplantAct m then 10000 else if researchAct m then 100000 else 0

/-- The heavier Act never reaches an organ, whatever else is true of it. -/
theorem organ_always_light (m : Material) (h : m.organ = true) :
    researchAct m = false ∧ maxMonths m = 12 ∧ maxFine m = 10000 := by
  simp [researchAct, maxMonths, maxFine, transplantAct, h]

/-- Selling any human tissue left to the research Act carries ten times what any organ carries. -/
theorem tissue_ten_times_any_organ (t o : Material) (ht : researchAct t = true)
    (ho : o.organ = true) :
    maxMonths t = 10 * maxMonths o ∧ maxFine t = 10 * maxFine o := by
  have hn : transplantAct t = false := by
    cases h : transplantAct t
    · rfl
    · simp [researchAct, h] at ht
  have hy : transplantAct o = true := by simp [transplantAct, ho]
  simp [maxMonths, maxFine, hn, hy, ht]

def kidney : Material := ⟨true, false, false, true, false, false, false, true, false⟩
def pluckedHair : Material := ⟨false, false, false, true, false, false, false, true, false⟩
def cutHair : Material := { pluckedHair with hairCutWithoutRoot := true }

/-- Kidney 12 months, plucked hair 120 months, the same hair cut above the root nothing. -/
theorem kidney_pluck_cut :
    maxMonths kidney = 12 ∧ maxMonths pluckedHair = 120 ∧ maxMonths cutHair = 0 := by decide

#print axioms organ_always_light
#print axioms tissue_ten_times_any_organ
#print axioms kidney_pluck_cut
end B15_01
