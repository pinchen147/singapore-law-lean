import Law
import Tables.RetirementAndReEmploymentAct
import Tables.EmploymentClaimsAct
import Tables.EmploymentAct
import Tables.StateCourtsAct
import Tables.IndustrialRelationsAct
/-! Retirement and Re-Employment Act 1993. 2020 Revised Edition. 123 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.RetirementAndReEmploymentAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(1) | 7C(2)(a) | 7C(2)(a)
2(1) | 7C(7) | 7C(7)
2(1) | 7(1) | 7(1)
2(1)(d) | 7C(1) | 7C(1)
2(1)(d) | 3 | 3
2(1)(d) | 4(1) | 4(1)
2(1)(d) | 7A(1) | 7A(1)
2(1)(d) | (3)(a)(i) | 7A(3)(a)(i)
2(1)(d) | 7A | 7A
2(1)(d) | 7C(1)(a) | 7C(1)(a)
2(1)(b)(ii) | 11B | 11B
4(3) | (2) | 4(2)
7(1) | 7A | 7A
7(2) | (1)(b)(ii) | 7(1)(b)(ii)
7(3) | (1)(b) | 7(1)(b)
7A(1) | 7C | 7C
7A(2)(a) | 7(1)(a) | 7(1)(a)
7A(3) | (2) | 7A(2)
7A(3)(a)(ii) | 7(1)(b) | 7(1)(b)
7A(3)(b) | (1) | 7A(1)
7A(3)(b)(ii) | (a) | 7A(3)(a)
7A(4) | (1) | 7A(1)
7A(4) | (3)(a)(i) | 7A(3)(a)(i)
7A(5) | (4) | 7A(4)
7A(7) | (6) | 7A(6)
7B(1) | (2) | 7B(2)
7B(1) | (3) | 7B(3)
7B(1) | 7A(4) | 7A(4)
7B(2) | 7A(4) | 7A(4)
7B(3) | 7A(4) | 7A(4)
7C(1) | 7A | 7A
7C(1) | 7A | 7A
7C(2) | (1)(b) | 7C(1)(b)
7C(2)(b) | 7A | 7A
7C(2)(b) | 7B(3) | 7B(3)
7C(2)(b) | (1) | 7C(1)
7C(2)(c) | (a) | 7C(2)(a)
7C(2)(c) | (b) | 7C(2)(b)
7C(3) | (1)(a) | 7C(1)(a)
7C(4) | (5) | 7C(5)
7C(6) | 7B | 7B
7C(7) | (1)(b) | 7C(1)(b)
7C(8) | 4 | Part4
7C(8) | 5 | Part5
8(3) | (2) | 8(2)
8(4) | (3) | 8(3)
8(6) | (3) | 8(3)
8(7) | (3) | 8(3)
8(8) | (3) | 8(3)
8(8) | (7) | 8(7)
8(10) | (9) | 8(9)
8A(1) | (4)(a) | 8A(4)(a)
8A(1) | (b) | 8A(4)(b)
8A(1) | 8B | 8B
8A(2) | 8B | 8B
8A(3) | (4)(c) | 8A(4)(c)
8A(3) | (d) | 8A(4)(d)
8A(4)(a) | 7(1) | 7(1)
8A(4)(b) | 7C(1) | 7C(1)
8A(4)(c) | 7A(1) | 7A(1)
8A(4)(c) | (3)(a)(i) | 7A(3)(a)(i)
8A(4)(d) | 7C(1)(a) | 7C(1)(a)
8A(5) | (1) | 8A(1)
8A(5) | (2) | 8A(2)
8B(1) | 8A(4)(a) | 8A(4)(a)
8B(1) | (b) | 8A(4)(b)
8B(1) | 8A(5) | 8A(5)
8B(2) | (1) | 8B(1)
8B(2) | 8A(5) | 8A(5)
8B(3) | (1) | 8B(1)
8B(3)(a) | 8C(1) | 8C(1)
8B(3)(a) | 8A(4)(d) | 8A(4)(d)
8B(4)(a) | 8C(1) | 8C(1)
8B(4)(a) | 8A(4)(d) | 8A(4)(d)
8B(4)(b) | (1) | 8B(1)
8B(5) | (1) | 8B(1)
8B(6) | (5) | 8B(5)
8B(7)(a) | (5) | 8B(5)
8B(7)(b) | 8A(4)(b) | 8A(4)(b)
8B(8) | (7) | 8B(7)
8B(9) | 8C(3) | 8C(3)
8B(9) | (7) | 8B(7)
8B(10) | (6) | 8B(6)
8B(12) | (6) | 8B(6)
8B(13) | (6) | 8B(6)
8B(14) | (6) | 8B(6)
8B(14) | (13) | 8B(13)
8B(16) | (15) | 8B(15)
8C(1) | 8A(4)(c) | 8A(4)(c)
8C(1) | (d) | 8A(4)(d)
8C(2) | 8A(4)(d) | 8A(4)(d)
8C(2)(a) | 8B(1) | 8B(1)
8C(3)(b) | (a) | 8C(3)(a)
9(1)(d) | (c) | 9(1)(c)
9A(3) | (2) | 9A(2)
11B | 3 | Part3
11B | 8A | 8A
11B | 8B | 8B
11B | 8C | 8C
12(2) | (1) | 12(1)
12(2)(d)(ii) | 7C(1)(b) | 7C(1)(b)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Employment Claims Act 2016. -/
noncomputable def toEmploymentClaimsAct : Tree Ref := refs% "
2(1) | 2(1) | 2(1)
2(1)(d) | 2(1) | 2(1)
8A(3) | 13 | 13
8A(3) | 3(1) | 3(1)
8A(3) | 2 | Part2
8B(7) | 3(1) | 3(1)
8B(7) | 2 | Part2
8B(7) | 13 | 13
8C(1) | 13 | 13"

