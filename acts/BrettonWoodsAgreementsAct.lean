import Law
import Tables.BrettonWoodsAgreementsAct
import Tables.MonetaryAuthorityOfSingaporeAct
import Tables.ConstitutionOfTheRepublicOfSingapore
/-! Bretton Woods Agreements Act 1966. 2020 Revised Edition. 60 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.BrettonWoodsAgreementsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 4 | 4
Sch1 | 9 | 9
Sch1:4 | 5 | Sch1:5
Sch1:6 | 5 | Sch1:5
Sch1:7 | 8(a) | Sch1:8(a)
Sch1:7 | (b) | Sch1:8(b)
Sch1:8 | 7 | Sch1:7
Sch2 | 7 | 7
Sch2 | 9 | 9
Sch2:5 | 6(d) | Sch2:6(d)
Sch2:5 | (e) | Sch2:6(e)
Sch2:6 | 2 | Sch2:2
Sch2:6(b) | 4 | Sch2:4
Sch2:6(c) | 5 | Sch2:5
4(1) | First | Sch1
5(1)(a) | 4 | 4
5(1)(b) | 1 | 1
6(c) | 8 | 8
6(d) | 9 | 9
6A(1) | (2) | 6A(2)
6A(1) | (3) | 6A(3)
6A(1) | (4) | 6A(4)
6A(2) | (1) | 6A(1)
6A(3) | (1) | 6A(1)
6A(3) | (2)(d) | 6A(2)(d)
6A(4) | (1) | 6A(1)
7(1) | Second | Sch2
7(4) | 12 | 12
9 | First | Sch1
9 | Second | Sch2
11(2) | (1) | 11(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Monetary Authority of Singapore Act 1970. -/
noncomputable def toMonetaryAuthorityOfSingaporeAct : Tree Ref := refs% "
3(b) | 3 | 3"

theorem toMonetaryAuthorityOfSingaporeAct_checked : Checked provisions MonetaryAuthorityOfSingaporeAct.provisions toMonetaryAuthorityOfSingaporeAct .nil :=
  checked MonetaryAuthorityOfSingaporeAct.sorted (by decide +kernel)

/-- To Constitution of the Republic of Singapore. -/
noncomputable def toConstitutionOfTheRepublicOfSingapore : Tree Ref := refs% "
7(4) | 144(1)(b) | 144(1)(b)
9 | 144(1)(b) | 144(1)(b)"

theorem toConstitutionOfTheRepublicOfSingapore_checked : Checked provisions ConstitutionOfTheRepublicOfSingapore.provisions toConstitutionOfTheRepublicOfSingapore .nil :=
  checked ConstitutionOfTheRepublicOfSingapore.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
Sch1 | 2 | treaty
Sch1 | II | treaty
Sch1 | 21 | subsidiary
Sch2 | 1(b) | treaty
Sch2 | II | treaty
Sch2 | 20 | subsidiary
3(b) | 1 | treaty
3(b) | VII | treaty
3(b) | 2 | treaty
3(b) | V | treaty
4(2) | 3 | treaty
4(2) | III | treaty
4(3) | 4 | treaty
4(3) | III | treaty
5(1)(a) | 2 | treaty
5(1)(a) | XX | treaty
5(1)(b) | XX | treaty
6(a) | 3 | treaty
6(a) | V | treaty
6(b) | 7 | treaty
6(b) | V | treaty
7(1) | II | treaty
7(2) | II | treaty
8(a) | 9 | treaty
8(a) | II | treaty"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

/-- Not settled by the words as printed, so not looked up. -/
noncomputable def unclear : Tree Aside := aside% "
7(1) | 2 | noSchedule"

theorem unclear_placed : Placed provisions unclear := placed (by decide +kernel)

def counts : Counts := ⟨85, 34, 0, 25, 1⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toMonetaryAuthorityOfSingaporeAct.size + toConstitutionOfTheRepublicOfSingapore.size, 0, outside.size, unclear.size⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toMonetaryAuthorityOfSingaporeAct_checked
#print axioms toConstitutionOfTheRepublicOfSingapore_checked

end Law.BrettonWoodsAgreementsAct
