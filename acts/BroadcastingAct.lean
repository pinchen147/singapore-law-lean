import Law
import Tables.BroadcastingAct
import Tables.InfoCommunicationsMediaDevelopmentAuthorityAct
import Tables.TelecommunicationsAct
import Tables.CompaniesAct
/-! Broadcasting Act 1994. 2020 Revised Edition. 216 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.BroadcastingAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 2(1) | 2(1)
Sch1 | 65(1) | 65(1)
Sch2 | 2(1) | 2(1)
Sch2 | 65(1) | 65(1)
Sch3 | 31(6) | 31(6)
Sch3 | 65(1) | 65(1)
2(1) | First | Sch1
2(1) | 20 | 20
2(1) | 8 | 8
2(1) | 9 | 9
2(1)(c) | 9 | 9
2(1)(c) | Second | Sch2
3(2) | (1) | 3(1)
3(3) | (1) | 3(1)
3(3) | (2) | 3(2)
3(4) | (1) | 3(1)
3(5) | (1) | 3(1)
3(5) | (2) | 3(2)
3(6)(a) | (3)(b) | 3(3)(b)
3(7) | (6) | 3(6)
5(2) | (1) | 5(1)
8(1) | 9 | 9
8(4) | (2) | 8(2)
10(2)(a) | 12(1)(a) | 12(1)(a)
10(3) | (2)(b) | 10(2)(b)
10(4) | (3) | 10(3)
10(5) | (3) | 10(3)
10(5)(a) | (4) | 10(4)
10(6) | (2) | 10(2)
12(2) | (1) | 12(1)
15(2) | (1) | 15(1)
16(2) | (1) | 16(1)
16(3) | (1) | 16(1)
18(1) | 17 | 17
18(2) | 17 | 17
19(4) | (3)(b) | 19(3)(b)
19(5) | (4) | 19(4)
19(6) | (4) | 19(4)
19(6)(a) | (5) | 19(5)
19(7) | (3) | 19(3)
20(2) | (1) | 20(1)
20(3) | (1) | 20(1)
20(4) | (1) | 20(1)
21 | 10 | 10
21 | 12 | 12
21 | 16 | 16
27(2) | (1) | 27(1)
28(3) | (1) | 28(1)
28(3) | (2) | 28(2)
28(3)(a) | (1) | 28(1)
28(4) | (1) | 28(1)
28(4) | (2) | 28(2)
28(5) | (1) | 28(1)
29(1) | 30 | 30
29(2) | (1) | 29(1)
29(3) | (2) | 29(2)
29(4) | 30 | 30
30(1) | 29 | 29
30(3) | (2) | 30(2)
31(3)(a) | (2) | 31(2)
31(4) | (3) | 31(3)
31(5) | (2) | 31(2)
31(5) | (3)(a) | 31(3)(a)
31(6)(b)(iii) | Third | Sch3
32(1) | 60(b) | 60(b)
33(4) | (3)(b) | 33(3)(b)
34(1) | 35 | 35
34(1) | 42 | 42
34(2) | 35 | 35
34(2) | 42 | 42
35(2) | 37(4) | 37(4)
35(4) | 37(4) | 37(4)
35(4) | (3) | 35(3)
36(2) | 37(4) | 37(4)
36(3) | (1)(a) | 36(1)(a)
36(3) | (2)(a) | 36(2)(a)
36(4) | (3) | 36(3)
36(4)(c)(vii) | (ii) | 36(4)(c)(ii)
36(4)(c)(vii) | (vi) | 36(4)(c)(vi)
36(4)(c)(viii) | (ii) | 36(4)(c)(ii)
36(4)(c)(viii) | (vi) | 36(4)(c)(vi)
36(5) | (1)(b) | 36(1)(b)
36(5) | (2)(b) | 36(2)(b)
37(1) | 35 | 35
37(1) | 36 | 36
37(3) | (2) | 37(2)
37(4) | 35(2) | 35(2)
37(4) | (4) | 35(4)
37(4) | 36(2) | 36(2)
37(4)(a) | 35(2) | 35(2)
37(4)(b) | 35(4) | 35(4)
37(4)(c) | 36(2) | 36(2)
38 | 35 | 35
38 | 36 | 36
38 | 37 | 37
39(1) | 35 | 35
39(1) | 36 | 36
39(1)(a) | 37(2) | 37(2)
39(1)(d) | 35(3) | 35(3)
39(1)(d) | (4) | 35(4)
39(1)(e) | 35 | 35
39(1)(e) | 36 | 36
39(1)(f) | 37 | 37
39(3) | (2) | 39(2)
39(4)(a) | 35(3) | 35(3)
39(4)(a) | (4) | 35(4)
39(4)(b) | 40 | 40
40(1) | 41 | 41
40(1) | 35 | 35
40(1) | 36 | 36
40(1) | 37(4) | 37(4)
40(1) | 39(5) | 39(5)
40(1) | 37(2) | 37(2)
40(1) | 39 | 39
40(2) | (1) | 40(1)
40(3) | (1)(a) | 40(1)(a)
40(3) | (b) | 40(1)(b)
40(4) | 36(4)(c) | 36(4)(c)
41(1) | 35 | 35
41(1) | 36(1)(a) | 36(1)(a)
41(1) | (2)(a) | 36(2)(a)
41(1) | 37(4)(a) | 37(4)(a)
41(1) | (b) | 37(4)(b)
41(1) | (c)(i) | 37(4)(c)(i)
41(2) | 36(1)(b) | 36(1)(b)
41(2) | (2)(b) | 36(2)(b)
41(2) | 37(4)(c)(ii) | 37(4)(c)(ii)
41(2) | 39(5) | 39(5)
41(2) | 40(2) | 40(2)
41(2) | 37(2) | 37(2)
41(3) | 35 | 35
41(3) | 36 | 36
41(3)(a) | 35 | 35
41(3)(a) | 36 | 36
41(3)(b) | 35 | 35
41(3)(b) | 36 | 36
41(4) | 36(1) | 36(1)
41(4)(a) | 36(4)(a) | 36(4)(a)
41(4)(a) | 36(4)(c)(i) | 36(4)(c)(i)
41(5) | (3) | 41(3)
41(5) | (4) | 41(4)
41(5) | 35 | 35
41(5) | 36 | 36
41(5) | 35 | 35
41(5) | 36 | 36
42(2) | (1) | 42(1)
42(2)(b) | 35(3) | 35(3)
42(2)(b) | (4) | 35(4)
42(2)(b) | 36(4)(c)(ix) | 36(4)(c)(ix)
43(2) | (1) | 43(1)
43(3) | (1) | 43(1)
43(4) | (1) | 43(1)
43(5) | (8) | 43(8)
43(6) | (5) | 43(5)
43(8) | (1) | 43(1)
43(8) | (3) | 43(3)
43(8) | (4) | 43(4)
43(9) | 44 | 44
44(2) | (1) | 44(1)
46 | 8(1) | 8(1)
47 | 20(1)(a) | 20(1)(a)
47 | (b) | 20(1)(b)
47 | (c) | 20(1)(c)
48(3) | (1) | 48(1)
48(3) | (2) | 48(2)
48(5) | 48A | 48A
48A(1)(a) | 48(1) | 48(1)
48A(1)(c) | (a) | 48A(1)(a)
48A(2)(a) | 48(2) | 48(2)
48A(2)(b) | (a) | 48A(2)(a)
48A(3) | (1) | 48A(1)
48A(3) | (2) | 48A(2)
48A(3) | 48(1) | 48(1)
50(2) | (1) | 50(1)
50(3)(a) | (1) | 50(1)
50(3)(b) | (1) | 50(1)
50(4) | (2) | 50(2)
50(4) | (3) | 50(3)
52(3) | 30 | 30
52(3) | 46 | 46
52(3) | 47 | 47
52(3) | 48 | 48
56(2) | (1) | 56(1)
56(6) | 66 | 66
60(a) | 35 | 35
60(a) | 36 | 36
63(1) | 62 | 62
64(2) | (1) | 64(1)
65(1) | First | Sch1
65(1) | Second | Sch2
65(1) | Third | Sch3
65(2) | (1) | 65(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Info-Communications Media Development Authority Act 2016. -/
noncomputable def toInfoCommunicationsMediaDevelopmentAuthorityAct : Tree Ref := refs% "
2(1) | 3 | 3
2(1)(c) | 40(1) | 40(1)
12(3)(a) | 61 | 61"

theorem toInfoCommunicationsMediaDevelopmentAuthorityAct_checked : Checked provisions InfoCommunicationsMediaDevelopmentAuthorityAct.provisions toInfoCommunicationsMediaDevelopmentAuthorityAct .nil :=
  checked InfoCommunicationsMediaDevelopmentAuthorityAct.sorted (by decide +kernel)

/-- To Telecommunications Act 1999. -/
noncomputable def toTelecommunicationsAct : Tree Ref := refs% "
26(1) | 5 | 5
26(3) | 2 | 2"

theorem toTelecommunicationsAct_checked : Checked provisions TelecommunicationsAct.provisions toTelecommunicationsAct .nil :=
  checked TelecommunicationsAct.sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
32(2) | 5 | 5
33(7)(b) | 4(1) | 4(1)
34(2) | 81 | 81
34(2) | 4(1) | 4(1)
35(5)(a) | 7 | 7
35(5)(b) | 7 | 7
36(4)(a)(i) | 7(6) | 7(6)
36(4)(a)(i) | (10) | 7(10)
36(4)(a)(ii) | 7(6) | 7(6)
36(4)(a)(ii) | (10) | 7(10)
44(3)(a)(i) | 7(6) | 7(6)
44(3)(a)(i) | (10) | 7(10)
44(3)(a)(ii) | 7(6) | 7(6)
44(3)(a)(ii) | (10) | 7(10)"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
12(3)(b) | 17 | notHeld
68(4) | XI | notHeld
68(4) | 49 | notHeld
68(4) | 53 | notHeld
68(5) | 49 | notHeld"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨515, 211, 0, 5, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toInfoCommunicationsMediaDevelopmentAuthorityAct.size + toTelecommunicationsAct.size + toCompaniesAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toInfoCommunicationsMediaDevelopmentAuthorityAct_checked
#print axioms toTelecommunicationsAct_checked
#print axioms toCompaniesAct_checked

end Law.BroadcastingAct
