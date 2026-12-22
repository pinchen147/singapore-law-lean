import Law
import Tables.GamblingDutiesAct2022
import Tables.CasinoControlAct
import Tables.IncomeTaxAct
import Tables.InsolvencyRestructuringAndDissolutionAct
import Tables.InlandRevenueAuthorityOfSingaporeAct
import Tables.TownCouncilsAct
import Tables.PenalCode
import Tables.GoodsAndServicesTaxAct
import Tables.PrivateLotteriesAct
import Tables.SingaporeTotalisatorBoardAct
import Tables.InterpretationAct
/-! Gambling Duties Act 2022. Act 1 of 2022. 306 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.GamblingDutiesAct2022

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(1) | 3(5) | 3(5)
2(1) | 4(4) | 4(4)
2(1)(b) | 3(1) | 3(1)
2(1)(b) | (2) | 3(2)
2(1)(b) | (3) | 3(3)
2(1)(b) | (4) | 3(4)
2(1)(b) | 32 | 32
2(1)(b) | 33(1) | 33(1)
2(1)(b) | 4 | 4
2(1)(b)(ii) | 13 | 13
2(1)(b) | 45 | 45
2(1)(d) | 22 | 22
2(1)(d) | 23 | 23
2(1)(d) | 22 | 22
2(1)(d) | 23 | 23
2(1)(d) | 5(1) | 5(1)
2(1)(d) | 7 | 7
3(2) | (1) | 3(1)
3(3) | (1) | 3(1)
3(4) | (1) | 3(1)
3(4) | (2) | 3(2)
3(4) | (3) | 3(3)
3(6) | (9) | 3(9)
4(2) | (1) | 4(1)
4(5) | (4) | 4(4)
5(2)(a) | 12 | 12
5(2)(b) | 44 | 44
6(1) | (4) | 6(4)
6(1) | (5) | 6(5)
6(3) | (1) | 6(1)
6(3) | (2) | 6(2)
7(5) | (1) | 7(1)
7(5) | (2) | 7(2)
7(5) | (3) | 7(3)
7(5) | (4) | 7(4)
7(6)(a)(iii) | (3) | 7(3)
7(7)(a) | 12 | 12
7(7)(b) | 20 | 20
7(7)(c) | 44 | 44
8(1)(c) | (a) | 8(1)(a)
8(1)(c) | (b) | 8(1)(b)
8(1)(c) | 22 | 22
8(1)(c) | 23 | 23
8(1)(d) | (4) | 8(4)
8(2)(c) | 22 | 22
8(2)(c) | 23 | 23
8(2)(d) | (4) | 8(4)
8(3) | 9(4) | 9(4)
8(3)(b) | (4) | 8(4)
8(4) | (1)(c) | 8(1)(c)
8(4) | (2)(c) | 8(2)(c)
8(4) | (3)(a) | 8(3)(a)
8(5) | 12 | 12
9(1) | (5) | 9(5)
9(1)(a)(i) | 22 | 22
9(1)(a)(i) | 23 | 23
9(1)(a)(ii) | 24 | 24
9(1)(b) | 24 | 24
9(2) | (5) | 9(5)
9(2)(b) | 10(1) | 10(1)
9(2)(b) | (a) | 9(2)(a)
9(2)(b) | (1) | 9(1)
9(2)(c) | 10(5)(b) | 10(5)(b)
9(3) | (1) | 9(1)
9(3) | (2) | 9(2)
9(3) | 22 | 22
9(4) | (1) | 9(1)
9(4) | (2) | 9(2)
9(5) | (1) | 9(1)
9(5) | (2) | 9(2)
9(6) | (5) | 9(5)
10(1) | 9(4) | 9(4)
10(1) | 9(1) | 9(1)
10(1) | (2)(a) | 9(2)(a)
10(2) | (1) | 10(1)
10(2)(a) | 9(1) | 9(1)
10(2)(a) | (2)(a) | 9(2)(a)
10(3) | (1) | 10(1)
10(4) | (3) | 10(3)
10(5) | (4) | 10(4)
10(5)(a) | (3) | 10(3)
10(7) | (5) | 10(5)
10(8) | (3) | 10(3)
11(2) | (1) | 11(1)
11(3) | (2)(c) | 11(2)(c)
12(2) | (1) | 12(1)
12(2) | (1) | 12(1)
12(3) | (2) | 12(2)
13 | 8 | 8
13 | 11 | 11
13 | 14 | 14
14(1) | (2) | 14(2)
14(1) | 8 | 8
14(1) | 11 | 11
14(1)(b) | 8 | 8
14(1)(b) | 11 | 11
16 | 8 | 8
16 | 11 | 11
19(1) | (2) | 19(2)
20(2) | (1) | 20(1)
20(2)(a) | (1) | 20(1)
20(2)(b) | (1) | 20(1)
20(3) | (2) | 20(2)
20(3) | (1) | 20(1)
20(5) | (1) | 20(1)
20(5)(a) | (1) | 20(1)
20(6) | (5) | 20(5)
20(7)(b) | (2) | 20(2)
20(9)(b) | (c) | 20(9)(c)
20(9)(c) | (b) | 20(9)(b)
20(9)(c) | (b) | 20(9)(b)
20(9)(c) | (a) | 20(9)(a)
20(9)(d) | (a) | 20(9)(a)
20(9)(e) | (b) | 20(9)(b)
21(1) | 7(3) | 7(3)
21(2)(a) | 22 | 22
21(2)(a) | 23 | 23
21(2)(a) | 24 | 24
21(3)(b) | (a) | 21(3)(a)
21(3)(c) | (a) | 21(3)(a)
22(1)(b) | 21(4) | 21(4)
22(1)(d) | 24 | 24
22(2) | 21(4) | 21(4)
22(2) | 24 | 24
23(2) | (1) | 23(1)
24(1)(b) | (a) | 24(1)(a)
24(1)(c) | (a) | 24(1)(a)
24(1)(c) | 22 | 22
24(2) | (1) | 24(1)
25(1)(b) | (2) | 25(2)
25(2) | (1) | 25(1)
25(3) | (2)(e) | 25(2)(e)
25(4) | (2)(f) | 25(2)(f)
25(6) | 26 | 26
26(2) | (1) | 26(1)
26(3) | (1) | 26(1)
26(3) | (2) | 26(2)
26(3) | 25(2)(g) | 25(2)(g)
26(4) | (2) | 26(2)
26(4) | 25(2)(g) | 25(2)(g)
26(5) | (4) | 26(4)
26(6) | (1) | 26(1)
27(1)(a) | 22 | 22
27(1)(a) | 23 | 23
27(1)(b) | 22 | 22
27(1)(b) | 23 | 23
27(1)(b) | 21(4) | 21(4)
27(2)(a) | 24 | 24
27(3) | (1) | 27(1)
27(3) | (2) | 27(2)
28(1)(a) | 22 | 22
28(1)(a) | 23 | 23
28(2)(a) | 24 | 24
28(3) | (1) | 28(1)
28(3) | (2) | 28(2)
28(3) | (4) | 28(4)
28(4) | (3) | 28(3)
28(4) | (1) | 28(1)
28(4) | (2) | 28(2)
29(1)(a) | 26(1) | 26(1)
29(1)(a) | (2) | 26(2)
29(2) | (1) | 29(1)
29(3) | (1) | 29(1)
29(3) | 26(1) | 26(1)
29(3) | (2) | 26(2)
29(4) | 26(1) | 26(1)
30(1)(c) | (2) | 30(2)
30(2) | (1) | 30(1)
30(2) | (1) | 30(1)
33(3) | (2) | 33(2)
38(3) | (2) | 38(2)
38(5) | (2) | 38(2)
39(3) | (2) | 39(2)
39(5) | (2) | 39(2)
39(6) | 38 | 38
41(1) | (3) | 41(3)
44(2) | (1) | 44(1)
52(1) | 46(3) | 46(3)
52(2) | 49 | 49
52(3) | 49 | 49
52(3)(a) | 49 | 49
52(4) | 49(1) | 49(1)
52(5) | 49(1) | 49(1)
52(6) | 51 | 51
52(6)(c) | 32 | 32
52(6)(c) | 51 | 51
52(7) | 51 | 51
52(8) | 51 | 51
52(9) | (12) | 52(12)
52(11) | (9) | 52(9)
52(11) | (10) | 52(10)
52(11)(a) | 49 | 49
52(11)(b) | 51 | 51"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Casino Control Act 2006. -/
noncomputable def toCasinoControlAct : Tree Ref := refs% "
2(1)(b) | 49 | 49
2(1)(b) | 49 | 49
3(5)(b) | 49 | 49
4(4)(b) | 49 | 49
46(1) | 41(1) | 41(1)
46(1) | 2(2) | 2(2)
46(2) | 42(1) | 42(1)
46(2) | 2(2) | 2(2)
46(2) | 41(1) | 41(1)
46(3) | 143(1) | 143(1)
46(3) | (b) | 143(1)(b)
46(4) | 146 | 146
46(4)(a) | (2)(a) | 146(2)(a)
46(4)(b) | (2)(b) | 146(2)(b)
46(4)(c) | (3) | 146(3)
46(4)(c) | 146C | 146C
46(4)(c) | 146D | 146D
46(4)(c) | 146E | 146E
46(4)(c) | 146B | 146B
46(4)(d) | (6) | 146(6)
46(5) | 150A | 150A
46(5) | (8) | 150A(8)"

