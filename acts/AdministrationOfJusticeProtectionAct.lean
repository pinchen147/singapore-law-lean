import Law
import Tables.AdministrationOfJusticeProtectionAct
import Tables.CriminalProcedureCode
import Tables.StateCourtsAct
import Tables.SmallClaimsTribunalsAct
import Tables.CoronersAct
import Tables.PenalCode
import Tables.LimitedLiabilityPartnershipsAct
import Tables.SupremeCourtOfJudicatureAct
/-! Administration of Justice (Protection) Act 2016. 2020 Revised Edition. 148 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.AdministrationOfJusticeProtectionAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 23 | 23
Sch | 26(2)(b) | 26(2)(b)
Sch | 34(1) | 34(1)
2(2)(b)(i) | (iii) | 2(2)(b)(iii)
2(2)(b)(i) | (iv) | 2(2)(b)(iv)
2(2)(b)(ii) | (iii) | 2(2)(b)(iii)
3(1)(e) | (1)(a) | 3(1)(a)
3(1)(e) | (1)(b)(i) | 3(1)(b)(i)
3(1)(e) | (ii) | 3(1)(b)(ii)
3(2) | (1)(a) | 3(1)(a)
3(3) | (1)(b) | 3(1)(b)
3(3) | (1)(b)(i) | 3(1)(b)(i)
3(3) | (ii) | 3(1)(b)(ii)
3(4) | (1)(b) | 3(1)(b)
3(4) | (4) | 3(4)
3(4) | (4) | 3(4)
3(5) | (4) | 3(4)
3(6) | (1)(c) | 3(1)(c)
3(6) | (d) | 3(1)(d)
4(2) | (1) | 4(1)
4(3) | (1) | 4(1)
4(4) | (5) | 4(5)
4(4) | (6) | 4(6)
4(4) | (7) | 4(7)
4(4) | (1) | 4(1)
4(4) | (2) | 4(2)
4(5) | (1) | 4(1)
4(5) | (2) | 4(2)
4(5)(a) | 22 | 22
4(6) | (4) | 4(4)
4(7) | (3) | 4(3)
5(1) | (4) | 5(4)
5(1)(c) | (a) | 5(1)(a)
5(2) | (1)(a) | 5(1)(a)
5(3) | (1)(a) | 5(1)(a)
6(3) | (2) | 6(2)
6(5) | (2) | 6(2)
7(3) | (2) | 7(2)
7(5) | (2) | 7(2)
9(c) | 12 | 12
10(4) | (3) | 10(3)
11(1) | (2) | 11(2)
11(1) | (5) | 11(5)
11(3) | (2) | 11(2)
11(4) | 4 | 4
11(5) | 3(1)(c) | 3(1)(c)
11(5) | (d) | 3(1)(d)
11(5) | (5) | 11(5)
11(5) | (5) | 11(5)
12(1)(a) | (b) | 12(1)(b)
12(2) | (1) | 12(1)
12(3) | (1) | 12(1)
12(4) | (3) | 12(3)
12(5) | (1) | 12(1)
13(1) | (7) | 13(7)
13(10) | (9) | 13(9)
13(11) | (9) | 13(9)
13(16) | (15) | 13(15)
14(1) | 3(1)(a) | 3(1)(a)
14(1) | (b) | 3(1)(b)
14(2) | 3(1)(a) | 3(1)(a)
14(2) | (b) | 3(1)(b)
14(3) | 3(1)(a) | 3(1)(a)
14(3) | (b) | 3(1)(b)
15(1) | 3(1)(a) | 3(1)(a)
15(1) | (b) | 3(1)(b)
15(2) | 3(1)(a) | 3(1)(a)
15(2) | (b) | 3(1)(b)
16(1) | 3(1)(a) | 3(1)(a)
17(1) | 3(1)(a) | 3(1)(a)
17(2) | (1) | 17(1)
17(3) | (1) | 17(1)
18(1) | 3(1)(a) | 3(1)(a)
18(1) | (b) | 3(1)(b)
18(2) | 3(1)(a) | 3(1)(a)
18(2) | (b) | 3(1)(b)
19 | 3(1)(a) | 3(1)(a)
19 | (b) | 3(1)(b)
20 | 3(1)(b) | 3(1)(b)
21 | 4(1) | 4(1)
21 | (2) | 4(2)
21 | (3) | 4(3)
22(1)(b) | (a) | 22(1)(a)
22(1)(b) | 3 | 3
22(1)(b) | 4(8) | 4(8)
22(2) | (1) | 22(1)
23(1) | 22 | 22
23(1) | 1 | Sch:Part1
23(1) | the Schedule | Sch
23(2) | 22 | 22
23(2) | 2 | Sch:Part2
23(2) | the Schedule | Sch
24 | 22 | 22
25(2) | (3) | 25(3)
25(4) | (1) | 25(1)
25(4) | (2) | 25(2)
26(2)(a) | 22 | 22
26(2)(b) | 23 | 23
26(2)(b) | 1 | Sch:Part1
26(2)(b) | the Schedule | Sch
26(2)(c) | 30 | 30
26(4) | 13(8) | 13(8)
26(4) | (9) | 13(9)
26(5) | 13(8) | 13(8)
26(5) | (9) | 13(9)
27(4) | 32 | 32
29 | 4 | Part4
30(1) | 3 | 3
30(1) | 4(8) | 4(8)
30(2) | 25 | 25
32(2) | (1) | 32(1)
34(1) | the Schedule | Sch
34(2) | (1) | 34(1)
34(3) | (1) | 34(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
Sch:1 | 6 | 6
Sch:1 | 4 | Part4
Sch:1 | 78(2) | 78(2)
Sch:4 | 81 | 81
Sch:4 | 83 | 83
Sch:4 | 112 | 112
Sch:4 | 113 | 113
Sch | 4 | Part4
Sch:2 | 7 | Part6Div7
Sch:2 | 6 | Part6
2(2)(b)(iv) | 397 | 397
24 | 258 | 258
24 | 259 | 259
25(3) | 5 | Part6Div5
25(3) | 6 | Part6
27(3) | 5 | Part6Div5
27(3) | 6 | Part6"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

/-- To State Courts Act 1970. -/
noncomputable def toStateCourtsAct : Tree Ref := refs% "
2(1)(d) | 4 | 4
2(1)(e) | 4 | 4
2(1)(e) | 4 | 4"

theorem toStateCourtsAct_checked : Checked provisions StateCourtsAct.provisions toStateCourtsAct .nil :=
  checked StateCourtsAct.sorted (by decide +kernel)

/-- To Small Claims Tribunals Act 1984. -/
noncomputable def toSmallClaimsTribunalsAct : Tree Ref := refs% "
2(1)(d) | 2(1) | 2(1)"

theorem toSmallClaimsTribunalsAct_checked : Checked provisions SmallClaimsTribunalsAct.provisions toSmallClaimsTribunalsAct .nil :=
  checked SmallClaimsTribunalsAct.sorted (by decide +kernel)

/-- To Coroners Act 2010. -/
noncomputable def toCoronersAct : Tree Ref := refs% "
2(2)(b)(v) | 11 | 11
2(2)(c)(iii) | 25(2) | 25(2)
2(2)(c)(iii) | 26(1) | 26(1)
2(2)(c)(iii) | (3) | 26(3)"

theorem toCoronersAct_checked : Checked provisions CoronersAct.provisions toCoronersAct .nil :=
  checked CoronersAct.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
6(4)(a) | 5 | Chap5
6(4)(a) | 5A | Chap5A
7(4)(a) | 5 | Chap5
7(4)(a) | 5A | Chap5A"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
6(7) | 2(1) | 2(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

/-- To Supreme Court of Judicature Act 1969. -/
noncomputable def toSupremeCourtOfJudicatureAct : Tree Ref := refs% "
32(2)(a) | 29C | 29C"

theorem toSupremeCourtOfJudicatureAct_checked : Checked provisions SupremeCourtOfJudicatureAct.provisions toSupremeCourtOfJudicatureAct .nil :=
  checked SupremeCourtOfJudicatureAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
35(2) | 7 | earlierVersion
35(2) | 8 | earlierVersion
35(3) | 11 | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨290, 145, 0, 3, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toCriminalProcedureCode.size + toStateCourtsAct.size + toSmallClaimsTribunalsAct.size + toCoronersAct.size + toPenalCode.size + toLimitedLiabilityPartnershipsAct.size + toSupremeCourtOfJudicatureAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toCriminalProcedureCode_checked
#print axioms toStateCourtsAct_checked
#print axioms toSmallClaimsTribunalsAct_checked
#print axioms toCoronersAct_checked
#print axioms toPenalCode_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked
#print axioms toSupremeCourtOfJudicatureAct_checked

end Law.AdministrationOfJusticeProtectionAct
