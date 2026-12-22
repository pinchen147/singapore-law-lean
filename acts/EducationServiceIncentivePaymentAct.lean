import Law
import Tables.EducationServiceIncentivePaymentAct
import Tables.SchoolBoardsIncorporationAct
/-! Education Service Incentive Payment Act 2001. 2020 Revised Edition. 19 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.EducationServiceIncentivePaymentAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(b) | 3 | 3
2(b) | 11 | 11
3(1)(b) | (a) | 3(1)(a)
3(2) | (1) | 3(1)
3(3) | (1) | 3(1)
5 | 3 | 3
7(2) | (1) | 7(1)
8(1) | 3 | 3
8(2) | 3 | 3
9 | 3 | 3
11(3) | (1)(c) | 11(1)(c)
15(3) | 16 | 16
16(2) | (1) | 16(1)
16(6) | (5) | 16(5)
17(2) | (1) | 17(1)
17(2) | 11(1)(a) | 11(1)(a)
17(3) | (1) | 17(1)
17(3) | (2) | 17(2)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To School Boards (Incorporation) Act 1990. -/
noncomputable def toSchoolBoardsIncorporationAct : Tree Ref := refs% "
2(a) | 3(1) | 3(1)"

theorem toSchoolBoardsIncorporationAct_checked : Checked provisions SchoolBoardsIncorporationAct.provisions toSchoolBoardsIncorporationAct .nil :=
  checked SchoolBoardsIncorporationAct.sorted (by decide +kernel)

def counts : Counts := ⟨82, 19, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toSchoolBoardsIncorporationAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toSchoolBoardsIncorporationAct_checked

end Law.EducationServiceIncentivePaymentAct
