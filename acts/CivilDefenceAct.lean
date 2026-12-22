import Law
import Tables.CivilDefenceAct
import Tables.ConstitutionOfTheRepublicOfSingapore
import Tables.EnlistmentAct
import Tables.FinancialProcedureAct
import Tables.BuildingMaintenanceAndStrataManagementAct
import Tables.HousingAndDevelopmentAct
import Tables.PropertyTaxAct
import Tables.GovernmentProceedingsAct
/-! Civil Defence Act 1986. 2020 Revised Edition. 191 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.CivilDefenceAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(b) | 6 | 6
2(b) | 7 | Part7
2(b) | 101 | 101
2(b) | 5 | Part5
2(b) | 102 | 102
2(b) | 9A | 9A
4(2) | (1) | 4(1)
5(2) | (1) | 5(1)
5(3)(c) | 9A | 9A
9B(1) | 8 | 8
9B(2) | 8 | 8
9B(3) | (2) | 9B(2)
10A(2) | 113(1)(a) | 113(1)(a)
14(1)(b) | 7(1) | 7(1)
14(4) | (2) | 14(2)
14(5) | (3) | 14(3)
16 | 73 | 73
18(1) | 19 | 19
18(2) | 19 | 19
18(3) | (2) | 18(2)
18(3)(a) | 35(1) | 35(1)
18(3)(b) | 35(1) | 35(1)
18(4) | (1) | 18(1)
18(5) | (1) | 18(1)
18(5) | (4) | 18(4)
18(6) | (5) | 18(5)
19(1) | (2) | 19(2)
19(3) | (1) | 19(1)
27(2) | 26 | 26
58(2) | (1) | 58(1)
63(2) | 57(1)(b) | 57(1)(b)
63(2) | 64 | 64
63(3) | (2) | 63(2)
63(3) | (1) | 63(1)
63(7) | (5) | 63(5)
63(7) | (6) | 63(6)
63(8) | (5) | 63(5)
63(8) | (6) | 63(6)
63(9) | (8) | 63(8)
64(2) | (1) | 64(1)
64(2) | 63 | 63
64(2)(a) | (1) | 64(1)
64(2)(b) | 57 | 57
64(2)(b) | 58 | 58
64(2)(c) | 57(1)(b) | 57(1)(b)
64(3) | (1) | 64(1)
65(2) | (1) | 65(1)
66(1) | 58 | 58
66(1) | 57 | 57
66(2) | (1) | 66(1)
67 | 68 | 68
67(c) | (a) | 67(a)
67(c) | (b) | 67(b)
68 | 67 | 67
69(1) | 67 | 67
69(2) | (1) | 69(1)
73 | 16 | 16
75(3) | 76B | 76B
75(4) | (1) | 75(1)
75(6) | (5) | 75(5)
75(7) | (4) | 75(4)
76(2) | 17 | 17
76(2) | 18(1) | 18(1)
76(2) | 19(1) | 19(1)
76(2) | (3) | 19(3)
76(2) | 20 | 20
76(2) | 21 | 21
76(2) | 43 | 43
76(2) | 53 | 53
76(2) | 74 | 74
76(2) | 75(4) | 75(4)
76(2) | (5) | 75(5)
76(2) | (6) | 75(6)
76(2) | (7) | 75(7)
76(2) | 83 | 83
76(2) | 85 | 85
76(2) | 89(1)(b) | 89(1)(b)
76(2) | (c) | 89(1)(c)
76(2) | (d) | 89(1)(d)
76(2) | 91 | 91
76(2) | 97 | 97
76(2) | 115(2)(e) | 115(2)(e)
76(3)(b)(ii) | 76B | 76B
76A(2) | (1) | 76A(1)
76A(3) | (2) | 76A(2)
76A(4) | (2) | 76A(2)
76A(7) | (1) | 76A(1)
76A(8) | (4) | 76A(4)
76A(8) | (5) | 76A(5)
76A(8) | (6) | 76A(6)
76A(8) | (7) | 76A(7)
76B | 75(3) | 75(3)
76B | 76(3)(b) | 76(3)(b)
76B(a) | 76A(1) | 76A(1)
76B(b) | 76A | 76A
81(3) | (2) | 81(2)
81(6) | 75(4) | 75(4)
81(6) | (5) | 75(5)
84(1) | (2) | 84(2)
84(2) | (1) | 84(1)
85(2) | (1) | 85(1)
85(2)(e) | (b) | 85(2)(b)
87(2) | (1) | 87(1)
89(1) | (2) | 89(2)
89(1)(a)(iii) | 75 | 75
89(1)(b) | 75(4) | 75(4)
89(1)(c) | 75(5) | 75(5)
89(1)(e) | 92(3) | 92(3)
89(2) | (1) | 89(1)
91(a)(i) | 75(5) | 75(5)
92(5) | (1) | 92(1)
92(6) | (1) | 92(1)
95(7) | (6) | 95(6)
97 | 43 | 43
99(2) | (1) | 99(1)
101A(1) | 4(1)(c) | 4(1)(c)
101B(1) | 101A(1)(a) | 101A(1)(a)
101B(1) | (e) | 101A(1)(e)
101B(1) | (2) | 101A(2)
101C | 101B | 101B
102(2) | (1) | 102(1)
103(2) | (1)(a) | 103(1)(a)
103(3) | (1)(c) | 103(1)(c)
103(3) | (d) | 103(1)(d)
103A(1)(c) | (a) | 103A(1)(a)
103A(1)(c) | (b) | 103A(1)(b)
103A(1)(d) | (a) | 103A(1)(a)
103A(1)(d) | (b) | 103A(1)(b)
103A(1)(d) | (c) | 103A(1)(c)
103B(2) | (1) | 103B(1)
103B(3) | (1) | 103B(1)
103B(4) | (3) | 103B(3)
103B(5) | (1) | 103B(1)
103B(6) | (1) | 103B(1)
103C(2) | (1)(a) | 103C(1)(a)
103C(2) | (b) | 103C(1)(b)
103C(3) | (2) | 103C(2)
103C(4) | (1)(a) | 103C(1)(a)
103C(4) | (b) | 103C(1)(b)
103C(5) | (3) | 103C(3)
103C(6) | (1) | 103C(1)
103C(6) | (5) | 103C(5)
103C(7) | (1)(a) | 103C(1)(a)
103C(7) | (b) | 103C(1)(b)
105(3) | (1) | 105(1)
105A(1) | (3) | 105A(3)
105A(1) | (7) | 105A(7)
105A(2) | (1) | 105A(1)
105A(3) | (1) | 105A(1)
105A(4) | (1) | 105A(1)
105A(5) | (4) | 105A(4)
105A(5) | (3) | 105A(3)
105A(6) | (1) | 105A(1)
105A(6) | (4) | 105A(4)
105A(7) | (1) | 105A(1)
105B | 105D | 105D
105B | 105A | 105A
105C(1) | 105D | 105D
105C(1) | 105A | 105A
105C(2) | 105A | 105A
105D(2) | (1) | 105D(1)
105D(3) | (2) | 105D(2)
105D(4)(a) | 7 | Part7
106A(3) | (1)(a) | 106A(1)(a)
106A(3) | (2) | 106A(2)
106A(4)(b) | (3) | 106A(3)
106A(4)(c) | (3) | 106A(3)
106A(5) | (4) | 106A(4)
106A(5)(a)(ii) | (3) | 106A(3)
106A(5)(b)(i) | (3) | 106A(3)
106A(6) | (1) | 106A(1)
106A(6) | (2) | 106A(2)
106A(6) | (4) | 106A(4)
113(2) | (1) | 113(1)
115(2) | (1) | 115(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Constitution of the Republic of Singapore. -/
noncomputable def toConstitutionOfTheRepublicOfSingapore : Tree Ref := refs% "
2(b) | 150 | 150"

theorem toConstitutionOfTheRepublicOfSingapore_checked : Checked provisions ConstitutionOfTheRepublicOfSingapore.provisions toConstitutionOfTheRepublicOfSingapore .nil :=
  checked ConstitutionOfTheRepublicOfSingapore.sorted (by decide +kernel)

/-- To Enlistment Act 1970. -/
noncomputable def toEnlistmentAct : Tree Ref := refs% "
9(1) | 10 | 10
9A(2) | 14 | 14
9A(2) | 15 | 15
9A(2) | 21 | 21
9A(2) | 22 | 22
9A(2) | 23 | 23
9A(2) | 24 | 24
9A(2) | 25 | 25
9A(2) | 30 | 30"

theorem toEnlistmentAct_checked : Checked provisions EnlistmentAct.provisions toEnlistmentAct .nil :=
  checked EnlistmentAct.sorted (by decide +kernel)

/-- To Financial Procedure Act 1966. -/
noncomputable def toFinancialProcedureAct : Tree Ref := refs% "
91 | 19 | 19"

theorem toFinancialProcedureAct_checked : Checked provisions FinancialProcedureAct.provisions toFinancialProcedureAct .nil :=
  checked FinancialProcedureAct.sorted (by decide +kernel)

/-- To Building Maintenance and Strata Management Act 2004. -/
noncomputable def toBuildingMaintenanceAndStrataManagementAct : Tree Ref := refs% "
103A(1)(a)(iii) | 2(1) | 2(1)"

theorem toBuildingMaintenanceAndStrataManagementAct_checked : Checked provisions BuildingMaintenanceAndStrataManagementAct.provisions toBuildingMaintenanceAndStrataManagementAct .nil :=
  checked BuildingMaintenanceAndStrataManagementAct.sorted (by decide +kernel)

/-- To Housing and Development Act 1959. -/
noncomputable def toHousingAndDevelopmentAct : Tree Ref := refs% "
103A(1)(b)(i) | 2(1) | 2(1)"

theorem toHousingAndDevelopmentAct_checked : Checked provisions HousingAndDevelopmentAct.provisions toHousingAndDevelopmentAct .nil :=
  checked HousingAndDevelopmentAct.sorted (by decide +kernel)

/-- To Property Tax Act 1960. -/
noncomputable def toPropertyTaxAct : Tree Ref := refs% "
103A(1)(e) | 10 | 10"

theorem toPropertyTaxAct_checked : Checked provisions PropertyTaxAct.provisions toPropertyTaxAct .nil :=
  checked PropertyTaxAct.sorted (by decide +kernel)

/-- To Government Proceedings Act 1956. -/
noncomputable def toGovernmentProceedingsAct : Tree Ref := refs% "
114 | 14 | 14"

theorem toGovernmentProceedingsAct_checked : Checked provisions GovernmentProceedingsAct.provisions toGovernmentProceedingsAct .nil :=
  checked GovernmentProceedingsAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
2(b) | Third | subsidiary"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨743, 190, 0, 1, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toConstitutionOfTheRepublicOfSingapore.size + toEnlistmentAct.size + toFinancialProcedureAct.size + toBuildingMaintenanceAndStrataManagementAct.size + toHousingAndDevelopmentAct.size + toPropertyTaxAct.size + toGovernmentProceedingsAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toConstitutionOfTheRepublicOfSingapore_checked
#print axioms toEnlistmentAct_checked
#print axioms toFinancialProcedureAct_checked
#print axioms toBuildingMaintenanceAndStrataManagementAct_checked
#print axioms toHousingAndDevelopmentAct_checked
#print axioms toPropertyTaxAct_checked
#print axioms toGovernmentProceedingsAct_checked

end Law.CivilDefenceAct
