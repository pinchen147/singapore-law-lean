import Law
import Tables.StateLandsProtectionAct2022
import Tables.StateLandsAct
import Tables.CompaniesAct
import Tables.LandAcquisitionAct
import Tables.CrossBorderRailwaysAct
import Tables.StreetWorksAct
import Tables.CriminalProcedureCode
import Tables.SingaporeLandAuthorityAct
import Tables.PenalCode
import Tables.LandTitlesAct
import Tables.ParksAndTreesAct
import Tables.SewerageAndDrainageAct
import Tables.InterpretationAct
/-! State Lands Protection Act 2022. Act 42 of 2022. 391 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.StateLandsProtectionAct2022

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(e) | 29 | 29
2(b) | 33 | 33
2(b) | 12 | 12
2(b) | 30 | 30
2(b) | 15 | 15
2(b) | 33 | 33
2(b) | 13(2)(a) | 13(2)(a)
2(b) | (b) | 13(2)(b)
2(c) | 3 | 3
3(1) | (2) | 3(2)
3(1) | (3) | 3(3)
3(1) | (4) | 3(4)
3(3) | (2)(b) | 3(2)(b)
5(1)(k) | (a) | 5(1)(a)
5(1)(k) | (b) | 5(1)(b)
5(1)(k) | (c) | 5(1)(c)
5(1)(k) | (d) | 5(1)(d)
5(1)(k) | (e) | 5(1)(e)
5(1)(k) | (f) | 5(1)(f)
5(1)(k) | (g) | 5(1)(g)
5(1)(k) | (h) | 5(1)(h)
5(1)(k) | (i) | 5(1)(i)
5(1)(k) | (j) | 5(1)(j)
5(4) | (1)(d) | 5(1)(d)
6(1) | (2) | 6(2)
6(1) | 5(1) | 5(1)
6(2) | 5(1)(e) | 5(1)(e)
6(2)(b) | (a) | 6(2)(a)
6(3)(c) | 5(1)(e) | 5(1)(e)
7(1) | 5 | 5
7(2) | 5 | 5
8(1) | 5 | 5
8(1)(e) | (4)(a) | 8(4)(a)
8(1)(e) | (b) | 8(4)(b)
8(1)(e) | (c) | 8(4)(c)
8(2) | (1) | 8(1)
8(3) | (1) | 8(1)
8(3) | 5 | 5
8(3)(d) | (a) | 8(3)(a)
8(3)(d) | (b) | 8(3)(b)
8(3)(d) | (c) | 8(3)(c)
8(4) | (1) | 8(1)
8(4) | (3) | 8(3)
8(4) | 5 | 5
8(5)(b) | (4)(a) | 8(4)(a)
8(5)(b) | (b) | 8(4)(b)
8(5)(b) | (c) | 8(4)(c)
9(1)(a) | 5 | 5
9(1)(b) | 3 | Part3
9(2) | (1) | 9(1)
9(2) | 5 | 5
9(2)(a) | 5 | 5
9(2)(c) | 3 | Part3
9(2)(c) | (b) | 9(2)(b)
9(2)(d) | (b) | 9(2)(b)
9(3) | 5 | 5
10(1) | 5(1)(e) | 5(1)(e)
10(2) | (1) | 10(1)
10(3) | (1) | 10(1)
10(4) | (1) | 10(1)
11 | 5 | 5
12(1) | 5 | 5
12(2)(e)(ii) | 5 | 5
12(6) | (5) | 12(5)
13(1) | 15 | 15
13(1) | 12(5) | 12(5)
13(1)(b) | (a) | 13(1)(a)
13(2) | (1) | 13(1)
13(2) | (1)(a) | 13(1)(a)
13(2)(c) | (a) | 13(2)(a)
13(2)(c) | (b) | 13(2)(b)
13(3) | (2)(b) | 13(2)(b)
13(4) | (2)(a) | 13(2)(a)
13(4) | (b) | 13(2)(b)
13(6) | (1) | 13(1)
13(6)(a) | (5) | 13(5)
13(6)(b) | (1) | 13(1)
14(1) | 13(1) | 13(1)
14(1) | 13(2) | 13(2)
14(3) | (2) | 14(2)
14(4) | (3) | 14(3)
14(5) | (2) | 14(2)
15(2)(b)(iii) | 5(1)(c) | 5(1)(c)
15(2)(b)(iii) | (d) | 5(1)(d)
15(2)(b)(iii) | (e) | 5(1)(e)
15(2)(b)(iii) | (f) | 5(1)(f)
15(2)(b)(iii) | (g) | 5(1)(g)
15(2)(b)(iii) | (h) | 5(1)(h)
15(2)(b)(iii) | (i) | 5(1)(i)
15(2)(b)(iii) | (j) | 5(1)(j)
16(2) | (1) | 16(1)
16(3) | (1) | 16(1)
16(4) | (3) | 16(3)
16(4) | (1) | 16(1)
17 | 18 | 18
17(b) | (a) | 17(a)
18(1)(b) | (a) | 18(1)(a)
18(2) | (1) | 18(1)
18(3) | (1) | 18(1)
18(4) | (2) | 18(2)
18(5) | (4) | 18(4)
19 | 18 | 18
19 | 18(5)(a) | 18(5)(a)
21(1) | 6 | Part6
22(1)(h) | (g)(i) | 22(1)(g)(i)
22(2) | (1)(f) | 22(1)(f)
22(3) | (1)(g) | 22(1)(g)
22(4) | (1)(h) | 22(1)(h)
23(1) | 6 | Part6
23(2) | (1) | 23(1)
23(3) | (1)(b) | 23(1)(b)
23(4) | (1) | 23(1)
23(5)(a) | (1) | 23(1)
23(5)(b) | (1) | 23(1)
23(6) | (5) | 23(5)
23(7) | (1) | 23(1)
23(8) | (7) | 23(7)
23(9) | (7) | 23(7)
24(1) | 6 | Part6
24(2) | (1) | 24(1)
24(4) | (3) | 24(3)
25(1)(c) | 13(5) | 13(5)
25(2) | (1)(c) | 25(1)(c)
26(1)(a) | 22(1) | 22(1)
26(2)(a) | 22(1)(g) | 22(1)(g)
26(2)(b)(ii) | 16(1) | 16(1)
26(2)(b)(ii) | 37(5) | 37(5)
26(2)(b)(ii) | (6) | 37(6)
26(3) | (1) | 26(1)
29(4) | (3) | 29(3)
29(6) | (5) | 29(5)
29(7) | (1) | 29(1)
30(5) | (1) | 30(1)
30(6) | (3) | 30(3)
31(1) | 22 | 22
31(1) | 23 | 23
31(1) | 24 | 24
31(2) | (1) | 31(1)
31(2)(a) | 22 | 22
31(2)(a) | 23 | 23
31(4)(a) | (1) | 31(1)
31(4)(b) | 30(3) | 30(3)
31(5) | (1) | 31(1)
33(3) | 29(5) | 29(5)
33(3) | 30(3) | 30(3)
34(3) | (2) | 34(2)
34(5) | (2) | 34(2)
35(3) | (2) | 35(2)
35(5) | (2) | 35(2)
35(6)(b) | 34 | 34
37(6) | 16(1) | 16(1)
37(6)(a) | (2)(a) | 37(2)(a)
37(6)(a) | (b) | 37(2)(b)
37(6)(a) | (c) | 37(2)(c)
37(6)(a) | (d) | 37(2)(d)
37(6)(a) | (3)(a) | 37(3)(a)
37(6)(a) | (b) | 37(3)(b)
37(6)(a) | (c) | 37(3)(c)
37(6)(a) | (4)(a) | 37(4)(a)
37(6)(a) | (b) | 37(4)(b)
37(6)(a) | (c) | 37(4)(c)
37(7)(d) | (5)(b)(i) | 37(5)(b)(i)
37(7)(d) | (6)(b) | 37(6)(b)
37(7)(d) | (5)(b)(i) | 37(5)(b)(i)
37(7)(d) | (6)(b) | 37(6)(b)
37(7)(e) | (5)(b)(ii) | 37(5)(b)(ii)
37(7)(e) | (5)(b)(ii) | 37(5)(b)(ii)
40(c) | 12 | 12
43(f) | 5 | 5
43(f) | 6 | 6
43(f) | 10(2) | 10(2)
43(f) | 12(5) | 12(5)
43(f) | 18(5) | 18(5)
43(f) | 23(5) | 23(5)
43(f) | (7) | 23(7)
43(f) | 24(3) | 24(3)
43(f) | 26(1) | 26(1)
43(f) | (2) | 26(2)
46(1)(a) | 45 | 45
46(1)(b) | 45 | 45
46(1)(c) | 45 | 45
46(2) | 45 | 45"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To State Lands Act 1920. -/
noncomputable def toStateLandsAct : Tree Ref := refs% "
2(e) | 6(1) | 6(1)
7(2)(a) | 10 | 10
7(2)(b) | 10 | 10"

