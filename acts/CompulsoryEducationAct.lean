import Law
import Tables.CompulsoryEducationAct
import Tables.EducationAct
import Tables.SchoolBoardsIncorporationAct
/-! Compulsory Education Act 2000. 2020 Revised Edition. 10 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.CompulsoryEducationAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2 | 5 | 5
2(d) | 3(1) | 3(1)
3(2) | (1) | 3(1)
3(3)(b) | 4 | 4
4(1) | 3 | 3
5(4) | (5) | 5(5)
5(4) | (6) | 5(6)
7(1) | 3(2) | 3(2)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Education Act 1957. -/
noncomputable def toEducationAct : Tree Ref := refs% "
2 | 5 | 5"

theorem toEducationAct_checked : Checked provisions EducationAct.provisions toEducationAct .nil :=
  checked EducationAct.sorted (by decide +kernel)

/-- To School Boards (Incorporation) Act 1990. -/
noncomputable def toSchoolBoardsIncorporationAct : Tree Ref := refs% "
2(c) | 3(1) | 3(1)"

theorem toSchoolBoardsIncorporationAct_checked : Checked provisions SchoolBoardsIncorporationAct.provisions toSchoolBoardsIncorporationAct .nil :=
  checked SchoolBoardsIncorporationAct.sorted (by decide +kernel)

def counts : Counts := ⟨61, 10, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toEducationAct.size + toSchoolBoardsIncorporationAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toEducationAct_checked
#print axioms toSchoolBoardsIncorporationAct_checked

end Law.CompulsoryEducationAct
