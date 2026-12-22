import Law
import Tables.LegalAidAndAdviceAct
import Tables.LegalProfessionAct
import Tables.InternationalChildAbductionAct
import Tables.InsolvencyRestructuringAndDissolutionAct
import Tables.SupremeCourtOfJudicatureAct
import Tables.FamilyJusticeAct
/-! Legal Aid and Advice Act 1995. 2020 Revised Edition. 116 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.LegalAidAndAdviceAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 5(1) | 5(1)
Sch | (2) | 5(2)
Sch | (3) | 5(3)
2 | 5(1) | 5(1)
2 | (2) | 5(2)
2 | 3 | 3
2 | 8 | 8
2 | 20 | 20
3(3)(b) | (a) | 3(3)(a)
3(4)(b) | (3) | 3(3)
4(2) | (1) | 4(1)
4(3) | (4) | 4(4)
4(6) | 8 | 8
5(1) | 1 | Sch:Part1
5(1) | the Schedule | Sch
5(1) | 2 | Sch:Part2
5(1) | the Schedule | Sch
5(2) | (1) | 5(1)
5(2) | 2 | Sch:Part2
5(2) | the Schedule | Sch
5(3) | 2 | Sch:Part2
5(3) | the Schedule | Sch
5(3) | (1) | 5(1)
5(3)(a) | 2 | Sch:Part2
5(3)(a) | the Schedule | Sch
5(3)(a) | (1) | 5(1)
6(4)(a) | 7 | 7
6(4)(a) | 8(1)(b) | 8(1)(b)
6(4)(a) | (2)(c) | 8(2)(c)
6(4)(b) | 8(1)(a) | 8(1)(a)
6(4)(b) | (2)(b) | 8(2)(b)
6(5) | (4) | 6(4)
6(7) | (6) | 6(6)
7(d) | 4 | 4
7(f) | (a) | 7(a)
7(f) | (e) | 7(e)
8(1)(b)(ii) | 4 | 4
8(2) | (1) | 8(1)
8(4)(b) | (1) | 8(1)
8(4)(b) | (2) | 8(2)
8(5) | (4)(b) | 8(4)(b)
8(6) | (5) | 8(5)
8(6)(b) | (4)(b) | 8(4)(b)
8(7) | (5) | 8(5)
10(1) | (2) | 10(2)
10(2) | (1) | 10(1)
10(3) | (2) | 10(2)
10(4) | (3)(a) | 10(3)(a)
11(2) | (1) | 11(1)
11(2) | 4 | 4
12(1) | 4 | 4
12(5) | 13 | 13
12(5) | 22A | 22A
12(6)(a) | 22A(3) | 22A(3)
12(6)(e) | (4) | 12(4)
13(2) | (1) | 13(1)
13(2)(b) | 22A(1) | 22A(1)
13(3) | (2)(a) | 13(2)(a)
13(3) | (b) | 13(2)(b)
13(3) | (1) | 13(1)
13(4) | (1) | 13(1)
13(6) | (4) | 13(4)
14(1) | (3) | 14(3)
14(2) | (1) | 14(1)
14(3) | (1) | 14(1)
14(4) | (1) | 14(1)
14(5)(a) | 12(4)(a) | 12(4)(a)
14(5)(a) | (b) | 12(4)(b)
14(5)(b) | 13(3) | 13(3)
14(6) | (1) | 14(1)
14(6) | (5) | 14(5)
16(2) | (1) | 16(1)
16(4) | (3) | 16(3)
16(5) | (1) | 16(1)
16(5) | (2) | 16(2)
16(5) | (3) | 16(3)
16(5) | (4) | 16(4)
16(5)(b) | 12(4)(a) | 12(4)(a)
16(5)(b) | (b) | 12(4)(b)
16(5)(c) | 13(3) | 13(3)
16(6) | (5)(b) | 16(5)(b)
16(6) | (c) | 16(5)(c)
17(2) | (1) | 17(1)
17(3) | (2) | 17(2)
17(3) | (1) | 17(1)
17(3)(d) | (a) | 17(3)(a)
17(3)(d) | (b) | 17(3)(b)
17(3)(d) | (c) | 17(3)(c)
17(4) | (2)(a) | 17(2)(a)
18(1)(b) | 8 | 8
18(2) | (1) | 18(1)
18(3) | (1) | 18(1)
20(2) | (1) | 20(1)
20(2)(a) | 4 | 4
22(2) | (1) | 22(1)
22A(2) | (1) | 22A(1)
22A(2) | (1) | 22A(1)
22A(2)(a) | 6(5) | 6(5)
22A(4) | (3) | 22A(3)
22A(4)(b) | 14 | 14
22A(4)(b) | 16 | 16
22A(5) | (3) | 22A(3)
22A(5) | (4)(b) | 22A(4)(b)
22A(6) | (1) | 22A(1)
23(2) | (1) | 23(1)
23(6) | 19 | 19"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Legal Profession Act 1966. -/
noncomputable def toLegalProfessionAct : Tree Ref := refs% "
3(2) | 2 | 2"

