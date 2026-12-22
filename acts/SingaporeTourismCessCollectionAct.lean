import Law
import Tables.SingaporeTourismCessCollectionAct
import Tables.SingaporeTourismBoardAct
import Tables.InsolvencyRestructuringAndDissolutionAct
/-! Singapore Tourism (Cess Collection) Act 1972. 2020 Revised Edition. 49 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.SingaporeTourismCessCollectionAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(e) | 5(2) | 5(2)
2(b) | 5 | 5
2(b) | (a) | 2(a)
3(3) | (1) | 3(1)
5(1) | (2) | 5(2)
5(2)(a) | (b) | 2(b)
5(2)(a) | 2 | 2
5(2)(b) | (a) | 5(2)(a)
5(2)(b) | (1) | 5(1)
5(4) | (1) | 5(1)
5(5) | (4)(e) | 5(4)(e)
5(5) | (1) | 5(1)
5(6) | (1) | 5(1)
8(2)(b) | 5 | 5
9(1) | (3) | 9(3)
9(1)(a) | 8(1) | 8(1)
9(1)(b) | 10(3) | 10(3)
9(1)(c) | 5 | 5
9(2)(c) | (b) | 9(2)(b)
9(2)(c) | (1)(c) | 9(1)(c)
9(3)(a) | (1)(a) | 9(1)(a)
9(3)(a) | (b) | 9(1)(b)
9(3)(b) | (1)(c) | 9(1)(c)
9(4) | (1) | 9(1)
9(4) | (2) | 9(2)
9(5)(a) | (b) | 9(5)(b)
10(3) | (4) | 10(4)
10(3) | 8(2) | 8(2)
10(5) | (1) | 10(1)
10(5) | (2) | 10(2)
10(5) | (3) | 10(3)
12(3) | (1) | 12(1)
12(3) | (2) | 12(2)
12(4) | (1) | 12(1)
12(4) | (2) | 12(2)
12(4) | 13 | 13
13(1) | (2) | 13(2)
13(1)(b) | (a) | 13(1)(a)
13(3) | (1) | 13(1)
14(2) | (1) | 14(1)
15(3) | (2) | 15(2)
16(1) | 15 | 15
16(2) | (1) | 16(1)
17 | 10 | 10
20(3) | (2) | 20(2)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Singapore Tourism Board Act 1963. -/
noncomputable def toSingaporeTourismBoardAct : Tree Ref := refs% "
2 | 3 | 3
2 | 17 | 17"

theorem toSingaporeTourismBoardAct_checked : Checked provisions SingaporeTourismBoardAct.provisions toSingaporeTourismBoardAct .nil :=
  checked SingaporeTourismBoardAct.sorted (by decide +kernel)

/-- To Insolvency, Restructuring and Dissolution Act 2018. -/
noncomputable def toInsolvencyRestructuringAndDissolutionAct : Tree Ref := refs% "
24(1) | 352 | 352
24(2) | 203 | 203"

theorem toInsolvencyRestructuringAndDissolutionAct_checked : Checked provisions InsolvencyRestructuringAndDissolutionAct.provisions toInsolvencyRestructuringAndDissolutionAct .nil :=
  checked InsolvencyRestructuringAndDissolutionAct.sorted (by decide +kernel)

def counts : Counts := ⟨128, 49, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toSingaporeTourismBoardAct.size + toInsolvencyRestructuringAndDissolutionAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toSingaporeTourismBoardAct_checked
#print axioms toInsolvencyRestructuringAndDissolutionAct_checked

end Law.SingaporeTourismCessCollectionAct
