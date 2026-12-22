import Law
import Tables.HazardousWasteControlOfExportImportAndTransitAct
import Tables.EnvironmentalProtectionAndManagementAct
/-! Hazardous Waste (Control of Export, Import and Transit) Act 1997. 2020 Revised Edition. 207 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.HazardousWasteControlOfExportImportAndTransitAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 2 | 2
Sch | 48(3) | 48(3)
Sch:Art1(1)(b) | (a) | Sch:Art1(1)(a)
Sch:Art2(6) | 6 | Sch:Art6
Sch:Art2(7) | 5 | Sch:Art5
Sch:Art2(7) | 13 | Sch:Art13
Sch:Art2(7) | 16 | Sch:Art16
Sch:Art2(21) | 9 | Sch:Art9
Sch:Art3(2) | 1 | Sch:Art3(1)
Sch:Art3(3) | 1 | Sch:Art3(1)
Sch:Art3(3) | 2 | Sch:Art3(2)
Sch:Art3(4) | 3 | Sch:Art3(3)
Sch:Art4(1)(a) | 13 | Sch:Art13
Sch:Art4(1)(b) | (a) | Sch:Art4(1)(a)
Sch:Art5(3) | 2 | Sch:Art5(2)
Sch:Art6(4) | 13 | Sch:Art13
Sch:Art6(5)(a) | 9 | Sch:Art6(9)
Sch:Art6(5)(b) | 1 | Sch:Art6(1)
Sch:Art6(5)(b) | 3 | Sch:Art6(3)
Sch:Art6(5)(b) | 4 | Sch:Art6(4)
Sch:Art6(5)(b) | 6 | Sch:Art6(6)
Sch:Art6(5)(c) | 4 | Sch:Art6(4)
Sch:Art6(7) | 6 | Sch:Art6(6)
Sch:Art6(8) | 6 | Sch:Art6(6)
Sch:Art6(8) | 7 | Sch:Art6(7)
Sch:Art7 | 1 | Sch:Art6(1)
Sch:Art7 | 6 | Sch:Art6
Sch:Art10(3) | (a) | Sch:Art4(2)(a)
Sch:Art10(3) | (b) | Sch:Art4(2)(b)
Sch:Art10(3) | (c) | Sch:Art4(2)(c)
Sch:Art10(3) | (d) | Sch:Art4(2)(d)
Sch:Art10(3) | 2 | Sch:Art4(2)
Sch:Art10(3) | 4 | Sch:Art4
Sch:Art11(1) | 4 | Sch:Art4
Sch:Art11(2) | 1 | Sch:Art11(1)
Sch:Art13(2)(a) | 5 | Sch:Art5
Sch:Art13(2)(b) | 3 | Sch:Art3
Sch:Art13(2)(e) | 4 | Sch:Art13(4)
Sch:Art13(3) | 15 | Sch:Art15
Sch:Art13(3)(a) | 5 | Sch:Art5
Sch:Art13(3)(e) | 11 | Sch:Art11
Sch:Art15(5)(c) | 11 | Sch:Art11
Sch:Art16(1)(a) | 15 | Sch:Art15
Sch:Art16(1)(a) | 17 | Sch:Art17
Sch:Art16(1)(b) | 3 | Sch:Art3
Sch:Art16(1)(b) | 4 | Sch:Art4
Sch:Art16(1)(b) | 6 | Sch:Art6
Sch:Art16(1)(b) | 11 | Sch:Art11
Sch:Art16(1)(b) | 13 | Sch:Art13
Sch:Art16(1)(b) | 15 | Sch:Art15
Sch:Art16(1)(e) | 5 | Sch:Art5
Sch:Art16(2) | 15 | Sch:Art15
Sch:Art16(3) | 1 | Sch:Art16(1)
Sch:Art17(4) | 3 | Sch:Art17(3)
Sch:Art17(5) | 3 | Sch:Art17(3)
Sch:Art17(5) | 4 | Sch:Art17(4)
Sch:Art18(2)(a) | 17 | Sch:Art17
Sch:Art18(2)(a) | 2 | Sch:Art18(2)
Sch:Art18(2)(a) | 3 | Sch:Art18(3)
Sch:Art18(2)(a) | 4 | Sch:Art18(4)
Sch:Art18(2)(c) | (b) | Sch:Art18(2)(b)
Sch:Art20(2) | 1 | Sch:Art20(1)
Sch:Art22(2) | 1 | Sch:Art22(1)
Sch:Art22(3) | 1 | Sch:Art22(1)
Sch:Art23(2) | 1 | Sch:Art23(1)
Sch:Art23(3) | 22 | Sch:Art22
Sch:Art23(3) | 2 | Sch:Art23(2)
Sch:Art24(1) | 2 | Sch:Art24(2)
Sch:Art24(2) | 22 | Sch:Art22
Sch:Art24(2) | 23 | Sch:Art23
Sch:Art24(2) | 2 | Sch:Art24(2)
Sch:Art25(3) | 1 | Sch:Art25(1)
Sch:Art25(3) | 2 | Sch:Art25(2)
Sch:Art26(2) | 1 | Sch:Art26(1)
Sch:Art29(a) | (b) | Sch:Art29(b)
Sch:Art29(a) | (c) | Sch:Art29(c)
Sch:Art29(a) | (d) | Sch:Art29(d)
Sch:Art29(a) | 1 | Sch:Art1
Sch:Art29(a) | 1 | Sch:Art1
Sch:Art29(b) | 1 | Sch:Art1
Sch:Art29(c) | 1 | Sch:Art1
Sch:Art29(d) | 1 | Sch:Art1
Sch:Art29(a) | 1(a) | Sch:Art1(1)(a)
Sch:Art29(a) | 1 | Sch:Art1
Sch:Art1 | 20 | Sch:Art20
Sch:Art1 | 2 | Sch:Art2
Sch:Art1 | 10 | Sch:Art10
Sch:Art2 | 2 | Sch:Art2(2)
Sch:Art2 | 3 | Sch:Art20(3)
Sch:Art2 | 20 | Sch:Art20
Sch:Art10(3) | 1 | Sch:Art1
Sch:Art10(3) | 1(a) | Sch:Art10(1)(a)
Sch:Art10(8) | 1 | Sch:Art1
Sch:Art10(8) | 1(a) | Sch:Art10(1)(a)
2(1) | 11 | Sch:Art11
2(1) | 7 | 7
2(1) | 16 | 16
2(1) | the Schedule | Sch
2(1)(b) | 8 | 8
2(1)(b) | 17 | 17
2(1)(d) | 11 | Sch:Art11
2(1)(e) | 11 | Sch:Art11
2(1)(e) | 19(3) | 19(3)
2(1)(b) | 11 | Sch:Art11
2(1)(b) | 11 | Sch:Art11
2(1)(b) | 11 | Sch:Art11
2(1)(b) | 6 | 6
3(3) | (2) | 3(2)
3(3) | 2(1) | 2(1)
4 | 5 | 5
5(6) | (3)(b) | 5(3)(b)
5(6) | (4)(a) | 5(4)(a)
7(1)(b) | 11 | Sch:Art11
7(3) | (1)(b) | 7(1)(b)
7(4) | (3) | 7(3)
9(2)(a) | 11 | Sch:Art11
10(2)(a) | 11 | Sch:Art11
11(2)(a) | 11 | Sch:Art11
18(1) | 17 | 17
18(3) | 17 | 17
18(3) | 48 | 48
19(1)(a) | 11 | Sch:Art11
19(1)(b) | 11 | Sch:Art11
19(3) | 11 | Sch:Art11
19(3) | 11 | Sch:Art11
19(3) | 11 | Sch:Art11
20(1) | 11 | Sch:Art11
20(2) | 11 | Sch:Art11
20(3) | 19 | 19
20(3) | 48 | 48
21(1)(a) | 11 | Sch:Art11
21(1)(b) | 11 | Sch:Art11
21(2) | (1) | 21(1)
21(2) | 11 | Sch:Art11
21(3) | (1) | 21(1)
21(3) | 11 | Sch:Art11
21(3) | (1)(a) | 21(1)(a)
21(4)(a) | 11 | Sch:Art11
21(4)(b) | 11 | Sch:Art11
21(5) | (4) | 21(4)
21(5) | 11 | Sch:Art11
21(6) | (4) | 21(4)
21(6) | 11 | Sch:Art11
21(6) | (5)(a) | 21(5)(a)
21(7)(a) | 11 | Sch:Art11
21(7)(b) | 11 | Sch:Art11
21(8) | (7) | 21(7)
21(8) | 11 | Sch:Art11
21(9) | (7) | 21(7)
21(9) | 11 | Sch:Art11
21(9) | (8)(a) | 21(8)(a)
22(1)(b) | 11 | Sch:Art11
22(2) | (1) | 22(1)
22(2) | 11 | Sch:Art11
22(3)(b) | 11 | Sch:Art11
22(4) | (3) | 22(3)
22(4) | 11 | Sch:Art11
22(5)(b) | 11 | Sch:Art11
22(6) | (5) | 22(5)
22(6) | 11 | Sch:Art11
25(1)(b) | 3 | Part3
25(1)(c) | 3 | Part3
25(3) | 3 | Part3
25(4) | (1) | 25(1)
25(4) | (2) | 25(2)
25(4) | (3) | 25(3)
26(1)(b) | 3 | Part3
26(3) | (1) | 26(1)
26(3) | (2) | 26(2)
27(3) | (1) | 27(1)
27(3) | (2) | 27(2)
28(3) | (1) | 28(1)
29(2)(a) | (1) | 29(1)
31(1)(b) | 32(1) | 32(1)
31(1)(b) | (2) | 32(2)
32(1) | 31(1)(b) | 31(1)(b)
32(3) | (1)(d) | 32(1)(d)
32(3) | (g) | 32(1)(g)
33(3) | (2) | 33(2)
34(3) | (2) | 34(2)
35(2) | (1) | 35(1)
39(2) | (1) | 39(1)
39(3) | (1) | 39(1)
40(2) | (1) | 40(1)
40(3) | (1) | 40(1)
41(2) | (4) | 41(4)
41(2) | (1) | 41(1)
41(3) | (2) | 41(2)
41(4) | (2) | 41(2)
41(5) | (1) | 41(1)
41(5) | (2) | 41(2)
42(2) | (1) | 42(1)
42(2) | (1) | 42(1)
46(2) | (1) | 46(1)
47(2) | (1) | 47(1)
48(2) | (1) | 48(1)
48(3) | the Schedule | Sch"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Environmental Protection and Management Act 1999. -/
noncomputable def toEnvironmentalProtectionAndManagementAct : Tree Ref := refs% "
2(1)(b) | 3(1) | 3(1)"

theorem toEnvironmentalProtectionAndManagementAct_checked : Checked provisions EnvironmentalProtectionAndManagementAct.provisions toEnvironmentalProtectionAndManagementAct .nil :=
  checked EnvironmentalProtectionAndManagementAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
7(1)(b) | 11 | treaty
48(3) | the Schedule | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

/-- Not settled by the words as printed, so not looked up. -/
noncomputable def unclear : Tree Aside := aside% "
Sch:Art11(1) | 5 | treatyNumbering
Sch:Art24(2) | 3 | treatyNumbering
Sch:Art29(a) | 1(a) | treatyNumbering
Sch:Art29(a) | 1(a) | treatyNumbering
Sch:Art29(b) | 1(a) | treatyNumbering
Sch:Art29(c) | 1(a) | treatyNumbering
Sch:Art29(d) | 1(a) | treatyNumbering"

theorem unclear_placed : Placed provisions unclear := placed (by decide +kernel)

def counts : Counts := ⟨803, 198, 0, 2, 7⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toEnvironmentalProtectionAndManagementAct.size, 0, outside.size, unclear.size⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toEnvironmentalProtectionAndManagementAct_checked

end Law.HazardousWasteControlOfExportImportAndTransitAct