theorem toLegalProfessionAct_checked : Checked provisions LegalProfessionAct.provisions toLegalProfessionAct .nil :=
  checked LegalProfessionAct.sorted (by decide +kernel)

/-- To International Child Abduction Act 2010. -/
noncomputable def toInternationalChildAbductionAct : Tree Ref := refs% "
4(1)(a) | 4 | Part4
4(1)(b) | 4 | Part4
4(1)(c) | 4 | Part4
4(7) | 4 | Part4"

theorem toInternationalChildAbductionAct_checked : Checked provisions InternationalChildAbductionAct.provisions toInternationalChildAbductionAct .nil :=
  checked InternationalChildAbductionAct.sorted (by decide +kernel)

/-- To Insolvency, Restructuring and Dissolution Act 2018. -/
noncomputable def toInsolvencyRestructuringAndDissolutionAct : Tree Ref := refs% "
12(4)(d) | 449 | 449"

theorem toInsolvencyRestructuringAndDissolutionAct_checked : Checked provisions InsolvencyRestructuringAndDissolutionAct.provisions toInsolvencyRestructuringAndDissolutionAct .nil :=
  checked InsolvencyRestructuringAndDissolutionAct.sorted (by decide +kernel)

/-- To Supreme Court of Judicature Act 1969. -/
noncomputable def toSupremeCourtOfJudicatureAct : Tree Ref := refs% "
19(a) | 80(3) | 80(3)
19(a) | 80 | 80"

theorem toSupremeCourtOfJudicatureAct_checked : Checked provisions SupremeCourtOfJudicatureAct.provisions toSupremeCourtOfJudicatureAct .nil :=
  checked SupremeCourtOfJudicatureAct.sorted (by decide +kernel)

/-- To Family Justice Act 2014. -/
noncomputable def toFamilyJusticeAct : Tree Ref := refs% "
19(b) | 46(1) | 46(1)
19(b) | 46 | 46"

theorem toFamilyJusticeAct_checked : Checked provisions FamilyJusticeAct.provisions toFamilyJusticeAct .nil :=
  checked FamilyJusticeAct.sorted (by decide +kernel)

def counts : Counts := ⟨249, 116, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toLegalProfessionAct.size + toInternationalChildAbductionAct.size + toInsolvencyRestructuringAndDissolutionAct.size + toSupremeCourtOfJudicatureAct.size + toFamilyJusticeAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toLegalProfessionAct_checked
#print axioms toInternationalChildAbductionAct_checked
#print axioms toInsolvencyRestructuringAndDissolutionAct_checked
#print axioms toSupremeCourtOfJudicatureAct_checked
#print axioms toFamilyJusticeAct_checked

end Law.LegalAidAndAdviceAct
