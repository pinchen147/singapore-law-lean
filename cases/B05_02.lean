/-!
Over $10,000, a company's scheming Medisave lie is capped lower than its plain lie.
Provisions: Central Provident Fund Act 1953, s 58B(2), (3); the same figures are in the MediShield Life
Scheme Act 2015, s 19(2), (3) and the CareShield Life and Long-Term Care Act 2019, s 48(2), (3).
Interpretation Act 1965, s 41: a stated penalty is a maximum, so only maximums are compared.
Assumptions: whole dollars; sentenced under subsection (2) or (3), not both; same relevant amount.
-/
namespace B05_02

inductive Offender where
  | individual | company

/-- Subsection (2): knowing falsehood. A penalty of up to 1 or 5 times the relevant amount. -/
def basicPenalty : Offender → Nat → Nat
  | .individual, r => r
  | .company, r => 5 * r

/-- Subsection (3): the same falsehood plus intention to get what would be refused.
Largest penalty multiple only. -/
def schemingMultiple : Offender → Nat → Nat
  | .individual, r => 2 * r
  | .company, r => 4 * r

/-- Subsection (3): the largest fine that can be added. -/
def schemingFineMax : Offender → Nat
  | .individual => 5000
  | .company => 10000

/-- The most money a court can take under subsection (3). -/
def schemingMax (o : Offender) (r : Nat) : Nat := schemingMultiple o r + schemingFineMax o

/-- For a company the worse offence has the lower maximum exactly above $10,000. -/
theorem company_scheming_cheaper_iff (r : Nat) :
    schemingMax .company r < basicPenalty .company r ↔ 10000 < r := by
  simp only [schemingMax, schemingMultiple, schemingFineMax, basicPenalty]; omega

/-- From $10,000 up, the intention to cheat lowers a company's maximum by exactly r - 10,000. -/
theorem company_gap (r : Nat) (hr : 10000 ≤ r) :
    basicPenalty .company r - schemingMax .company r = r - 10000 := by
  simp only [schemingMax, schemingMultiple, schemingFineMax, basicPenalty]; omega

/-- For a person the order is right: the scheming lie always has the higher maximum. -/
theorem individual_order_is_right (r : Nat) :
    basicPenalty .individual r < schemingMax .individual r := by
  simp only [schemingMax, schemingMultiple, schemingFineMax, basicPenalty]; omega

/-- $50,000: up to $250,000 for the lesser offence, up to $210,000 for the worse one. -/
theorem example_50000 :
    basicPenalty .company 50000 = 250000 ∧ schemingMax .company 50000 = 210000 := by decide

#print axioms company_scheming_cheaper_iff
#print axioms company_gap
#print axioms individual_order_is_right
#print axioms example_50000
end B05_02
