import Law
import Tables.RequisitionOfResourcesAct
import Tables.ConstitutionOfTheRepublicOfSingapore
import Tables.InfectiousDiseasesAct
import Tables.StateCourtsAct
import Tables.RoadTrafficAct
/-! Requisition of Resources Act 1985. 2020 Revised Edition. 105 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.RequisitionOfResourcesAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(1) | 3 | Part3
2(2) | 3 | Part3
3 | 30(2) | 30(2)
3 | 30(1) | 30(1)
3 | 4 | 4
8(2) | (1) | 8(1)
8(3) | (2) | 8(2)
8(3) | (1) | 8(1)
9(2) | (1) | 9(1)
12(3) | (2) | 12(2)
12(4) | (1) | 12(1)
12(4) | (2) | 12(2)
12(5) | (1) | 12(1)
12(9) | (8) | 12(8)
12(11) | (1) | 12(1)
12(11) | (2) | 12(2)
12(14) | (1) | 12(1)
13 | 12 | 12
15(2)(b) | (4) | 15(4)
15(3) | (2) | 15(2)
15(4) | (2) | 15(2)
15(6) | (1) | 15(1)
15(6) | (5) | 15(5)
16(2) | (1) | 16(1)
17(3) | (1) | 17(1)
17(3) | (2) | 17(2)
19(1)(d) | (a) | 19(1)(a)
19(1)(d) | (c) | 19(1)(c)
19(1)(e) | (b) | 19(1)(b)
19(2) | (1)(a) | 19(1)(a)
19(3) | (1)(b) | 19(1)(b)
19(4) | (1)(c) | 19(1)(c)
19(5) | (1)(c) | 19(1)(c)
20(3) | (2) | 20(2)
20(4) | (2) | 20(2)
20(4)(b) | (2) | 20(2)
20(5) | (4) | 20(4)
20(5) | (1) | 20(1)
20(6) | (4) | 20(4)
21(2) | (1)(a) | 21(1)(a)
21(4) | (1)(a) | 21(1)(a)
21(5) | (1)(a) | 21(1)(a)
21(6) | (1)(b) | 21(1)(b)
21(7) | (1)(c) | 21(1)(c)
21(9) | (8) | 21(8)
21(9) | (1)(a) | 21(1)(a)
21(9) | (b) | 21(1)(b)
22(2) | (1)(a) | 22(1)(a)
22(3) | (1)(a) | 22(1)(a)
22(4) | (1)(b) | 22(1)(b)
23(2) | (1) | 23(1)
23(3) | (2) | 23(2)
23(3) | (1) | 23(1)
23(4) | (2) | 23(2)
23(6) | (1) | 23(1)
23(7) | (5) | 23(5)
27(3) | (2)(a) | 27(2)(a)
27(4) | (2)(a) | 27(2)(a)
27(4) | (b) | 27(2)(b)
27(4) | (2)(c) | 27(2)(c)
27(5) | (2)(d) | 27(2)(d)
27(5)(b) | (a) | 27(5)(a)
28(4) | (2) | 28(2)
28(5) | (3) | 28(3)
28(5) | (4) | 28(4)
28(6) | 29(2) | 29(2)
28(6) | (3) | 28(3)
28(6) | (4) | 28(4)
28(6) | 29(2) | 29(2)
29(2) | (1) | 29(1)
29(2) | 28(3) | 28(3)
29(2) | (4) | 28(4)
29(2) | 28(5) | 28(5)
30(8) | (10) | 30(10)
34(2)(b) | (b) | 34(2)(b)
38(2) | 41 | 41
39(1) | (2) | 39(2)
39(1) | (3) | 39(3)
40(2) | 45 | 45
41(3) | (2) | 41(2)
41(3) | 12 | 12
41(3) | 16 | 16
41(3) | 17 | 17
41(4) | 12 | 12
41(4) | 16 | 16
41(4) | 17 | 17
41(4)(a) | (2)(b) | 41(2)(b)
41(4)(b) | (2)(d) | 41(2)(d)
41(4)(c) | (3)(a) | 41(3)(a)
41(4)(c) | (b) | 41(3)(b)
41(4)(d) | (2)(c) | 41(2)(c)
41(4)(d) | (3)(c) | 41(3)(c)
41(4)(d) | (3)(d) | 41(3)(d)
41(4)(e) | (3)(e) | 41(3)(e)
41(4)(e) | (f) | 41(3)(f)
41(7) | (4) | 41(4)
41(7) | (2) | 41(2)
41(7) | (3) | 41(3)
42(1) | 3 | Part3
43 | 17 | 17"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Constitution of the Republic of Singapore. -/
noncomputable def toConstitutionOfTheRepublicOfSingapore : Tree Ref := refs% "
3(c) | 150 | 150"

theorem toConstitutionOfTheRepublicOfSingapore_checked : Checked provisions ConstitutionOfTheRepublicOfSingapore.provisions toConstitutionOfTheRepublicOfSingapore .nil :=
  checked ConstitutionOfTheRepublicOfSingapore.sorted (by decide +kernel)

/-- To Infectious Diseases Act 1976. -/
noncomputable def toInfectiousDiseasesAct : Tree Ref := refs% "
3(c) | 17A(1) | 17A(1)"

theorem toInfectiousDiseasesAct_checked : Checked provisions InfectiousDiseasesAct.provisions toInfectiousDiseasesAct .nil :=
  checked InfectiousDiseasesAct.sorted (by decide +kernel)

/-- To State Courts Act 1970. -/
noncomputable def toStateCourtsAct : Tree Ref := refs% "
30(2) | 9(3) | 9(3)
30(2) | 9(1) | 9(1)"

theorem toStateCourtsAct_checked : Checked provisions StateCourtsAct.provisions toStateCourtsAct .nil :=
  checked StateCourtsAct.sorted (by decide +kernel)

/-- To Road Traffic Act 1961. -/
noncomputable def toRoadTrafficAct : Tree Ref := refs% "
42(1) | 35 | 35"

theorem toRoadTrafficAct_checked : Checked provisions RoadTrafficAct.provisions toRoadTrafficAct .nil :=
  checked RoadTrafficAct.sorted (by decide +kernel)

def counts : Counts := ⟨334, 105, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toConstitutionOfTheRepublicOfSingapore.size + toInfectiousDiseasesAct.size + toStateCourtsAct.size + toRoadTrafficAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toConstitutionOfTheRepublicOfSingapore_checked
#print axioms toInfectiousDiseasesAct_checked
#print axioms toStateCourtsAct_checked
#print axioms toRoadTrafficAct_checked

end Law.RequisitionOfResourcesAct
