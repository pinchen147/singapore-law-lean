import Law
import Tables.ChitFundsAct
import Tables.MonetaryAuthorityOfSingaporeAct
import Tables.CompaniesAct
import Tables.InsolvencyRestructuringAndDissolutionAct
/-! Chit Funds Act 1971. 2020 Revised Edition. 73 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.ChitFundsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2 | 24 | 24
2 | 19 | 19
2 | 20 | 20
2 | 7 | 7
2 | 24 | 24
3(3) | (2) | 3(2)
4(2) | (1) | 4(1)
5(2) | (1) | 5(1)
5(4) | (1) | 5(1)
10(2) | (1) | 10(1)
10(4) | (1) | 10(1)
10(4) | (3) | 10(3)
13(4) | (1) | 13(1)
13(4) | (3) | 13(3)
14(2) | (1) | 14(1)
14(3) | (1) | 14(1)
14(4) | (3) | 14(3)
15(1) | 14 | 14
15(2) | (1)(b) | 15(1)(b)
16 | 7(3) | 7(3)
16 | 14 | 14
19 | 24 | 24
20(1)(a) | 24 | 24
20(4) | (1) | 20(1)
22 | 24(3) | 24(3)
24(1) | 23 | 23
24(1)(l) | 31(2) | 31(2)
24(1)(l) | (3) | 31(3)
24(1)(l) | 32(2) | 32(2)
24(2) | (1) | 24(1)
24(2)(d) | (1) | 24(1)
31(1) | 30 | 30
31(1)(a) | 30 | 30
31(2) | 30 | 30
31(4) | (2) | 31(2)
31(4) | 37 | 37
32(1) | 37 | 37
33(1) | 32 | 32
33(2) | 27 | 27
34(2) | (1) | 34(1)
34(3) | (1) | 34(1)
34(4) | (1) | 34(1)
35(2) | (1) | 35(1)
35(3) | (1) | 35(1)
35(3) | 37 | 37
35(4) | (1) | 35(1)
37(b) | 27 | 27
39(1) | 7 | 7
39(2) | 7 | 7
40(1)(a) | 33 | 33
40(1)(e) | 14 | 14
40(2) | 33 | 33
40(3) | (2)(a) | 40(2)(a)
40(3) | (2)(b) | 40(2)(b)
43(3) | (2) | 43(2)
48(2) | (1) | 48(1)
49(3) | (1) | 49(1)
49(3) | (2) | 49(2)
49(5) | (4) | 49(4)
49(6) | (4) | 49(4)
50(1) | 49 | 49
50(2) | (1) | 50(1)
50(3) | (1) | 50(1)
53(2) | 40(2) | 40(2)
59(2) | (1) | 59(1)
59(3) | (1) | 59(1)
61(2) | (1) | 61(1)
61(2)(h) | 24 | 24
61(3) | (1) | 61(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Monetary Authority of Singapore Act 1970. -/
noncomputable def toMonetaryAuthorityOfSingaporeAct : Tree Ref := refs% "
2 | 3 | 3"

theorem toMonetaryAuthorityOfSingaporeAct_checked : Checked provisions MonetaryAuthorityOfSingaporeAct.provisions toMonetaryAuthorityOfSingaporeAct .nil :=
  checked MonetaryAuthorityOfSingaporeAct.sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
12(1) | 6 | 6
49(3) | 205 | 205"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- To Insolvency, Restructuring and Dissolution Act 2018. -/
noncomputable def toInsolvencyRestructuringAndDissolutionAct : Tree Ref := refs% "
54(1)(b) | 141 | 141"

theorem toInsolvencyRestructuringAndDissolutionAct_checked : Checked provisions InsolvencyRestructuringAndDissolutionAct.provisions toInsolvencyRestructuringAndDissolutionAct .nil :=
  checked InsolvencyRestructuringAndDissolutionAct.sorted (by decide +kernel)

def counts : Counts := ⟨281, 73, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toMonetaryAuthorityOfSingaporeAct.size + toCompaniesAct.size + toInsolvencyRestructuringAndDissolutionAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toMonetaryAuthorityOfSingaporeAct_checked
#print axioms toCompaniesAct_checked
#print axioms toInsolvencyRestructuringAndDissolutionAct_checked

end Law.ChitFundsAct