theorem toStateLandsAct_checked : Checked provisions StateLandsAct.provisions toStateLandsAct .nil :=
  checked StateLandsAct.sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
2(b) | 4(1) | 4(1)"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- To Land Acquisition Act 1966. -/
noncomputable def toLandAcquisitionAct : Tree Ref := refs% "
3(1)(d) | 3 | 3
3(1)(d) | 5 | 5"

theorem toLandAcquisitionAct_checked : Checked provisions LandAcquisitionAct.provisions toLandAcquisitionAct .nil :=
  checked LandAcquisitionAct.sorted (by decide +kernel)

/-- To Cross-Border Railways Act 2018. -/
noncomputable def toCrossBorderRailwaysAct : Tree Ref := refs% "
3(4)(c) | 5(1) | 5(1)
3(4)(c) | (5) | 5(5)"

theorem toCrossBorderRailwaysAct_checked : Checked provisions CrossBorderRailwaysAct.provisions toCrossBorderRailwaysAct .nil :=
  checked CrossBorderRailwaysAct.sorted (by decide +kernel)

/-- To Street Works Act 1995. -/
noncomputable def toStreetWorksAct : Tree Ref := refs% "
3(4)(f) | 14 | 14
44 | 32A | 32A
44(a) | (1)(a) | 32A(1)(a)
44(b) | (1)(b) | 32A(1)(b)
44(c) | (b) | 32A(1)(b)
44(c) | (1) | 32A(1)
44(d) | (3) | 32A(3)
44(e) | (4) | 32A(4)
44(f) | (a) | 32A(4)(a)
44(f) | (b) | 32A(4)(b)
44(f) | (4) | 32A(4)
44(g) | (a) | 32A(5)(a)
44(g) | (b) | 32A(5)(b)
44(g) | (5) | 32A(5)
44(h) | (6) | 32A(6)
44(i) | (8) | 32A(8)
44(i) | (9) | 32A(9)
44(j) | (10) | 32A(10)
44(j) | (12)(b) | 32A(12)(b)
44(k) | (10) | 32A(10)
44(k) | (11) | 32A(11)
44(k) | (12) | 32A(12)
44(k) | (13) | 32A(13)
44(l) | (11) | 32A(11)
44(m) | (15) | 32A(15)
44(m) | 4 | 4"

