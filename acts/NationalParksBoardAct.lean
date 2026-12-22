import Law
import Tables.NationalParksBoardAct
import Tables.PublicSectorGovernanceAct
import Tables.FinancialProcedureAct
import Tables.InterpretationAct
import Tables.EmploymentAct
/-! National Parks Board Act 1996. 2020 Revised Edition. 50 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.NationalParksBoardAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 5 | 5
Sch1:9(b) | 11 | Sch1:11
Sch2 | 7 | 7
Sch3 | 21 | 21
Sch3:1 | 21 | 21
Sch3:3 | 21 | 21
Sch3:5 | 21 | 21
2(e) | 3 | 3
2(c) | 10(2) | 10(2)
2(f) | (b) | 2(b)
2(f) | (c) | 2(c)
2(f) | (d) | 2(d)
2(f) | (e) | 2(e)
5 | First | Sch1
6(1)(r) | (m) | 6(1)(m)
6(2) | (1) | 6(1)
7(1) | Second | Sch2
10(1)(c) | 9 | 9
10(2) | (1) | 10(1)
10(2)(a) | (1)(a) | 10(1)(a)
10(2)(a) | (b) | 10(1)(b)
10(2)(a) | (c) | 10(1)(c)
10(2)(b) | (1)(d) | 10(1)(d)
10(2)(b) | (e) | 10(1)(e)
10(3) | (1) | 10(1)
10(3) | (2) | 10(2)
18(3) | (2) | 18(2)
20(2) | (1) | 20(1)
21(2) | Third | Sch3
22 | 20 | 20
22 | 21 | 21
24(2) | (1) | 24(1)
24(3)(a) | (1) | 24(1)
24(3)(b) | (1) | 24(1)
26(1) | 25 | 25
26(7) | 25(6) | 25(6)
27(a) | 24 | 24
28(1)(a) | 24 | 24
28(1)(a) | 27 | 27
28(1)(b) | 24 | 24
28(1)(b) | 27 | 27
28(2) | (1) | 28(1)
32(2) | (1) | 32(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Public Sector (Governance) Act 2018. -/
noncomputable def toPublicSectorGovernanceAct : Tree Ref := refs% "
8(1) | 5 | 5
13 | 20 | 20
13 | 21 | 21"

theorem toPublicSectorGovernanceAct_checked : Checked provisions PublicSectorGovernanceAct.provisions toPublicSectorGovernanceAct .nil :=
  checked PublicSectorGovernanceAct.sorted (by decide +kernel)

/-- To Financial Procedure Act 1966. -/
noncomputable def toFinancialProcedureAct : Tree Ref := refs% "
13(b)(ii) | 20 | 20"

theorem toFinancialProcedureAct_checked : Checked provisions FinancialProcedureAct.provisions toFinancialProcedureAct .nil :=
  checked FinancialProcedureAct.sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
17 | 33A | 33A"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

/-- To Employment Act 1968. -/
noncomputable def toEmploymentAct : Tree Ref := refs% "
25(5) | 18A | 18A"

theorem toEmploymentAct_checked : Checked provisions EmploymentAct.provisions toEmploymentAct .nil :=
  checked EmploymentAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
23 | 3 | notHeld"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨283, 49, 0, 1, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toPublicSectorGovernanceAct.size + toFinancialProcedureAct.size + toInterpretationAct.size + toEmploymentAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toPublicSectorGovernanceAct_checked
#print axioms toFinancialProcedureAct_checked
#print axioms toInterpretationAct_checked
#print axioms toEmploymentAct_checked

end Law.NationalParksBoardAct
