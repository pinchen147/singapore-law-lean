/-!
# On its words, revoking a dead insolvency practitioner's licence requires written notice to the dead

Provision: Insolvency, Restructuring and Dissolution Act 2018, s 56(1)(l), (3), (4), (5), (6) and (9).

Assumptions: "the licensee" means the person who held the licence, not the estate; the officer uses the
death ground instead of letting the licence run out.
-/
namespace B11_13

/-- The steps s 56 attaches to a revocation, by subsection number:
3 = written notice to the licensee of the intention, the ground and the date;
4 = chance to be heard; 5 = notice of the order; 6 = the order waits 14 days. -/
def steps : List Nat := [3, 4, 5, 6]

/-- The grounds in s 56(1)(a) to (l); only the last matters here. -/
inductive Ground | death | other

/-- s 56(9): the steps switched off when the ground is that the licensee has died. -/
def switchedOff : Ground → List Nat
  | .death => [4, 5, 6]
  | .other => []

/-- The steps that still have to be taken. -/
def required (g : Ground) : List Nat := steps.filter (fun s => !(switchedOff g).contains s)

/-- For a dead licensee exactly one step survives: writing to the licensee. -/
theorem only_the_letter_survives (s : Nat) : s ∈ required .death ↔ s = 3 := by
  have : required .death = [3] := by decide
  simp [this]

/-- For every other ground all four steps apply. -/
theorem others_get_all : required .other = [3, 4, 5, 6] := by decide

#print axioms only_the_letter_survives
#print axioms others_get_all

end B11_13