theorem toStreetWorksAct_checked : Checked provisions StreetWorksAct.provisions toStreetWorksAct .nil :=
  checked StreetWorksAct.sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
8(1) | 359 | 359
16(1) | 151 | 151
16(2) | 153 | 153
16(2) | 154 | 154
16(2) | 156 | 156
25(1)(a) | 364(1) | 364(1)
25(2) | 370 | 370
25(2) | 371 | 371
25(2) | 372 | 372
41(5) | 364(1) | 364(1)
41(5) | 370 | 370
41(5) | 371 | 371
41(5) | 372 | 372
42(g) | 364(1) | 364(1)
42(g) | 370 | 370
42(g) | 371 | 371
42(g) | 372 | 372"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

/-- To Singapore Land Authority Act 2001. -/
noncomputable def toSingaporeLandAuthorityAct : Tree Ref := refs% "
21(2) | 31 | 31
43(a) | 6(1)(e)(i) | 6(1)(e)(i)
43(a) | (ii) | 6(1)(e)(ii)
43(b) | 12(1) | 12(1)
43(c) | 14(c) | 14(c)
43(d) | (2) | 33(2)
43(d) | 33 | 33
43(e) | (3) | 34(3)
43(e) | 34 | 34
43(f) | Third | Sch3"

theorem toSingaporeLandAuthorityAct_checked : Checked provisions SingaporeLandAuthorityAct.provisions toSingaporeLandAuthorityAct .nil :=
  checked SingaporeLandAuthorityAct.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
