import Law
import Tables.AsianInfrastructureInvestmentBankAct
/-! Asian Infrastructure Investment Bank Act 2015. 2020 Revised Edition. 22 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.AsianInfrastructureInvestmentBankAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 7(1) | 7(1)
Sch | (3) | 7(3)
Sch:Art46(2) | 1 | Sch:Art46(1)
Sch:Art52 | 52 | Sch:Art52
4(1) | (2) | 4(2)
7(1) | the Schedule | Sch
7(2) | 51 | Sch:Art51
7(3) | the Schedule | Sch
7(3) | the Schedule | Sch"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
4(1)(a) | 1 | treaty
4(1)(a) | 5 | treaty
4(1)(b) | 3 | treaty
4(1)(b) | 5 | treaty
4(1)(c) | 4 | treaty
4(1)(c) | 5 | treaty
5(1)(a) | 1 | treaty
5(1)(a) | 6 | treaty
5(1)(b) | 3 | treaty
5(1)(b) | 6 | treaty
5(1)(c) | 3 | treaty
5(1)(c) | 4 | treaty
5(1)(c) | 5 | treaty"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨65, 9, 0, 13, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.AsianInfrastructureInvestmentBankAct
