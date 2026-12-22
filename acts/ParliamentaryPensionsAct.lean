import Law
import Tables.ParliamentaryPensionsAct
import Tables.ConstitutionOfTheRepublicOfSingapore
/-! Parliamentary Pensions Act 1978. 2020 Revised Edition. 48 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.ParliamentaryPensionsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(1)(c)(ii) | (c) | 2(1)(c)
2(2) | (1) | 2(1)
2A(2)(b) | 3 | 3
3(3) | (2) | 3(2)
3(4) | 13 | 13
3(4) | 15 | 15
3(4) | (2) | 3(2)
3(5) | (2) | 3(2)
3(5) | (3) | 3(3)
3(6) | (4) | 3(4)
4(1) | 3 | 3
4(3) | (2) | 4(2)
4(4) | 13 | 13
4(4) | 15 | 15
4(5) | (2) | 4(2)
4(5) | (3) | 4(3)
5(1)(c) | 4 | 4
5(2) | (1) | 5(1)
5(3) | 13 | 13
5(3) | 15 | 15
5(3) | 4 | 4
5(3) | (1) | 5(1)
5(3)(b) | 4 | 4
5(4) | 4 | 4
5(4)(d) | 4 | 4
7(1)(a)(i) | 4 | 4
7(1)(b) | 2A(2)(b) | 2A(2)(b)
7(1)(b)(i) | 3 | 3
7(1)(c) | 4 | 4
7(1)(c)(i) | 4 | 4
7(2) | (1) | 7(1)
7(5) | (1) | 7(1)
13(3) | (2) | 13(2)
14 | 13 | 13
15(4) | (3) | 15(3)
17(3) | (2) | 17(2)
18(2)(a) | (1)(a) | 18(1)(a)
18(2)(b) | (1)(b) | 18(1)(b)
18(3) | 3 | 3
18(3) | 4 | 4
18(3) | 3 | 3
18(3) | 3 | 3
18(3) | 4 | 4"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Constitution of the Republic of Singapore. -/
noncomputable def toConstitutionOfTheRepublicOfSingapore : Tree Ref := refs% "
2(1) | 39(1)(a) | 39(1)(a)
2(1) | (b) | 39(1)(b)
2(1) | (c) | 39(1)(c)"

theorem toConstitutionOfTheRepublicOfSingapore_checked : Checked provisions ConstitutionOfTheRepublicOfSingapore.provisions toConstitutionOfTheRepublicOfSingapore .nil :=
  checked ConstitutionOfTheRepublicOfSingapore.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
2A(2)(b) | 6 | earlierVersion
18(4) | 10 | earlierLaw"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨108, 46, 0, 2, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toConstitutionOfTheRepublicOfSingapore.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toConstitutionOfTheRepublicOfSingapore_checked

end Law.ParliamentaryPensionsAct
