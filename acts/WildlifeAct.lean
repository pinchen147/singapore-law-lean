import Law
import Tables.WildlifeAct
import Tables.NationalParksBoardAct
import Tables.PublicSectorGovernanceAct
import Tables.FinancialProcedureAct
import Tables.PenalCode
/-! Wildlife Act 1965. 2020 Revised Edition. 85 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.WildlifeAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(c) | 4(2) | 4(2)
2(c) | 4(1) | 4(1)
4(4) | (3) | 4(3)
4(6) | (2)(d) | 4(2)(d)
5A(2) | (1) | 5A(1)
5A(3) | (1) | 5A(1)
5A(3) | (2) | 5A(2)
5B(2) | (1) | 5B(1)
5B(3) | (1) | 5B(1)
5B(3) | (2) | 5B(2)
5C(2) | (1) | 5C(1)
5C(3) | (1) | 5C(1)
5C(3) | (2) | 5C(2)
7(2) | (1) | 7(1)
7(3) | (1) | 7(1)
7(3) | (2) | 7(2)
8(2) | (1) | 8(1)
8(3) | (1) | 8(1)
8(3) | (2) | 8(2)
9(2) | (1) | 9(1)
9(3) | (1) | 9(1)
9(3) | (2) | 9(2)
10(2) | (1) | 10(1)
10(3) | (1) | 10(1)
10(4) | (3) | 10(3)
10A(2)(a) | (1) | 10A(1)
10A(5) | 5C(1) | 5C(1)
10A(5) | 7(1) | 7(1)
11A(2) | (1) | 11A(1)
11A(3) | (1) | 11A(1)
11A(4) | (3)(a) | 11A(3)(a)
11A(4) | (c) | 11A(3)(c)
11A(5) | (1)(b) | 11A(1)(b)
11B(2) | (4) | 11B(4)
11B(2) | (1) | 11B(1)
11C | 10A | 10A
11C | 11A | 11A
11C | 11B | 11B
12(4) | (1) | 12(1)
12A(2) | (1)(a) | 12A(1)(a)
12A(4) | (1)(b) | 12A(1)(b)
12B(2) | (1) | 12B(1)
12B(3) | (1) | 12B(1)
12B(4) | (1) | 12B(1)
12B(5) | (1) | 12B(1)
12B(5) | (3) | 12B(3)
12C(2) | (1)(a) | 12C(1)(a)
12C(3) | (1) | 12C(1)
12C(4) | (1)(a) | 12C(1)(a)
12C(5) | (1)(b) | 12C(1)(b)
12C(6)(a) | (1) | 12C(1)
12C(6)(b) | (1)(a) | 12C(1)(a)
12C(6)(c) | (2) | 12C(2)
12C(6)(c) | (4) | 12C(4)
12D(1) | 12C | 12C
12D(1) | (2) | 12D(2)
12D(2) | (1) | 12D(1)
12D(3) | (2) | 12D(2)
12D(4) | (1) | 12D(1)
12D(5) | (1) | 12D(1)
12E(1) | 12C | 12C
12E(1) | 12D | 12D
12E(2) | (1)(a) | 12E(1)(a)
12E(3) | (2) | 12E(2)
12E(3) | (1)(a) | 12E(1)(a)
12E(4) | (2) | 12E(2)
12F(2) | (1) | 12F(1)
12G(2) | (1) | 12G(1)
12H(4)(a) | 12I(2)(a) | 12I(2)(a)
12H(4)(b) | 12J(2)(a) | 12J(2)(a)
12I(3) | (2) | 12I(2)
12I(5) | (2) | 12I(2)
12J(3) | (2) | 12J(2)
12J(5) | (2) | 12J(2)
15(2) | (1) | 15(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To National Parks Board Act 1996. -/
noncomputable def toNationalParksBoardAct : Tree Ref := refs% "
2(c) | 3 | 3"

theorem toNationalParksBoardAct_checked : Checked provisions NationalParksBoardAct.provisions toNationalParksBoardAct .nil :=
  checked NationalParksBoardAct.sorted (by decide +kernel)

/-- To Public Sector (Governance) Act 2018. -/
noncomputable def toPublicSectorGovernanceAct : Tree Ref := refs% "
4A | 20 | 20
4A | 21 | 21"

theorem toPublicSectorGovernanceAct_checked : Checked provisions PublicSectorGovernanceAct.provisions toPublicSectorGovernanceAct .nil :=
  checked PublicSectorGovernanceAct.sorted (by decide +kernel)

/-- To Financial Procedure Act 1966. -/
noncomputable def toFinancialProcedureAct : Tree Ref := refs% "
4A(b) | 20 | 20"

theorem toFinancialProcedureAct_checked : Checked provisions FinancialProcedureAct.provisions toFinancialProcedureAct .nil :=
  checked FinancialProcedureAct.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
12H(3)(a) | 5 | Chap5
12H(3)(a) | 5A | Chap5A
12I(4)(a) | 5 | Chap5
12I(4)(a) | 5A | Chap5A
12J(4)(a) | 5 | Chap5
12J(4)(a) | 5A | Chap5A"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

def counts : Counts := ⟨324, 85, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toNationalParksBoardAct.size + toPublicSectorGovernanceAct.size + toFinancialProcedureAct.size + toPenalCode.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toNationalParksBoardAct_checked
#print axioms toPublicSectorGovernanceAct_checked
#print axioms toFinancialProcedureAct_checked
#print axioms toPenalCode_checked

end Law.WildlifeAct
