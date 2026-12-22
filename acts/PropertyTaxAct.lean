import Law
import Tables.PropertyTaxAct
import Tables.InlandRevenueAuthorityOfSingaporeAct
import Tables.LandTitlesAct
import Tables.ComputerMisuseAct
/-! Property Tax Act 1960. 2020 Revised Edition. 250 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.PropertyTaxAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(1)(b) | 23 | 23
2(1)(b) | 3 | 3
2(1)(b) | 3 | 3
2(1)(b) | 6 | 6
2(1)(b) | 39 | 39
2(1)(b) | 66(1) | 66(1)
2(1)(a) | 2(1) | 2(1)
2(1)(a) | 2(8) | 2(8)
2(1)(a) | 3(1) | 3(1)
2(1)(a) | 6(8) | 6(8)
2(1)(a) | (9) | 6(9)
2(1)(a) | (12) | 6(12)
2(1)(a) | 7 | 7
2(1)(a) | 9(2) | 9(2)
2(1)(a) | (3) | 9(3)
2(1)(a) | 19(9) | 19(9)
2(1)(a) | 23(1) | 23(1)
2(1)(a) | (3) | 23(3)
2(1)(a) | (7) | 23(7)
2(1)(a) | 24 | 24
2(1)(a) | 25 | 25
2(1)(a) | 66(13) | 66(13)
2(1)(a) | 69 | 69
2(1)(b) | 49(1) | 49(1)
2(1)(b) | (3) | 49(3)
2(1)(b) | (4) | 49(4)
2(1)(b) | (7) | 49(7)
2(1)(b) | (8) | 49(8)
2(1)(b) | (9) | 49(9)
2(1)(b) | 49(1) | 49(1)
2(1)(b)(v) | 10 | 10
2(4) | (3) | 2(3)
2(8) | (9) | 2(9)
2(9) | (8) | 2(8)
2(12) | 7 | 7
3(2) | 6 | 6
3(2) | 39 | 39
6(2)(a) | (1) | 6(1)
6(2)(b) | (a) | 6(2)(a)
6(3) | (2) | 6(2)
6(7) | (6) | 6(6)
6(11) | (10) | 6(10)
6(12)(a) | (1) | 6(1)
6(12)(b) | (a) | 6(12)(a)
6(15) | (14) | 6(14)
6(17) | (16) | 6(16)
6(18) | (17) | 6(17)
9(3)(a) | (2) | 9(2)
18(2) | 16(1) | 16(1)
19(7) | (5) | 19(5)
19(7) | (6) | 19(6)
19(7)(b) | (5) | 19(5)
19(7)(b) | (6) | 19(6)
19(9) | (8) | 19(8)
19(9) | 9(3) | 9(3)
19(9) | 9(2) | 9(2)
19(10) | 9(3) | 9(3)
19(10) | (11) | 19(11)
19(10) | (11) | 19(11)
19(10) | (12) | 19(12)
19(12) | (11) | 19(11)
19(13) | (9) | 19(9)
19(13) | (12) | 19(12)
19(14)(a) | (11) | 19(11)
19(14)(a) | (12) | 19(12)
19(14)(a) | 20 | 20
19(14)(b) | (11) | 19(11)
19(16) | 21 | 21
19(17) | (16) | 19(16)
20(1)(b) | (a) | 20(1)(a)
20(2)(a)(iii) | 2(6) | 2(6)
20(2)(d) | 9(3) | 9(3)
20(2)(f) | 7 | 7
20(3) | (1) | 20(1)
20(4) | 10(3)(a) | 10(3)(a)
20(4) | (b) | 10(3)(b)
20(4) | (d) | 10(3)(d)
20(5)(b) | (1) | 20(1)
20A(2) | (1) | 20A(1)
20A(2) | 20 | 20
20A(2) | 20(1) | 20(1)
20A(3) | (1) | 20A(1)
20A(3) | (2) | 20A(2)
20A(5) | (3)(b) | 20A(3)(b)
20A(5) | (c) | 20A(3)(c)
20A(5) | (d) | 20A(3)(d)
20A(6) | (4) | 20A(4)
20A(7) | (3)(a) | 20A(3)(a)
20A(7) | (c) | 20A(3)(c)
20A(7) | (4) | 20A(4)
20A(7) | 29 | 29
20A(9)(a)(i) | 20(1) | 20(1)
20A(9)(a)(ii) | (4) | 20A(4)
20A(9)(b) | (3) | 20A(3)
21(1) | (3) | 21(3)
21(1) | 20 | 20
21(2) | (1) | 21(1)
21(3) | 20 | 20
21(4) | (3) | 21(3)
21(5) | 20 | 20
21(6) | (5) | 21(5)
21(8) | (7) | 21(7)
21(9) | 20 | 20
21(10) | 19(4) | 19(4)
21(11) | 20 | 20
22(1) | 19(4) | 19(4)
22(1) | (11) | 19(11)
22(1) | (12) | 19(12)
22(1) | 21 | 21
22(2) | (1) | 22(1)
22(4) | (1) | 22(1)
22(4) | (3) | 22(3)
22(5) | (3)(a) | 22(3)(a)
22(5) | (c) | 22(3)(c)
22(5) | 29 | 29
23(1) | 20A | 20A
23(1) | 22 | 22
23(1) | 38 | 38
26(5) | (4) | 26(4)
29(1) | 20A | 20A
29(1) | 22 | 22
32(4) | (1) | 32(1)
33(1)(a) | 20A | 20A
33(1)(b) | 22 | 22
33(2) | 72(1) | 72(1)
33(4) | (1) | 33(1)
33A(2) | (1) | 33A(1)
33A(3) | 28 | 28
33A(3) | (1) | 33A(1)
33A(4)(a) | (1) | 33A(1)
34 | 35 | 35
35(2) | (1) | 35(1)
35A(1)(a) | 6(8) | 6(8)
35A(1)(a) | (9) | 6(9)
35A(1)(b) | 8(3) | 8(3)
35A(1)(c) | 9 | 9
35A(1)(d) | 20A | 20A
35A(1)(d) | 22 | 22
35A(2) | (1) | 35A(1)
36(2) | (1) | 36(1)
38(2)(b) | 38A | 38A
38(3) | (2) | 38(2)
38(3) | 38A | 38A
38(5) | (1) | 38(1)
38(7) | (6) | 38(6)
38(7) | (6) | 38(6)
38(7) | 4 | Part4
38(8) | (2) | 38(2)
38(8)(a) | (1) | 38(1)
38(8)(a)(i) | (1) | 38(1)
38(8)(a)(ii) | (b) | 38(8)(b)
38(8)(a)(ii) | (e) | 38(8)(e)
38(8)(a)(ii) | (1) | 38(1)
38(8)(b) | (1) | 38(1)
38(8)(c) | (b) | 38(8)(b)
38(8)(c) | (1) | 38(1)
38(8)(c) | (a)(i) | 38(8)(a)(i)
38(8)(d) | (c) | 38(8)(c)
38(8)(d)(i) | (a)(ii) | 38(8)(a)(ii)
38(8)(d)(i) | (e) | 38(8)(e)
38(8)(e) | (f) | 38(8)(f)
38(8)(e) | (b) | 38(8)(b)
38(8)(f) | (e) | 38(8)(e)
38(8)(f) | 4 | Part4
38(9) | (8) | 38(8)
38(11)(b) | (c) | 38(11)(c)
38(11)(c) | (b) | 38(11)(b)
38(11)(c) | (b) | 38(11)(b)
38(11)(c) | (a) | 38(11)(a)
38(11)(d) | (a) | 38(11)(a)
38(11)(e) | (b) | 38(11)(b)
38A(4) | (1) | 38A(1)
38A(4) | (2) | 38A(2)
39(2) | (1)(b) | 39(1)(b)
39(2) | (1)(a) | 39(1)(a)
39(6) | (1) | 39(1)
39(8) | (1)(b) | 39(1)(b)
39(9) | (8) | 39(8)
40(1) | 39(1)(a) | 39(1)(a)
41(1) | 39(1) | 39(1)
42(1) | 39(1)(b) | 39(1)(b)
46 | 45 | 45
47(1) | 19 | 19
47(2) | (1) | 47(1)
49(7) | (6) | 49(6)
49(8) | (7) | 49(7)
49(9) | (2)(a) | 49(2)(a)
52(3) | (2) | 52(2)
52(4) | (2) | 52(2)
52(5) | (4) | 52(4)
54(1) | 53 | 53
55(1) | 51(2) | 51(2)
55(2) | 36 | 36
56(c) | 49(9) | 49(9)
58(1) | 52(2)(b) | 52(2)(b)
58(1) | (5) | 52(5)
58(1) | 53(1) | 53(1)
58(2) | (1) | 58(1)
58(2) | 49(9) | 49(9)
58(3) | 49(9) | 49(9)
58(3) | 52(2)(b) | 52(2)(b)
58(3) | (5) | 52(5)
58(3) | 53(1) | 53(1)
59(1) | 49(9) | 49(9)
63(2) | (1) | 63(1)
64(1)(b) | 49(9) | 49(9)
64A(4) | 65(1) | 65(1)
64A(4) | (2) | 64A(2)
64A(4) | (3) | 64A(3)
64A(5) | (1)(f) | 64A(1)(f)
64A(5) | (2) | 64A(2)
64A(5) | (3) | 64A(3)
64A(6) | (1)(f) | 64A(1)(f)
64A(10) | (7) | 64A(7)
64A(10) | (9) | 64A(9)
64A(11) | (3) | 64A(3)
64B(1) | (3) | 64B(3)
65(1) | 49(9) | 49(9)
65(2)(b) | 49(9) | 49(9)
65(3) | 66(7) | 66(7)
66(5) | (4) | 66(4)
66(7) | (13) | 66(13)
66(8)(a) | (13) | 66(13)
66(8)(a) | (14) | 66(14)
66(8)(a) | 67 | 67
66(8)(d) | (10) | 66(10)
66(11) | (8) | 66(8)
66(13) | 67(1)(d) | 67(1)(d)
66(14) | (13)(c) | 66(13)(c)
66(14)(b) | (a) | 66(14)(a)
66(14)(d) | (13)(c) | 66(13)(c)
66(14)(d) | (a) | 66(14)(a)
66(14)(d) | (b) | 66(14)(b)
66(14)(d) | (c) | 66(14)(c)
67(1)(d) | 66(13) | 66(13)
67(1)(d) | (14) | 66(14)
67(2) | (1)(d) | 67(1)(d)
67(3) | (1) | 67(1)
67(3) | (2) | 67(2)
67(3)(a) | 16(2) | 16(2)
67(3)(a) | 21(13) | 21(13)
67(3)(a) | 64A(7) | 64A(7)
67(3)(b) | 18(3) | 18(3)
67(3)(b) | 18(2) | 18(2)
67(3)(c) | 52(5) | 52(5)
67(3)(c) | 52(4) | 52(4)
68(2) | (1) | 68(1)"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def ownMissing : Tree Ref := refs% "
35A(1)(b) | 8(3) | 8(3) | spent"

