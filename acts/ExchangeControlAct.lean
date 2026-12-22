import Law
import Tables.ExchangeControlAct
import Tables.SupremeCourtOfJudicatureAct
import Tables.InsolvencyRestructuringAndDissolutionAct
import Tables.CriminalProcedureCode
import Tables.MonetaryAuthorityOfSingaporeAct
import Tables.RegulationOfImportsAndExportsAct
/-! Exchange Control Act 1953. 2020 Revised Edition. 148 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.ExchangeControlAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 2(1) | 2(1)
Sch2 | 32(1) | 32(1)
Sch2 | (9) | 32(9)
Sch3 | 34(2) | 34(2)
Sch3:2 | 3 | Sch3:3
Sch3:3 | 4 | Part4
Sch3:3 | 4(2) | Sch3:4(2)
Sch3:4(2) | 4 | Part4
Sch3:4(2) | (1) | Sch3:4(1)
Sch3:4(3) | (2) | Sch3:4(2)
Sch3:5(1) | 4 | Sch3:4
Sch3:5(3) | (1) | Sch3:5(1)
Sch4 | 35(4) | 35(4)
Sch4:1(1) | 3 | Part3
Sch4:1(2) | 3 | Part3
Sch4:2 | 3 | Part3
Sch4:3(1)(b) | (a) | Sch4:3(1)(a)
Sch4:4(2) | 3 | Sch4:3
Sch4:5(2) | (1) | Sch4:5(1)
Sch4:5(2) | 3 | Part3
Sch4:5(3) | (1) | Sch4:5(1)
Sch5 | 36(1) | 36(1)
Sch5:1(2) | (1) | Sch5:1(1)
Sch5:1(3) | (1) | Sch5:1(1)
Sch5:1(3) | (2) | Sch5:1(2)
Sch5:2(1)(b) | 1 | Sch5:1
Sch5:2(2) | 1 | Sch5:1
Sch5:5(2) | (1) | Sch5:5(1)
Sch5:6(3) | (2) | Sch5:6(2)
Sch5:1(2) | 3 | Sch5:Part3
Sch5:1(1)(a) | 5 | Part5
Sch5:1(2) | 5 | Part5
Sch5:2(b) | 5 | Part5
Sch5:2(c) | 5 | Part5
Sch5:3(1)(a) | 5 | Part5
Sch5:3(1)(b) | 5 | Part5
Sch5:4(1)(a) | 5 | Part5
Sch5:5(1) | 5 | Part5
Sch5:5(2) | 5 | Part5
Sch5:6 | 5 | Part5
Sch5:7 | 5 | Part5
1(3) | (2) | 1(2)
2(1) | 4 | Part4
2(1)(b) | First | Sch1
2(1)(b) | 21 | 21
2(1)(b) | 4 | 4
2(1)(b) | 6 | 6
2(6) | 4 | 4
4(3) | (1) | 4(1)
4(4)(a) | 3(3) | 3(3)
4(7) | (6) | 4(6)
6(5) | (4) | 6(4)
6(5)(a) | 3(3) | 3(3)
7(2) | (1)(c) | 7(1)(c)
8(2) | 2 | Part2
10(3) | (2) | 10(2)
10(4) | (2) | 10(2)
11(1)(d) | (c) | 11(1)(c)
11(2) | (1) | 11(1)
11(2)(a) | (1)(a) | 11(1)(a)
11(2)(b) | (1)(c) | 11(1)(c)
11(2)(b) | (d) | 11(1)(d)
11(2)(b) | (1)(c) | 11(1)(c)
13(b) | (a)(i) | 13(a)(i)
13(b) | (ii) | 13(a)(ii)
14(b) | (a) | 14(a)
15(c) | 13 | 13
15(c) | 14 | 14
17(1) | 18 | 18
17(3) | (2) | 17(2)
17(5) | (4) | 17(4)
17(7) | (6) | 17(6)
17(11) | 18 | 18
18(1) | 17 | 17
18(2) | (1)(a) | 18(1)(a)
18(2) | (1)(a) | 18(1)(a)
18(3) | 17(5)(b) | 17(5)(b)
18(3) | (c) | 17(5)(c)
18(4) | (3) | 18(3)
20(2) | (1) | 20(1)
21(1) | (2) | 21(2)
21(2) | (1) | 21(1)
22(4) | (3) | 22(3)
22(8) | (6) | 22(6)
22(12) | (11) | 22(11)
23(2) | 24 | 24
24(d)(iv) | 6 | 6
24(e) | (d) | 24(d)
25(2) | (1)(a) | 25(1)(a)
25(3) | (1) | 25(1)
25(3) | (2) | 25(2)
25(4) | (1)(b) | 25(1)(b)
26(2) | (1) | 26(1)
26(3) | (1) | 26(1)
26(3)(b) | (a) | 26(3)(a)
27(3) | (1)(a) | 27(1)(a)
27(3) | (b) | 27(1)(b)
27(3) | (c) | 27(1)(c)
27(3) | (2)(a) | 27(2)(a)
27(4) | (3) | 27(3)
27(5) | (3) | 27(3)
27(5) | (4) | 27(4)
28(2) | (1) | 28(1)
29(2) | (1) | 29(1)
29(2) | (1) | 29(1)
30(2) | 20(2) | 20(2)
30(2) | (3) | 20(3)
30(3) | 4 | Part4
31(3) | 20(2) | 20(2)
31(3) | (3) | 20(3)
32(1) | Second | Sch2
32(2) | (1) | 32(1)
32(4) | (3) | 32(3)
32(5) | (3) | 32(3)
32(7) | (6) | 32(6)
32(7) | (3) | 32(3)
32(8) | (6) | 32(6)
32(9) | Second | Sch2
34(1)(a) | 3 | Part3
34(1)(b) | 32(1) | 32(1)
34(2) | (1) | 34(1)
34(2) | Third | Sch3
35(2) | (1) | 35(1)
35(4) | Fourth | Sch4
36(1) | Fifth | Sch5
37(2) | (1) | 37(1)
37(2) | 4 | Part4
38(3) | (2)(c) | 38(2)(c)
38(4) | (3) | 38(3)
40(2) | (1)(c) | 40(1)(c)
40(2) | 4 | Part4
40(2) | (1)(c) | 40(1)(c)
40(3) | (1) | 40(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Supreme Court of Judicature Act 1969. -/
noncomputable def toSupremeCourtOfJudicatureAct : Tree Ref := refs% "
Sch4:3(1)(c) | 80 | 80"

theorem toSupremeCourtOfJudicatureAct_checked : Checked provisions SupremeCourtOfJudicatureAct.provisions toSupremeCourtOfJudicatureAct .nil :=
  checked SupremeCourtOfJudicatureAct.sorted (by decide +kernel)

/-- To Insolvency, Restructuring and Dissolution Act 2018. -/
noncomputable def toInsolvencyRestructuringAndDissolutionAct : Tree Ref := refs% "
Sch4:6 | 311(1) | 311(1)"

theorem toInsolvencyRestructuringAndDissolutionAct_checked : Checked provisions InsolvencyRestructuringAndDissolutionAct.provisions toInsolvencyRestructuringAndDissolutionAct .nil :=
  checked InsolvencyRestructuringAndDissolutionAct.sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
Sch5:1(5) | 1 | Part1
Sch5:3(1) | 3 | Part3
Sch5:9 | 3 | Part2(3)
Sch5:9 | 4 | Part2(4)
Sch5:9 | 5 | Part2(5)
Sch5:9 | 2 | Part2"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def toCriminalProcedureCodeMissing : Tree Ref := refs% "
Sch5:9 | 3 | Part2(3) | text being amended
Sch5:9 | 4 | Part2(4) | text being amended
Sch5:9 | 5 | Part2(5) | text being amended"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode toCriminalProcedureCodeMissing :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

/-- To Monetary Authority of Singapore Act 1970. -/
noncomputable def toMonetaryAuthorityOfSingaporeAct : Tree Ref := refs% "
2(1) | 3 | 3"

theorem toMonetaryAuthorityOfSingaporeAct_checked : Checked provisions MonetaryAuthorityOfSingaporeAct.provisions toMonetaryAuthorityOfSingaporeAct .nil :=
  checked MonetaryAuthorityOfSingaporeAct.sorted (by decide +kernel)

/-- To Regulation of Imports and Exports Act 1995. -/
noncomputable def toRegulationOfImportsAndExportsAct : Tree Ref := refs% "
25(6) | 3(2)(b)(i) | 3(2)(b)(i)"

theorem toRegulationOfImportsAndExportsAct_checked : Checked provisions RegulationOfImportsAndExportsAct.provisions toRegulationOfImportsAndExportsAct .nil :=
  checked RegulationOfImportsAndExportsAct.sorted (by decide +kernel)

/-- Not settled by the words as printed, so not looked up. -/
noncomputable def unclear : Tree Aside := aside% "
Sch5:1(5) | (3) | quotedText
Sch5:1(5) | (3) | quotedText
Sch5:5(2) | 4(a) | quotedText
Sch5:2(a) | 1 | quotedText
Sch5:3(2) | (1) | quotedText"

theorem unclear_placed : Placed provisions unclear := placed (by decide +kernel)

def counts : Counts := ⟨438, 143, 3, 0, 5⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toSupremeCourtOfJudicatureAct.size + toInsolvencyRestructuringAndDissolutionAct.size + toCriminalProcedureCode.size + toMonetaryAuthorityOfSingaporeAct.size + toRegulationOfImportsAndExportsAct.size, toCriminalProcedureCodeMissing.size, 0, unclear.size⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toSupremeCourtOfJudicatureAct_checked
#print axioms toInsolvencyRestructuringAndDissolutionAct_checked
#print axioms toCriminalProcedureCode_checked
#print axioms toMonetaryAuthorityOfSingaporeAct_checked
#print axioms toRegulationOfImportsAndExportsAct_checked

end Law.ExchangeControlAct
