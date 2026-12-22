import Law
import Tables.MaintenanceOfParentsAct
import Tables.VulnerableAdultsAct
import Tables.StateCourtsAct
/-! Maintenance of Parents Act 1995. 2020 Revised Edition. 42 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.MaintenanceOfParentsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2 | 12(1) | 12(1)
2 | 13 | 13
3(3) | 12(5) | 12(5)
3(6) | (1) | 3(1)
3(7) | (3) | 3(3)
3(8) | (7) | 3(7)
3(9) | (7) | 3(7)
8(2)(d) | 3(2) | 3(2)
10(2) | (1) | 10(1)
11(2) | (1) | 11(1)
12(4) | (2) | 12(2)
12(5) | 3(3) | 3(3)
12(6) | (5) | 12(5)
12(6) | 3 | 3
12(7) | (5)(b) | 12(5)(b)
14(6) | (5) | 14(5)
14A(1) | (2) | 14A(2)
14A(2) | (1) | 14A(1)
14A(3) | (1) | 14A(1)
14A(3)(b) | (2) | 14A(2)
14A(3)(c)(i) | (2) | 14A(2)
15(2) | (1) | 15(1)
18(1) | 16 | 16
18(1) | 17 | 17
18(2) | 5(3) | 5(3)
18(5) | (2) | 18(2)
18(5)(a) | (2) | 18(2)
18(5)(b) | (2) | 18(2)
19(1) | (2) | 19(2)
19(1) | (3) | 19(3)
20(1) | (2) | 20(2)
20(2)(a) | 21 | 21
21(2) | (1) | 21(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Vulnerable Adults Act 2018. -/
noncomputable def toVulnerableAdultsAct : Tree Ref := refs% "
11(2)(a) | 14 | 14
11(2)(a) | 15 | 15
11(2)(b) | 1 | Part2Div1
11(2)(b) | 2 | Part2Div2
11(2)(b) | 2 | Part2
11(3) | 3(2) | 3(2)
11(3) | 2 | 2"

theorem toVulnerableAdultsAct_checked : Checked provisions VulnerableAdultsAct.provisions toVulnerableAdultsAct .nil :=
  checked VulnerableAdultsAct.sorted (by decide +kernel)

/-- To State Courts Act 1970. -/
noncomputable def toStateCourtsAct : Tree Ref := refs% "
13(3) | 9(3) | 9(3)
13(3) | 9(1) | 9(1)"

theorem toStateCourtsAct_checked : Checked provisions StateCourtsAct.provisions toStateCourtsAct .nil :=
  checked StateCourtsAct.sorted (by decide +kernel)

def counts : Counts := ⟨187, 42, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toVulnerableAdultsAct.size + toStateCourtsAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toVulnerableAdultsAct_checked
#print axioms toStateCourtsAct_checked

end Law.MaintenanceOfParentsAct
