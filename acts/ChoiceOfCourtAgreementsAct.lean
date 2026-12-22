import Law
import Tables.ChoiceOfCourtAgreementsAct
import Tables.SupremeCourtOfJudicatureAct
import Tables.FamilyJusticeAct
/-! Choice of Court Agreements Act 2016. 2020 Revised Edition. 62 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.ChoiceOfCourtAgreementsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
4(1) | 2 | Part2
4(2) | 3 | Part3
8 | 9 | 9
8 | 10 | 10
8 | 22 | 22
9(4) | 22 | 22
9(5) | (2) | 9(2)
9(5) | (4)(a) | 9(4)(a)
9(5) | (2) | 9(2)
9(5) | (4)(a) | 9(4)(a)
11(2) | (1) | 11(1)
11(3) | (1) | 11(1)
11(3) | (2) | 11(2)
11(3) | 22 | 22
11(4) | (1) | 11(1)
11(4) | (2) | 11(2)
14 | 13(1) | 13(1)
14 | 22 | 22
15(1) | 13(1) | 13(1)
15(1)(f) | 22 | 22
15(2) | 13(1) | 13(1)
15(3) | 13(1) | 13(1)
15(3) | (2) | 15(2)
15(3)(a) | (2)(a) | 15(2)(a)
15(3)(b) | (2)(b) | 15(2)(b)
15(4)(c) | 13(1) | 13(1)
16(1) | 13(1) | 13(1)
16(2) | (1) | 16(1)
17(1) | 9(2) | 9(2)
17(1) | 9(4)(a) | 9(4)(a)
17(1) | 13(1) | 13(1)
17(2) | (3) | 17(3)
17(2) | 9(2) | 9(2)
17(2) | 13(1) | 13(1)
17(3) | (2) | 17(2)
17(3) | 13(1) | 13(1)
17(4) | 9(4)(a) | 9(4)(a)
17(4) | 13(1) | 13(1)
17(5) | (3) | 17(3)
17(5) | (4) | 17(4)
17(5) | 14 | 14
17(5) | 15 | 15
17(5) | 16 | 16
17(5) | 13(1) | 13(1)
17(5) | (3) | 17(3)
17(6) | 9(2) | 9(2)
17(6) | 9(2) | 9(2)
17(6) | 9(4)(a) | 9(4)(a)
17(6) | 9(4)(a) | 9(4)(a)
18(b) | 16 | 16
19 | 13 | 13
19 | 17 | 17
20(2)(a)(ii) | (i) | 20(2)(a)(i)
20(3) | (1) | 20(1)
20(4) | (1) | 20(1)
22(2) | (1) | 22(1)
22(3) | 23 | 23
23(3) | (1) | 23(1)
23(3) | (2) | 23(2)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Supreme Court of Judicature Act 1969. -/
noncomputable def toSupremeCourtOfJudicatureAct : Tree Ref := refs% "
23(1) | 80(3) | 80(3)"

theorem toSupremeCourtOfJudicatureAct_checked : Checked provisions SupremeCourtOfJudicatureAct.provisions toSupremeCourtOfJudicatureAct .nil :=
  checked SupremeCourtOfJudicatureAct.sorted (by decide +kernel)

/-- To Family Justice Act 2014. -/
noncomputable def toFamilyJusticeAct : Tree Ref := refs% "
23(2) | 46(1) | 46(1)"

theorem toFamilyJusticeAct_checked : Checked provisions FamilyJusticeAct.provisions toFamilyJusticeAct .nil :=
  checked FamilyJusticeAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
2(1)(b)(ii) | 30(1) | treaty"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨192, 61, 0, 1, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toSupremeCourtOfJudicatureAct.size + toFamilyJusticeAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toSupremeCourtOfJudicatureAct_checked
#print axioms toFamilyJusticeAct_checked

end Law.ChoiceOfCourtAgreementsAct
