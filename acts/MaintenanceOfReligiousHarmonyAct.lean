import Law
import Tables.MaintenanceOfReligiousHarmonyAct
import Tables.ConstitutionOfTheRepublicOfSingapore
/-! Maintenance of Religious Harmony Act 1990. 2020 Revised Edition. 33 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.MaintenanceOfReligiousHarmonyAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2 | 3 | 3
3(4) | (3) | 3(3)
3(7)(d) | (8) | 3(8)
3(9)(c) | (8) | 3(8)
4(1)(b) | 11 | 11
5(1) | 4(4) | 4(4)
7(1) | 15 | 15
8(1) | (2) | 8(2)
8(2) | (1) | 8(1)
8(6) | (4) | 8(4)
9(1)(a) | (1) | 8(1)
9(1)(a) | 8 | 8
9(1)(b) | (1) | 8(1)
9(1)(b) | 8 | 8
9(1)(b) | (a) | 8(1)(a)
9(2) | (1) | 9(1)
9(6) | (4) | 9(4)
10(1) | 8(4) | 8(4)
10(1) | 9(4) | 9(4)
11(1) | 8 | 8
11(1) | 9 | 9
12(1) | 8 | 8
13(1) | 8 | 8
13(1) | 9 | 9
13(2) | 11 | 11
13(2) | 12 | 12
13(2) | 8 | 8
13(2) | 9 | 9
14(2) | 8 | 8
14(2) | 9 | 9
15 | 8 | 8
15 | 9 | 9"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Constitution of the Republic of Singapore. -/
noncomputable def toConstitutionOfTheRepublicOfSingapore : Tree Ref := refs% "
2 | 7 | Part7"

theorem toConstitutionOfTheRepublicOfSingapore_checked : Checked provisions ConstitutionOfTheRepublicOfSingapore.provisions toConstitutionOfTheRepublicOfSingapore .nil :=
  checked ConstitutionOfTheRepublicOfSingapore.sorted (by decide +kernel)

def counts : Counts := ⟨98, 33, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toConstitutionOfTheRepublicOfSingapore.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toConstitutionOfTheRepublicOfSingapore_checked

end Law.MaintenanceOfReligiousHarmonyAct