theorem toCasinoControlAct_checked : Checked provisions CasinoControlAct.provisions toCasinoControlAct .nil :=
  checked CasinoControlAct.sorted (by decide +kernel)

/-- To Income Tax Act 1947. -/
noncomputable def toIncomeTaxAct : Tree Ref := refs% "
17(2) | 89(1) | 89(1)
17(2) | (2) | 89(2)
17(2) | (3) | 89(3)
17(2) | (4) | 89(4)
25(5) | 65K | 65K
25(5) | 65A | 65A
25(5) | 65B | 65B
43 | 6 | 6"

theorem toIncomeTaxAct_checked : Checked provisions IncomeTaxAct.provisions toIncomeTaxAct .nil :=
  checked IncomeTaxAct.sorted (by decide +kernel)

/-- To Insolvency, Restructuring and Dissolution Act 2018. -/
noncomputable def toInsolvencyRestructuringAndDissolutionAct : Tree Ref := refs% "
18(1)(b) | 352 | 352
18(2)(b) | 203 | 203"

theorem toInsolvencyRestructuringAndDissolutionAct_checked : Checked provisions InsolvencyRestructuringAndDissolutionAct.provisions toInsolvencyRestructuringAndDissolutionAct .nil :=
  checked InsolvencyRestructuringAndDissolutionAct.sorted (by decide +kernel)