theorem own_checked : Checked provisions provisions own ownMissing :=
  checked sorted (by decide +kernel)

/-- To Inland Revenue Authority of Singapore Act 1992. -/
noncomputable def toInlandRevenueAuthorityOfSingaporeAct : Tree Ref := refs% "
38(11)(c) | 9(3) | 9(3)"

theorem toInlandRevenueAuthorityOfSingaporeAct_checked : Checked provisions InlandRevenueAuthorityOfSingaporeAct.provisions toInlandRevenueAuthorityOfSingaporeAct .nil :=
  checked InlandRevenueAuthorityOfSingaporeAct.sorted (by decide +kernel)

/-- To Land Titles Act 1993. -/
noncomputable def toLandTitlesAct : Tree Ref := refs% "
39(9)(b) | 144 | 144"

theorem toLandTitlesAct_checked : Checked provisions LandTitlesAct.provisions toLandTitlesAct .nil :=
  checked LandTitlesAct.sorted (by decide +kernel)

/-- To Computer Misuse Act 1993. -/
noncomputable def toComputerMisuseAct : Tree Ref := refs% "
64A(11) | 2(1) | 2(1)"

theorem toComputerMisuseAct_checked : Checked provisions ComputerMisuseAct.provisions toComputerMisuseAct .nil :=
  checked ComputerMisuseAct.sorted (by decide +kernel)

def counts : Counts := ⟨611, 250, 1, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toInlandRevenueAuthorityOfSingaporeAct.size + toLandTitlesAct.size + toComputerMisuseAct.size, ownMissing.size, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toInlandRevenueAuthorityOfSingaporeAct_checked
#print axioms toLandTitlesAct_checked
#print axioms toComputerMisuseAct_checked

end Law.PropertyTaxAct
