/-!
# Under one Act, signing a below-award wage can mean jail; paying one cannot

Provisions: Industrial Relations Act 1960, ss 51, 52(1)(a).

Assumptions: an award binds employer and employee and fixes the monthly wage, the only term compared; only the
Industrial Relations Act is applied. The Employment Act 1968, s 34 has its own offence for unpaid salary.
Whole dollars.
-/
namespace B25_08

structure Boss where
  award : Nat     -- monthly wage the award requires
  contract : Nat  -- monthly wage in the contract
  paid : Nat      -- monthly wage actually paid

/-- Section 51: making a contract on terms less favourable than the award. -/
def badContract (b : Boss) : Prop := b.contract < b.award
/-- Section 52(1): breach of a term of the award, here paying less than it requires. -/
def underpaid (b : Boss) : Prop := b.paid < b.award

instance (b : Boss) : Decidable (badContract b) := by unfold badContract; infer_instance
instance (b : Boss) : Decidable (underpaid b) := by unfold underpaid; infer_instance

structure Maximum where
  fine : Nat
  months : Nat

/-- Section 51: up to $5,000, 12 months, or both. -/
def section51 (b : Boss) : Maximum := if badContract b then ⟨5000, 12⟩ else ⟨0, 0⟩
/-- Section 52(1)(a): up to $5,000, no prison. -/
def section52 (b : Boss) : Maximum := if underpaid b then ⟨5000, 0⟩ else ⟨0, 0⟩

/-- Most months in prison the boss risks for either offence. -/
def maxPrison (b : Boss) : Nat := max (section51 b).months (section52 b).months

/-- Prison is possible exactly when the contract is below the award; what was paid never matters. -/
theorem prison_iff_bad_contract (b : Boss) : 0 < maxPrison b ↔ b.contract < b.award := by
  unfold maxPrison section51 section52 badContract; split <;> split <;> simp_all

/-- Someone who signs low but pays the full award risks prison; someone who signs properly and pays less,
even nothing, does not. -/
theorem paper_worse_than_pay (award low short : Nat) (h : low < award) (hs : short < award) :
    maxPrison ⟨award, low, award⟩ = 12 ∧ ¬ underpaid ⟨award, low, award⟩ ∧
    maxPrison ⟨award, award, short⟩ = 0 ∧ underpaid ⟨award, award, short⟩ := by
  simp [maxPrison, section51, section52, badContract, underpaid, h, hs]

/-- Award $2,000: signing for $1,800 and paying $2,000 risks 12 months; signing for $2,000 and paying $0 risks none. -/
theorem example_2000 : maxPrison ⟨2000, 1800, 2000⟩ = 12 ∧ maxPrison ⟨2000, 2000, 0⟩ = 0 := by decide

#print axioms prison_iff_bad_contract
#print axioms paper_worse_than_pay
#print axioms example_2000

end B25_08