/-- To Inland Revenue Authority of Singapore Act 1992. -/
noncomputable def toInlandRevenueAuthorityOfSingaporeAct : Tree Ref := refs% "
20(9)(c) | 9 | 9
46(5) | 9 | 9
48(1) | 6(1) | 6(1)
48(1) | (a) | 6(1)(a)
48(2) | 28 | 28
48(2) | 31 | 31
48(2) | 31 | 31
48(2) | Third | Sch3
48(3) | Third | Sch3
48(4) | Fourth | Sch4"

theorem toInlandRevenueAuthorityOfSingaporeAct_checked : Checked provisions InlandRevenueAuthorityOfSingaporeAct.provisions toInlandRevenueAuthorityOfSingaporeAct .nil :=
  checked InlandRevenueAuthorityOfSingaporeAct.sorted (by decide +kernel)

/-- To Town Councils Act 1988. -/
noncomputable def toTownCouncilsAct : Tree Ref := refs% "
33(1)(c) | 4 | 4"

theorem toTownCouncilsAct_checked : Checked provisions TownCouncilsAct.provisions toTownCouncilsAct .nil :=
  checked TownCouncilsAct.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
38(4)(a) | 5 | Chap5
38(4)(a) | 5A | Chap5A
39(4)(a) | 5 | Chap5
39(4)(a) | 5A | Chap5A"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Goods and Services Tax Act 1993. -/
noncomputable def toGoodsAndServicesTaxAct : Tree Ref := refs% "
47(1) | 35 | 35
47(1)(a) | (1) | 35(1)
47(1)(b) | (3) | 35(3)
47(2) | Third | Sch3"

theorem toGoodsAndServicesTaxAct_checked : Checked provisions GoodsAndServicesTaxAct.provisions toGoodsAndServicesTaxAct .nil :=
  checked GoodsAndServicesTaxAct.sorted (by decide +kernel)

