import Law
import Tables.NationalHeritageBoardAct
import Tables.PublicSectorGovernanceAct
import Tables.InterpretationAct
import Tables.IncomeTaxAct
import Tables.PreservationOfMonumentsAct
/-! National Heritage Board Act 1993. 2020 Revised Edition. 43 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.NationalHeritageBoardAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 5(2) | 5(2)
Sch:2 | 5 | Sch:5
Sch:2 | 6 | Sch:6
2 | 3 | 3
2 | 35 | 35
5(2) | The Schedule | Sch
7(2) | (1) | 7(1)
11(2) | (1) | 11(1)
11(3) | (1) | 11(1)
11(3) | 37 | 37
12 | 11 | 11
12 | 37 | 37
13(2) | (1)(a) | 13(1)(a)
13(3) | (1) | 13(1)
13(4) | (1) | 13(1)
13(4) | (3) | 13(3)
14(1) | (2) | 14(2)
15(5) | (4) | 15(4)
16(1) | (2) | 16(2)
16(2)(b) | (a) | 16(2)(a)
16(3) | (1) | 16(1)
31(1)(a) | 37 | 37
35(4) | 31(3) | 31(3)
35(4) | (4) | 31(4)
37(3) | (1) | 37(1)
38 | 37(1) | 37(1)
40(2) | (1) | 40(1)
41(1) | 40 | 40
41(3) | 40 | 40
41(4) | 40 | 40
42 | 40 | 40
43(1) | 40 | 40
44 | 40 | 40
46(2) | (1) | 46(1)
46(3) | (1) | 46(1)
46(5) | (4) | 46(4)
47A(2) | (1) | 47A(1)
49(2) | (1) | 49(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Public Sector (Governance) Act 2018. -/
noncomputable def toPublicSectorGovernanceAct : Tree Ref := refs% "
10(1) | 5 | 5"

theorem toPublicSectorGovernanceAct_checked : Checked provisions PublicSectorGovernanceAct.provisions toPublicSectorGovernanceAct .nil :=
  checked PublicSectorGovernanceAct.sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
31(3) | 33A | 33A"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

/-- To Income Tax Act 1947. -/
noncomputable def toIncomeTaxAct : Tree Ref := refs% "
34(a) | First | Sch1
34(a) | 13(1)(e) | 13(1)(e)"

theorem toIncomeTaxAct_checked : Checked provisions IncomeTaxAct.provisions toIncomeTaxAct .nil :=
  checked IncomeTaxAct.sorted (by decide +kernel)

/-- To Preservation of Monuments Act 2009. -/
noncomputable def toPreservationOfMonumentsAct : Tree Ref := refs% "
46(10) | 2 | 2"

theorem toPreservationOfMonumentsAct_checked : Checked provisions PreservationOfMonumentsAct.provisions toPreservationOfMonumentsAct .nil :=
  checked PreservationOfMonumentsAct.sorted (by decide +kernel)

def counts : Counts := ⟨211, 43, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toPublicSectorGovernanceAct.size + toInterpretationAct.size + toIncomeTaxAct.size + toPreservationOfMonumentsAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toPublicSectorGovernanceAct_checked
#print axioms toInterpretationAct_checked
#print axioms toIncomeTaxAct_checked
#print axioms toPreservationOfMonumentsAct_checked

end Law.NationalHeritageBoardAct
