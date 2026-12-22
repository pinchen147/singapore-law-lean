/-!
# Until 2023 the Penal Code defined words for a fraud section it lacked

Provisions: Penal Code 1871, s 424A(1), (4), (5); Criminal Law Reform Act 2019, s 139 (section 424B, not started
until 28 July 2023).

Assumptions: the law is as it stood from 1 January 2020 to 27 July 2023; only sections 424A and 424B are modelled. Cheating and other offences may still cover the same acts.
-/
namespace R1_06

/-- A section number with the letters after it. -/
abbrev Sec := Nat × List Char

/-- Every section printed from 420 to 426 in the 2020 Revised Edition. -/
def printed : List Sec :=
  [(420, []), (420, ['A']), (421, []), (422, []), (423, []), (424, []), (424, ['A']), (425, []), (426, [])]

structure Conduct where
  /-- a false representation, a wrongful silence or an abuse of position, done fraudulently or dishonestly -/
  fraud : Bool
  /-- directly connected with a contract for the supply of goods or services, s 424A(4) -/
  tiedToSupplyContract : Bool

/-- s 424A(1) and (4). -/
def offence424A (c : Conduct) : Bool := c.fraud && !c.tiedToSupplyContract

/-- s 424B(1) and (4) as passed: the same fraud, unless s 424A already covers it. -/
def offence424B (c : Conduct) : Bool := c.fraud && !offence424A c

/-- Section 424B, cited by s 424A(5), is not printed. -/
theorem section_424B_absent : (424, ['B']) ∉ printed := by decide

/-- As designed, every fraud falls under exactly one of the two sections. -/
theorem pair_covers_every_fraud_once (c : Conduct) (h : c.fraud = true) :
    (offence424A c ^^ offence424B c) = true := by
  cases c with
  | mk f t => cases f <;> cases t <;> simp_all [offence424A, offence424B]

/-- What section 424B was to add is exactly the fraud tied to a supply contract. -/
theorem missing_part_is_contract_fraud (c : Conduct) :
    offence424B c = (c.fraud && c.tiedToSupplyContract) := by
  cases c with
  | mk f t => cases f <;> cases t <;> rfl

#print axioms section_424B_absent
#print axioms pair_covers_every_fraud_once
#print axioms missing_part_is_contract_fraud
end R1_06