/-- To Private Lotteries Act 2011. -/
noncomputable def toPrivateLotteriesAct : Tree Ref := refs% "
49(1) | 2 | 2
49(2) | 3 | 3
49(2) | (1) | 3(1)
49(3) | 5 | 5
49(3) | 6 | 6
49(3) | 11 | 11
49(3) | 12 | 12
49(3) | 13 | 13
49(3) | 14 | 14
49(3) | 15 | 15
49(3) | 16 | 16
49(3) | 17 | 17
49(3) | 18 | 18
49(3) | 19 | 19
49(3) | 20 | 20
49(3) | 22 | 22
49(4) | 29 | 29
49(4) | (1) | 29(1)
49(5) | 31(2) | 31(2)
49(6) | 32 | 32
49(6)(a) | (2) | 32(2)
49(6)(b) | (3) | 32(3)
52(2) | 12 | 12
52(2) | 13 | 13
52(2) | 14 | 14
52(2) | 15 | 15
52(2) | 16 | 16
52(2) | 17 | 17
52(2) | 18 | 18
52(2) | 19 | 19
52(3)(a) | 14(7) | 14(7)
52(4) | 15 | 15
52(5) | 15(7) | 15(7)"

theorem toPrivateLotteriesAct_checked : Checked provisions PrivateLotteriesAct.provisions toPrivateLotteriesAct .nil :=
  checked PrivateLotteriesAct.sorted (by decide +kernel)

/-- To Singapore Totalisator Board Act 1987. -/
noncomputable def toSingaporeTotalisatorBoardAct : Tree Ref := refs% "
50 | 12(1) | 12(1)"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def toSingaporeTotalisatorBoardActMissing : Tree Ref := refs% "
50 | 12(1) | 12(1) | text being amended"

theorem toSingaporeTotalisatorBoardAct_checked : Checked provisions SingaporeTotalisatorBoardAct.provisions toSingaporeTotalisatorBoardAct toSingaporeTotalisatorBoardActMissing :=
  checked SingaporeTotalisatorBoardAct.sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
52(14) | 16 | 16"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
52(3)(b) | 14(7) | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

/-- Not settled by the words as printed, so not looked up. -/
noncomputable def unclear : Tree Aside := aside% "
46(4)(c) | (2) | quotedText
46(4)(c) | (3) | quotedText
46(4)(c) | (2) | quotedText
46(4)(c) | (3) | quotedText
46(4)(c) | (3) | quotedText
46(4)(c) | (3A) | quotedText
46(4)(c) | (3A) | quotedText
46(4)(c) | (3B) | quotedText
46(4)(c) | (3) | quotedText
46(4)(c) | (3A) | quotedText
46(5) | (c) | quotedText
46(5) | (b) | quotedText
46(5) | (b) | quotedText
46(5) | (a) | quotedText
46(5) | (a) | quotedText
46(5) | (b) | quotedText
47(2) | 12 | quotedText
48(2) | (g) | quotedText
48(2) | (1) | quotedText
48(2) | (1) | quotedText
48(2) | (6) | quotedText
48(2) | (4) | quotedText
48(2) | (1) | quotedText
49(6)(b) | (1) | quotedText
49(6)(b) | (2) | quotedText
49(6)(b) | (1) | quotedText"

theorem unclear_placed : Placed provisions unclear := placed (by decide +kernel)

def counts : Counts := ⟨551, 279, 1, 1, 26⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toCasinoControlAct.size + toIncomeTaxAct.size + toInsolvencyRestructuringAndDissolutionAct.size + toInlandRevenueAuthorityOfSingaporeAct.size + toTownCouncilsAct.size + toPenalCode.size + toGoodsAndServicesTaxAct.size + toPrivateLotteriesAct.size + toSingaporeTotalisatorBoardAct.size + toInterpretationAct.size, toSingaporeTotalisatorBoardActMissing.size, outside.size, unclear.size⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toCasinoControlAct_checked
#print axioms toIncomeTaxAct_checked
#print axioms toInsolvencyRestructuringAndDissolutionAct_checked
#print axioms toInlandRevenueAuthorityOfSingaporeAct_checked
#print axioms toTownCouncilsAct_checked
#print axioms toPenalCode_checked
#print axioms toGoodsAndServicesTaxAct_checked
#print axioms toPrivateLotteriesAct_checked
#print axioms toSingaporeTotalisatorBoardAct_checked
#print axioms toInterpretationAct_checked

end Law.GamblingDutiesAct2022
