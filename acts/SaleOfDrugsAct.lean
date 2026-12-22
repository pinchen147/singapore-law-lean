import Law
import Tables.SaleOfDrugsAct
import Tables.HealthSciencesAuthorityAct
/-! Sale of Drugs Act 1914. 2020 Revised Edition. 14 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.SaleOfDrugsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 4 | 4
Sch | 4(4) | 4(4)
Sch | 4(1)(b) | 4(1)(b)
Sch | 4(1)(c) | 4(1)(c)
Sch | 4(2) | 4(2)
4(4) | (1)(c) | 4(1)(c)
4(4) | the Schedule | Sch
7(4) | (2) | 7(2)
9(2) | (1) | 9(1)
20(1) | 10 | 10
22 | 7 | 7
24(1) | 22 | 22
26(5) | (4) | 26(4)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Health Sciences Authority Act 2001. -/
noncomputable def toHealthSciencesAuthorityAct : Tree Ref := refs% "
2 | 15 | 15"

theorem toHealthSciencesAuthorityAct_checked : Checked provisions HealthSciencesAuthorityAct.provisions toHealthSciencesAuthorityAct .nil :=
  checked HealthSciencesAuthorityAct.sorted (by decide +kernel)

def counts : Counts := ⟨117, 14, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toHealthSciencesAuthorityAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toHealthSciencesAuthorityAct_checked

end Law.SaleOfDrugsAct
