import Law
import Tables.PassportsAct
import Tables.ImmigrationAct
import Tables.RegistrationOfCriminalsAct
import Tables.ChildrenAndYoungPersonsAct
import Tables.CriminalProcedureCode
/-! Passports Act 2007. 2020 Revised Edition. 126 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.PassportsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 3 | 3
2(1)(b) | 16 | 16
2(1)(c) | 13 | 13
2(1)(b) | 16 | 16
2(1)(c) | 18 | 18
2(3)(a)(ii) | (1) | 2(1)
3(1) | the Schedule | Sch
3(2) | the Schedule | Sch
5(4) | (3) | 5(3)
7(4) | (3) | 7(3)
8(1) | (2) | 8(2)
8(3) | (1) | 8(1)
8(4) | (1)(b) | 8(1)(b)
10(2) | (1) | 10(1)
11 | 13 | 13
11 | 3 | Part3
13(4) | (3) | 13(3)
14(2) | (1) | 14(1)
14(3) | (1) | 14(1)
16(1) | 3 | Part3
17 | 16 | 16
18(1) | (2) | 18(2)
18(1) | 3 | Part3
18(2) | (1) | 18(1)
18(4) | (3) | 18(3)
18(5) | (1) | 18(1)
19(2) | (1) | 19(1)
19(2)(b) | 24(1) | 24(1)
19(2)(b) | 24(4) | 24(4)
19(2)(c)(i) | 23(1) | 23(1)
19(2)(c)(i) | 24(5) | 24(5)
19(2)(d) | 25 | 25
19(2)(d) | 26 | 26
20(2) | (1) | 20(1)
20(2)(b) | 24(1) | 24(1)
20(2)(b) | 24(4) | 24(4)
20(2)(c)(i) | 23(1) | 23(1)
20(2)(c)(i) | 24(5) | 24(5)
20(2)(d) | 27 | 27
21(2) | (1) | 21(1)
21(2)(d)(i) | 19(2)(c) | 19(2)(c)
21(2)(d)(ii) | 20(2)(c) | 20(2)(c)
21(2)(e) | 24(1) | 24(1)
21(2)(e) | 24(4) | 24(4)
21(2)(f) | 23(1) | 23(1)
21(2)(f) | 24(5) | 24(5)
21(2)(g) | 7(1) | 7(1)
21(2)(g) | 13(1) | 13(1)
21(4) | (1) | 21(1)
21(4) | (2) | 21(2)
21(4) | (3) | 21(3)
22(1) | 21 | 21
22(1)(b) | 16 | 16
22(2) | (1) | 22(1)
22(3) | 16 | 16
24(2) | (1) | 24(1)
24(3) | (1) | 24(1)
24(4) | (3) | 24(3)
24(4) | (1) | 24(1)
24(5) | (1) | 24(1)
24(5)(a)(iv) | (1)(a)(iv) | 24(1)(a)(iv)
24(6) | (1) | 24(1)
24(6) | (5) | 24(5)
26(2) | (1) | 26(1)
26(2) | 5(2) | 5(2)
27(1)(a)(ii)(C) | 56(2) | 56(2)
27(1)(a)(ii)(C) | 56 | 56
28(3) | (1) | 28(1)
28A(1) | 28 | 28
28A(2) | 28 | 28
28A(2) | (1) | 28A(1)
29(2) | (1) | 29(1)
30(1)(a) | 21 | 21
30(1)(a) | 22 | 22
30(2) | (1) | 30(1)
31(4) | (2) | 31(2)
31(4) | (3) | 31(3)
32(2) | (1) | 32(1)
32(4) | (3) | 32(3)
34 | 47 | 47
35(1)(c) | (b) | 35(1)(b)
35(1)(c) | (a) | 35(1)(a)
35(1)(c) | (b) | 35(1)(b)
35(1)(c) | (c) | 35(1)(c)
36(5) | (3)(b) | 36(3)(b)
36(5) | (4)(b) | 36(4)(b)
37(2) | (1) | 37(1)
38(2) | (1) | 38(1)
39(1)(c) | (b) | 39(1)(b)
39(2) | (1) | 39(1)
40(2) | (1) | 40(1)
41(5) | (1) | 41(1)
41(5) | (2) | 41(2)
41(5) | (3) | 41(3)
41(5) | (4) | 41(4)
45(3) | (1) | 45(1)
45(3) | (2) | 45(2)
45(4) | (1) | 45(1)
45(4) | (2) | 45(2)
46(3) | (1) | 46(1)
46(3) | (2) | 46(2)
47(7) | (2) | 47(2)
47(7) | (6) | 47(6)
50(2) | (1) | 50(1)
52(2) | (1) | 52(1)
53(d) | (c) | 53(c)
54(2) | (1) | 54(1)
55(3) | (1)(b) | 55(1)(b)
56(1)(a) | 55 | 55
56(1)(b) | 55 | 55
56(2) | 55(2) | 55(2)
57(2) | (1) | 57(1)
59(1) | (3) | 59(3)
59(2)(a) | (1) | 59(1)
59(2)(b) | (1) | 59(1)
60(2) | (1) | 60(1)
60(2)(d) | 28 | 28
60(2)(f) | (e) | 60(2)(e)"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def ownMissing : Tree Ref := refs% "
8(4) | (1)(b) | 8(1)(b) | renumbered"

theorem own_checked : Checked provisions provisions own ownMissing :=
  checked sorted (by decide +kernel)

/-- To Immigration Act 1959. -/
noncomputable def toImmigrationAct : Tree Ref := refs% "
2(1)(d) | 3 | 3
2(1)(b) | 3 | 3"

theorem toImmigrationAct_checked : Checked provisions ImmigrationAct.provisions toImmigrationAct .nil :=
  checked ImmigrationAct.sorted (by decide +kernel)

/-- To Registration of Criminals Act 1949. -/
noncomputable def toRegistrationOfCriminalsAct : Tree Ref := refs% "
3(2)(b) | 13A | 13A"

theorem toRegistrationOfCriminalsAct_checked : Checked provisions RegistrationOfCriminalsAct.provisions toRegistrationOfCriminalsAct .nil :=
  checked RegistrationOfCriminalsAct.sorted (by decide +kernel)

/-- To Children and Young Persons Act 1993. -/
noncomputable def toChildrenAndYoungPersonsAct : Tree Ref := refs% "
27(1)(a)(ii)(B) | 54(1)(b) | 54(1)(b)
27(1)(a)(ii)(C) | 57 | 57
27(2) | 2(1) | 2(1)"

theorem toChildrenAndYoungPersonsAct_checked : Checked provisions ChildrenAndYoungPersonsAct.provisions toChildrenAndYoungPersonsAct .nil :=
  checked ChildrenAndYoungPersonsAct.sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
32(2) | 67 | 67
32(2) | 68 | 68"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

def counts : Counts := ⟨566, 126, 1, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toImmigrationAct.size + toRegistrationOfCriminalsAct.size + toChildrenAndYoungPersonsAct.size + toCriminalProcedureCode.size, ownMissing.size, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toImmigrationAct_checked
#print axioms toRegistrationOfCriminalsAct_checked
#print axioms toChildrenAndYoungPersonsAct_checked
#print axioms toCriminalProcedureCode_checked

end Law.PassportsAct