34(4)(a) | 5 | Chap5
34(4)(a) | 5A | Chap5A
35(4)(a) | 5 | Chap5
35(4)(a) | 5A | Chap5A"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Land Titles Act 1993. -/
noncomputable def toLandTitlesAct : Tree Ref := refs% "
40 | 29(1) | 29(1)
40(a) | (c)(ii) | 29(1)(c)(ii)
40(b) | (c)(iii) | 29(1)(c)(iii)
40(c) | (iii) | 29(1)(c)(iii)
40(c) | (c) | 29(1)(c)"

theorem toLandTitlesAct_checked : Checked provisions LandTitlesAct.provisions toLandTitlesAct .nil :=
  checked LandTitlesAct.sorted (by decide +kernel)

/-- To Parks and Trees Act 2005. -/
noncomputable def toParksAndTreesAct : Tree Ref := refs% "
41(1) | 4 | 4
41(1) | (6) | 4(6)
41(1) | (7) | 4(7)
41(1) | (8) | 4(8)
41(2) | 42 | 42
41(2) | (3) | 42(3)
41(3) | 7 | Part7
41(3) | 42 | 42
41(4) | 46 | 46
41(4)(a) | (ii) | 46(1)(a)(ii)
41(4)(a) | (1)(a) | 46(1)(a)
41(4)(b) | (4) | 46(4)
41(5) | 46 | 46
41(5) | 46(4) | 46(4)
41(5) | 46(1) | 46(1)
41(5) | 46(4) | 46(4)
41(6) | 63(2) | 63(2)
41(6) | (viii) | 63(2)(a)(viii)
41(6) | (a) | 63(2)(a)"

theorem toParksAndTreesAct_checked : Checked provisions ParksAndTreesAct.provisions toParksAndTreesAct .nil :=
  checked ParksAndTreesAct.sorted (by decide +kernel)

/-- To Sewerage and Drainage Act 1999. -/
noncomputable def toSewerageAndDrainageAct : Tree Ref := refs% "
42(a) | 2 | 2
42(a) | 29 | 29
42(b) | (a) | 24(1)(a)
42(b) | 24(1) | 24(1)
42(c) | (2) | 24(2)
42(c) | 24 | 24
42(d) | 24(3)(a) | 24(3)(a)
42(e) | 24(3)(b) | 24(3)(b)
42(e) | (c) | 24(3)(c)
42(f) | 24(4) | 24(4)
42(g) | (4) | 24(4)
42(g) | 24 | 24
42(g) | 48 | 48
42(h) | 24 | 24
42(h) | 48 | 48
42(h) | 50 | 50
42(i) | 29(1) | 29(1)"

theorem toSewerageAndDrainageAct_checked : Checked provisions SewerageAndDrainageAct.provisions toSewerageAndDrainageAct .nil :=
  checked SewerageAndDrainageAct.sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
46(4) | 16 | 16"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
6(3)(b)(ii) | 7(1)(b) | earlierLaw
46(1)(a) | 2 | earlierLaw
46(1)(a) | 6 | earlierLaw
46(1)(b) | 4 | earlierLaw
46(1)(c) | 4(4) | earlierLaw
46(2) | 10 | earlierLaw
46(2) | 11 | earlierLaw
46(2) | 10(1) | earlierLaw"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

