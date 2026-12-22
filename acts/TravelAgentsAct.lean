import Law
import Tables.TravelAgentsAct
import Tables.SingaporeTourismBoardAct
import Tables.CriminalProcedureCode
import Tables.PenalCode
import Tables.LimitedLiabilityPartnershipsAct
/-! Travel Agents Act 1975. 2020 Revised Edition. 80 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.TravelAgentsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2 | 28(1)(g)(ii) | 28(1)(g)(ii)
2 | 7 | 7
2(d) | 4(1) | 4(1)
3(2) | (1) | 3(1)
4(1) | (2) | 4(2)
4(1) | (3) | 4(3)
4(2) | (1) | 4(1)
4(3)(a) | (1)(a) | 4(1)(a)
4(3)(b) | (1)(a) | 4(1)(a)
4(3)(b) | (c) | 4(1)(c)
4(3)(c) | (1)(b) | 4(1)(b)
4(3)(d) | (1)(d) | 4(1)(d)
6(2) | (1) | 6(1)
7(2) | (1) | 7(1)
7(5) | (3)(e) | 7(3)(e)
7(6)(a) | (3)(d) | 7(3)(d)
7(6)(b) | (3)(e) | 7(3)(e)
7(6)(b)(ii) | (3)(e) | 7(3)(e)
7A(2) | 4(1) | 4(1)
7A(4) | (3) | 7A(3)
7A(5) | 11 | 11
7A(5) | (3) | 7A(3)
9(2) | (3) | 9(3)
9(2) | (1)(c) | 9(1)(c)
9(3) | (2) | 9(2)
9(4) | (5) | 9(5)
9(4) | (1) | 9(1)
9(4) | (2) | 9(2)
9(5) | (4) | 9(4)
9(6)(a) | 11 | 11
9(6)(b)(ii) | 11 | 11
9(6)(b)(iii) | 11 | 11
9(7) | (6) | 9(6)
9(8) | (1)(d) | 9(1)(d)
9(9)(a) | (1)(c) | 9(1)(c)
9(9)(b) | (1)(d) | 9(1)(d)
9(9)(b)(ii) | (1)(d) | 9(1)(d)
9(10) | (7) | 9(7)
10(1) | 9(4) | 9(4)
10(2) | (1) | 10(1)
10(2)(a) | (1)(a) | 10(1)(a)
10(2)(b) | (1)(b) | 10(1)(b)
10(3) | (2) | 10(2)
10(4) | 9(4) | 9(4)
10(4)(a) | (b) | 10(4)(b)
10(4)(b) | 9(1) | 9(1)
10(4)(b) | (a) | 10(4)(a)
10(4)(b)(i) | 9(6) | 9(6)
10(5) | 9(4) | 9(4)
11(2) | (1) | 11(1)
11(5) | (2) | 11(2)
11(5) | (4) | 11(4)
11(8) | (6) | 11(6)
11(9) | (1) | 11(1)
11(10) | (1) | 11(1)
11(10) | (9) | 11(9)
11(10) | (9) | 11(9)
11(11)(a) | 7(2) | 7(2)
11(11)(b) | 7A(3) | 7A(3)
11(11)(c) | 9(1) | 9(1)
11(11)(d) | 9(2) | 9(2)
12(a) | 9(4) | 9(4)
12(b) | 9(1) | 9(1)
12(b) | (2) | 9(2)
16(2) | (1) | 16(1)
18(2)(e) | (a) | 18(2)(a)
18(2)(e) | (d) | 18(2)(d)
20(3) | (2) | 20(2)
20(5) | (2) | 20(2)
20A(3) | (2) | 20A(2)
20A(5) | (2) | 20A(2)
21(2) | (1) | 21(1)
25 | 14 | 14"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Singapore Tourism Board Act 1963. -/
noncomputable def toSingaporeTourismBoardAct : Tree Ref := refs% "
2 | 3 | 3"

theorem toSingaporeTourismBoardAct_checked : Checked provisions SingaporeTourismBoardAct.provisions toSingaporeTourismBoardAct .nil :=
  checked SingaporeTourismBoardAct.sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
17 | 18(1) | 18(1)"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
20(4)(a) | 5 | Chap5
20(4)(a) | 5A | Chap5A
20A(4)(a) | 5 | Chap5
20A(4)(a) | 5A | Chap5A"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
20(6) | 2(1) | 2(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

def counts : Counts := ⟨323, 80, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toSingaporeTourismBoardAct.size + toCriminalProcedureCode.size + toPenalCode.size + toLimitedLiabilityPartnershipsAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toSingaporeTourismBoardAct_checked
#print axioms toCriminalProcedureCode_checked
#print axioms toPenalCode_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked

end Law.TravelAgentsAct
