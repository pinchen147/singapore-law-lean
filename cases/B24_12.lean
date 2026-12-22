/-!
# One ignored railway safety notice fits two offences with maximum fines ten times apart

Provisions: Cross-Border Railways Act 2018, ss 51(1) to (4) and 53(3)(a).

Assumptions
* A requirement in a s 51 notice is "a requirement under section 51".
* The railway has opened, and the notice comes from the LTA or the independent safety auditor.
-/
namespace B24_12

/-- Who gave the notice under s 51. -/
inductive Giver where
  | lta | auditor
deriving DecidableEq

structure Facts where
  giver : Giver
  complied : Bool
  reasonableExcuse : Bool

/-- s 51(4): failing, without reasonable excuse, to comply with a s 51 notice from either giver. -/
def offence51 (f : Facts) : Prop := f.complied = false ∧ f.reasonableExcuse = false

/-- s 53(3)(a): failing, without reasonable excuse, to comply with a s 51 requirement made by the
auditor (requirements made by a rail safety inspector are left out here). -/
def offence53 (f : Facts) : Prop :=
  f.giver = .auditor ∧ f.complied = false ∧ f.reasonableExcuse = false

structure Max where
  fine : Nat
  jailMonths : Nat

def max51 : Max := ⟨50000, 24⟩
def max53 : Max := ⟨5000, 6⟩

/-- For every notice from the auditor, the two offences are committed on exactly the same facts. -/
theorem same_facts (f : Facts) (h : f.giver = .auditor) : offence51 f ↔ offence53 f := by
  simp [offence51, offence53, h]

/-- So, for the auditor's notices, s 53(3)(a) catches nobody whom s 51(4) does not already catch. -/
theorem second_offence_redundant (f : Facts) (h : offence53 f) : offence51 f := h.2

/-- Ten times the fine and four times the jail. -/
theorem maxima_apart :
    max51.fine = 10 * max53.fine ∧ max51.jailMonths = 4 * max53.jailMonths := by decide

#print axioms same_facts
#print axioms second_offence_redundant
#print axioms maxima_apart
end B24_12