/-- Not settled by the words as printed, so not looked up. -/
noncomputable def unclear : Tree Aside := aside% "
41(3) | 42B | quotedText
41(3) | 42C | quotedText
41(3) | (2) | quotedText
41(3) | (a) | quotedText
41(3) | (b) | quotedText
41(3) | (1) | quotedText
41(3) | (1)(a) | quotedText
41(3) | (b) | quotedText
41(3) | (1)(a) | quotedText
41(3) | (1)(b) | quotedText
41(3) | (1)(a) | quotedText
41(3) | (1)(b) | quotedText
41(3) | 42A(2)(a) | quotedText
41(3) | (b)(i) | quotedText
41(3) | (c)(i) | quotedText
41(3) | 42A(1) | quotedText
41(3) | 42A(2)(a) | quotedText
41(3) | (b)(i) | quotedText
41(3) | (c)(i) | quotedText
41(3) | 42A(1) | quotedText
41(3) | 42A(1) | quotedText
41(3) | (1) | quotedText
41(3) | (1) | quotedText
41(3) | 46A | quotedText
41(3) | (3) | quotedText
41(3) | 42A(2)(a) | quotedText
41(3) | (b)(ii) | quotedText
41(3) | (c)(ii) | quotedText
41(3) | 42A(1) | quotedText
41(3) | 42A(2)(a) | quotedText
41(3) | (b)(ii) | quotedText
41(3) | (c)(ii) | quotedText
41(3) | 42A(1) | quotedText
41(3) | 42A(1) | quotedText
41(3) | (1) | quotedText
41(3) | (1) | quotedText
41(3) | 46A | quotedText
41(3) | (3) | quotedText
41(3) | (2)(a) | quotedText
41(4)(a) | 42A(1) | quotedText
41(4)(b) | (1) | quotedText
41(5) | (2) | quotedText
41(5) | 42B(1) | quotedText
41(5) | 42C(1) | quotedText
41(5) | (1) | quotedText
41(5) | (2) | quotedText
41(5) | 42B(1) | quotedText
41(5) | 42C(1) | quotedText
42(c) | (a) | quotedText
42(c) | (b) | quotedText
42(c) | (c) | quotedText
42(c) | (1) | quotedText
42(c) | (1A) | quotedText
42(c) | (1) | quotedText
42(c) | (1A) | quotedText
42(d) | (1) | quotedText
42(f) | (1) | quotedText
42(g) | (2) | quotedText
42(g) | (5) | quotedText
42(g) | (2) | quotedText
42(g) | (8) | quotedText
42(g) | (5) | quotedText
42(g) | (5) | quotedText
42(g) | (2) | quotedText
42(g) | (8) | quotedText
42(g) | (5) | quotedText
42(g) | (2) | quotedText
42(g) | (5) | quotedText
42(g) | (4) | quotedText
42(h) | (1) | quotedText
42(h) | (1) | quotedText
42(h) | (3) | quotedText
42(h) | (1) | quotedText
42(h) | (1) | quotedText
42(h) | (3) | quotedText
42(h) | (2) | quotedText
44(d) | (1) | quotedText
44(g) | (a) | quotedText
44(g) | (b) | quotedText
44(i) | (3) | quotedText
44(i) | (10) | quotedText
44(i) | (11) | quotedText
44(i) | (4)(a) | quotedText
44(i) | (b) | quotedText
44(i) | (ba) | quotedText
44(i) | (c) | quotedText
44(i) | (8) | quotedText
44(i) | (10) | quotedText
44(i) | (3) | quotedText
44(j) | (9) | quotedText
44(j) | (8)(a) | quotedText
44(l) | (10) | quotedText
44(l) | (9) | quotedText
44(l) | (10) | quotedText"

theorem unclear_placed : Placed provisions unclear := placed (by decide +kernel)

def counts : Counts := ⟨518, 289, 0, 8, 94⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toStateLandsAct.size + toCompaniesAct.size + toLandAcquisitionAct.size + toCrossBorderRailwaysAct.size + toStreetWorksAct.size + toCriminalProcedureCode.size + toSingaporeLandAuthorityAct.size + toPenalCode.size + toLandTitlesAct.size + toParksAndTreesAct.size + toSewerageAndDrainageAct.size + toInterpretationAct.size, 0, outside.size, unclear.size⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toStateLandsAct_checked
#print axioms toCompaniesAct_checked
#print axioms toLandAcquisitionAct_checked
#print axioms toCrossBorderRailwaysAct_checked
#print axioms toStreetWorksAct_checked
#print axioms toCriminalProcedureCode_checked
#print axioms toSingaporeLandAuthorityAct_checked
#print axioms toPenalCode_checked
#print axioms toLandTitlesAct_checked
#print axioms toParksAndTreesAct_checked
#print axioms toSewerageAndDrainageAct_checked
#print axioms toInterpretationAct_checked

end Law.StateLandsProtectionAct2022
