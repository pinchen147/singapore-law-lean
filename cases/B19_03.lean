/-!
# Proving your money came from robbery is not enough to rebut a drug-money presumption

Provisions: Corruption, Drug Trafficking and Other Serious Crimes (Confiscation of Benefits)
Act 1992, ss 6(6), 6(8), 7(6), 7(8).

Assumptions: the presumption has arisen; the evidence is accepted as true; "merely" is read to mean
that something beyond proof of the other crime is needed; robbery is a listed serious offence.
-/
namespace B19_03

/-- What one piece of accepted evidence shows about where the property came from. -/
inductive Source where
  | drugs | otherCrime | lawful
  deriving DecidableEq

/-- The two confiscation regimes: s 6 (drug dealing) and s 7 (criminal conduct). -/
inductive Regime where
  | s6 | s7
  deriving DecidableEq

/-- Evidence that points away from the presumed source. -/
def contrary : Regime → Source → Bool
  | .s6, s => s != .drugs
  | .s7, s => s != .otherCrime

/-- s 6(8) and s 7(8): proof of this source is not enough by itself. -/
def notEnough : Regime → Source → Bool
  | .s6, s => s == .otherCrime
  | .s7, s => s == .drugs

/-- The evidence contains something that can rebut the presumption. -/
def canRebut (r : Regime) (ev : List Source) : Bool :=
  ev.any fun s => contrary r s && !notEnough r s

/-- The ordinary rule, if subsection (8) were not there. -/
def canRebutPlain (r : Regime) (ev : List Source) : Bool := ev.any (contrary r)

/-- Dollars still open to be treated as benefits. -/
def exposed (r : Regime) (ev : List Source) (amount : Nat) : Nat :=
  if canRebut r ev then 0 else amount

theorem crime_proof_never_enough (r : Regime) (ev : List Source) (amount : Nat)
    (h : Source.lawful ∉ ev) : exposed r ev amount = amount := by
  have : canRebut r ev = false := by
    simp only [canRebut, List.any_eq_false]
    intro s hs
    cases s
    · cases r <;> decide
    · cases r <;> decide
    · exact absurd hs h
  simp [exposed, this]

theorem subsection_8_makes_the_difference :
    canRebutPlain .s6 [.otherCrime] = true ∧ canRebut .s6 [.otherCrime] = false ∧
    canRebutPlain .s7 [.drugs] = true ∧ canRebut .s7 [.drugs] = false := by decide

theorem example_robbery_money :
    exposed .s6 [.otherCrime] 100000 = 100000 ∧ exposed .s7 [.drugs] 100000 = 100000 ∧
    exposed .s6 [.lawful] 100000 = 0 := by decide

#print axioms crime_proof_never_enough
#print axioms subsection_8_makes_the_difference
#print axioms example_robbery_money
end B19_03
