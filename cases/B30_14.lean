/-!
These sections had not started, as far as we could find, in December 2026; the model shows what they will do.
A private confidentiality clause excuses a suspected data centre operator, but not a licensed one.
Provisions: Digital Infrastructure Act 2026, s 34(3) and (4), s 47(3), s 18(3).
Assumptions: the clause is genuine, covers the information asked for, and has no exception for
regulators.
-/
namespace B30_14

/-- The three powers to demand information. -/
inductive Power | suspected | licensed | emergency
deriving DecidableEq

/-- Why the information is said to be protected. -/
inductive Shield | none | contract | law | legalPrivilege
deriving DecidableEq

/-- s 34(4): contract, law or privilege all excuse a suspected operator. s 47(3): law or privilege
excuses a licensee, but a contractual obligation does not. s 18(3): only legal privilege survives
an emergency certificate. -/
def excused : Power → Shield → Bool
  | _, .none => false
  | .suspected, _ => true
  | .licensed, .contract => false
  | .licensed, _ => true
  | .emergency, s => decide (s = .legalPrivilege)

/-- s 34(3): the offence needs a failure to comply without excuse and continued operation. -/
def silenceIsOffence (s : Shield) (keepsOperating : Bool) : Bool :=
  !excused .suspected s && keepsOperating

/-- A contract is an excuse under exactly one of the three powers: before anyone is licensed. -/
theorem contract_excuses_iff (p : Power) : excused p .contract = true ↔ p = .suspected := by
  cases p <;> simp [excused]

/-- Same silence, same building: an offence without the clause, none with it. -/
theorem clause_flips_result :
    silenceIsOffence .none true = true ∧ silenceIsOffence .contract true = false := by decide

#print axioms contract_excuses_iff
#print axioms clause_flips_result
end B30_14