theorem toEmploymentClaimsAct_checked : Checked provisions EmploymentClaimsAct.provisions toEmploymentClaimsAct .nil :=
  checked EmploymentClaimsAct.sorted (by decide +kernel)

/-- To Employment Act 1968. -/
noncomputable def toEmploymentAct : Tree Ref := refs% "
2(1) | 3(1) | 3(1)
2(1)(d) | 2(1) | 2(1)
7B(2)(a) | 88A(1) | 88A(1)
7B(2)(b) | 89(1) | 89(1)
7B(2)(b) | (2) | 89(2)
7C(6)(a) | 88A(1) | 88A(1)
7C(6)(b) | 89(1) | 89(1)
7C(6)(b) | (2) | 89(2)"

theorem toEmploymentAct_checked : Checked provisions EmploymentAct.provisions toEmploymentAct .nil :=
  checked EmploymentAct.sorted (by decide +kernel)

/-- To State Courts Act 1970. -/
noncomputable def toStateCourtsAct : Tree Ref := refs% "
2(1)(d) | 4 | 4"

theorem toStateCourtsAct_checked : Checked provisions StateCourtsAct.provisions toStateCourtsAct .nil :=
  checked StateCourtsAct.sorted (by decide +kernel)

/-- To Industrial Relations Act 1960. -/
noncomputable def toIndustrialRelationsAct : Tree Ref := refs% "
8B(3)(b) | 35(3) | 35(3)
8B(4) | 35(3) | 35(3)
8C(2)(b) | 35(3) | 35(3)
11B | 34 | 34"

theorem toIndustrialRelationsAct_checked : Checked provisions IndustrialRelationsAct.provisions toIndustrialRelationsAct .nil :=
  checked IndustrialRelationsAct.sorted (by decide +kernel)

def counts : Counts := ⟨193, 123, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toEmploymentClaimsAct.size + toEmploymentAct.size + toStateCourtsAct.size + toIndustrialRelationsAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toEmploymentClaimsAct_checked
#print axioms toEmploymentAct_checked
#print axioms toStateCourtsAct_checked
#print axioms toIndustrialRelationsAct_checked

end Law.RetirementAndReEmploymentAct
