import Law
import Tables.NationalLibraryBoardAct
import Tables.NationalHeritageBoardAct
import Tables.PublicSectorGovernanceAct
import Tables.EmploymentAct
import Tables.InterpretationAct
/-! National Library Board Act 1995. 2020 Revised Edition. 51 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.NationalLibraryBoardAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 5(2) | 5(2)
2 | 3 | 3
2 | 34 | 34
2(c) | 2A | Part2A
5(2) | The Schedule | Sch
7(2) | (1) | 7(1)
7(2)(f) | 10 | 10
10(1)(a) | (b) | 10(1)(b)
10(2) | 47 | 47
11(2) | 47 | 47
17(1) | (4) | 17(4)
17(3) | (2) | 17(2)
18(1) | (2) | 18(2)
18(4) | 22 | 22
20(1) | 22 | 22
20(2) | (1) | 20(1)
21(2) | (1) | 21(1)
22(2) | (1) | 22(1)
23(1) | 24 | 24
23(2) | 24 | 24
24(1)(b) | (a) | 24(1)(a)
24(1)(b) | (b) | 24(1)(b)
24(2) | (1) | 24(1)
24(3) | (1) | 24(1)
24(4) | (1) | 24(1)
24(5) | (1) | 24(1)
24(5) | (2) | 24(2)
24(5) | (3) | 24(3)
24(6) | (1) | 24(1)
25(2) | (1) | 25(1)
25(4) | (1) | 25(1)
25(5) | (1) | 25(1)
25(6)(a) | (1) | 25(1)
25(7) | (6) | 25(6)
25(8) | (1) | 25(1)
25(10) | (1) | 25(1)
25(11) | (1) | 25(1)
36(3) | (1) | 36(1)
37 | 36(1) | 36(1)
39(2) | (1) | 39(1)
40(1) | 39 | 39
40(3) | 39 | 39
41 | 39 | 39
42(1) | 39 | 39
43 | 39 | 39
47(2) | (1) | 47(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To National Heritage Board Act 1993. -/
noncomputable def toNationalHeritageBoardAct : Tree Ref := refs% "
2(c) | 3 | 3
25(12) | 40 | 40"

theorem toNationalHeritageBoardAct_checked : Checked provisions NationalHeritageBoardAct.provisions toNationalHeritageBoardAct .nil :=
  checked NationalHeritageBoardAct.sorted (by decide +kernel)

/-- To Public Sector (Governance) Act 2018. -/
noncomputable def toPublicSectorGovernanceAct : Tree Ref := refs% "
13(1) | 5 | 5"

theorem toPublicSectorGovernanceAct_checked : Checked provisions PublicSectorGovernanceAct.provisions toPublicSectorGovernanceAct .nil :=
  checked PublicSectorGovernanceAct.sorted (by decide +kernel)

/-- To Employment Act 1968. -/
noncomputable def toEmploymentAct : Tree Ref := refs% "
25(9) | 18A | 18A"

theorem toEmploymentAct_checked : Checked provisions EmploymentAct.provisions toEmploymentAct .nil :=
  checked EmploymentAct.sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
30 | 33A | 33A"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

def counts : Counts := ⟨270, 51, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toNationalHeritageBoardAct.size + toPublicSectorGovernanceAct.size + toEmploymentAct.size + toInterpretationAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toNationalHeritageBoardAct_checked
#print axioms toPublicSectorGovernanceAct_checked
#print axioms toEmploymentAct_checked
#print axioms toInterpretationAct_checked

end Law.NationalLibraryBoardAct
