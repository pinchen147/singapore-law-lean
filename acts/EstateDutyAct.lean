import Law
import Tables.EstateDutyAct
import Tables.IncomeTaxAct
import Tables.PreservationOfMonumentsAct
import Tables.SupremeCourtOfJudicatureAct
/-! Estate Duty Act 1929. 2020 Revised Edition. 121 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.EstateDutyAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 5 | 5
Sch2 | 5 | 5
Sch3 | 5 | 5
Sch4 | 5 | 5
Sch5 | 5 | 5
Sch6 | 36(1) | 36(1)
Sch6 | (6) | 36(6)
Sch6 | 46(1) | 46(1)
Sch7 | 6(2) | 6(2)
Sch8 | 6(3) | 6(3)
2 | 4(1) | 4(1)
2 | 35 | 35
2(b) | 37 | 37
5(a) | First | Sch1
5(b) | Second | Sch2
5(c) | Third | Sch3
5(d) | Fourth | Sch4
5(e) | Fifth | Sch5
6(2) | Seventh | Sch7
6(3) | Eighth | Sch8
7(2) | (1)(g) | 7(1)(g)
8(2) | (1) | 8(1)
8(5) | (4) | 8(4)
8(6) | (4) | 8(4)
8(6) | (5) | 8(5)
10(2) | (1) | 10(1)
12A(1)(a) | 37 | 37
12A(1)(b) | 7(1)(c) | 7(1)(c)
12A(2) | (1) | 12A(1)
14(1)(b) | (a) | 14(1)(a)
14(2)(b) | (a) | 14(2)(a)
14(3)(b) | (a) | 14(3)(a)
14(4)(b) | (a) | 14(4)(a)
14(5) | (1)(a) | 14(1)(a)
14(5) | (2)(a) | 14(2)(a)
14(5) | (3)(a) | 14(3)(a)
14(5) | (1)(b) | 14(1)(b)
14(5) | (2)(b) | 14(2)(b)
14(5) | (3)(b) | 14(3)(b)
14(5) | (4)(b) | 14(4)(b)
14(6)(b) | 7(1)(c) | 7(1)(c)
14(6)(b) | (1)(a) | 14(1)(a)
14(6)(b) | (2)(a) | 14(2)(a)
14(6)(b) | (3)(a) | 14(3)(a)
14(6)(b) | (4)(a) | 14(4)(a)
14(7) | (6)(a) | 14(6)(a)
14(9) | (2)(a) | 14(2)(a)
18(b) | 24 | 24
19(1)(a) | (5) | 19(5)
19(2) | (1) | 19(1)
19(4) | 20 | 20
19(4)(a) | 20 | 20
19(5) | (1) | 19(1)
19(5)(c) | 20 | 20
19(6) | (1) | 19(1)
19(8)(b) | (a) | 19(8)(a)
21(1) | 19 | 19
21(1) | 20 | 20
21(3) | 19 | 19
21(3) | 20 | 20
21(4) | 19 | 19
21(4) | 20 | 20
21(4) | 22 | 22
21(5) | (4) | 21(4)
22(1)(b) | 24 | 24
22(2) | (1)(a) | 22(1)(a)
27(1) | (5) | 27(5)
27(4) | (3) | 27(3)
27(5) | (1) | 27(1)
28(5) | (1) | 28(1)
35(6) | (1) | 35(1)
35(6) | (4) | 35(4)
35(10) | (9) | 35(9)
35(11) | (10) | 35(10)
36(1) | Sixth | Sch6
36(3) | (2) | 36(2)
36(3) | (1)(b) | 36(1)(b)
36(4) | 44(1) | 44(1)
36(4) | (2) | 44(2)
36(5) | 35(4) | 35(4)
36(5) | (1) | 36(1)
36(6) | Sixth | Sch6
36(6)(b)(iii) | (2) | 36(2)
36(7) | (6)(b) | 36(6)(b)
36(7) | (2) | 36(2)
36(7)(b) | (6)(b) | 36(6)(b)
37 | 35 | 35
39(9) | (7) | 39(7)
39(10) | (7) | 39(7)
41(1) | 42 | 42
42(1)(a) | 30(3) | 30(3)
42(2) | (1) | 42(1)
43(1) | 41 | 41
43(1) | (4) | 43(4)
43(2) | 41 | 41
43(2) | (4) | 43(4)
43(5) | (1) | 43(1)
44(1) | 35(1) | 35(1)
44(1) | (4) | 35(4)
44(2) | 43(5) | 43(5)
46(1)(c) | Sixth | Sch6
46(1)(c)(ii)(A) | (a) | 46(1)(a)
46(1)(d) | 36(2) | 36(2)
46(2) | (1)(d) | 46(1)(d)
46(2) | 36(2) | 36(2)
46(2)(b) | (1)(c) | 46(1)(c)
46(3) | (1) | 46(1)
46(4) | 47(1) | 47(1)
47(1)(b) | (5) | 47(5)
54A(1) | (3) | 54A(3)
58(1) | 4(4) | 4(4)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Income Tax Act 1947. -/
noncomputable def toIncomeTaxAct : Tree Ref := refs% "
11(3)(a) | 13(16) | 13(16)
14(2)(c) | 39(2)(g) | 39(2)(g)
14(3)(c)(ii) | 39(2)(g) | 39(2)(g)
14(3)(c)(ii) | (h) | 39(2)(h)
14(4)(c)(ii) | 39(2)(g) | 39(2)(g)
14(4)(c)(ii) | (h) | 39(2)(h)
14(8)(d) | 39(2)(g) | 39(2)(g)"

theorem toIncomeTaxAct_checked : Checked provisions IncomeTaxAct.provisions toIncomeTaxAct .nil :=
  checked IncomeTaxAct.sorted (by decide +kernel)

/-- To Preservation of Monuments Act 2009. -/
noncomputable def toPreservationOfMonumentsAct : Tree Ref := refs% "
12(2) | 11 | 11"

theorem toPreservationOfMonumentsAct_checked : Checked provisions PreservationOfMonumentsAct.provisions toPreservationOfMonumentsAct .nil :=
  checked PreservationOfMonumentsAct.sorted (by decide +kernel)

/-- To Supreme Court of Judicature Act 1969. -/
noncomputable def toSupremeCourtOfJudicatureAct : Tree Ref := refs% "
47(3) | 29C | 29C"

theorem toSupremeCourtOfJudicatureAct_checked : Checked provisions SupremeCourtOfJudicatureAct.provisions toSupremeCourtOfJudicatureAct .nil :=
  checked SupremeCourtOfJudicatureAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
11(1)(h) | 43D | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨432, 120, 0, 1, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toIncomeTaxAct.size + toPreservationOfMonumentsAct.size + toSupremeCourtOfJudicatureAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toIncomeTaxAct_checked
#print axioms toPreservationOfMonumentsAct_checked
#print axioms toSupremeCourtOfJudicatureAct_checked

end Law.EstateDutyAct
