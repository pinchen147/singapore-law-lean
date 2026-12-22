import Law
import Tables.ParliamentPrivilegesImmunitiesAndPowersAct
import Tables.ConstitutionOfTheRepublicOfSingapore
import Tables.ParliamentaryPensionsAct
import Tables.EvidenceAct
import Tables.PenalCode
/-! Parliament (Privileges, Immunities and Powers) Act 1962. 2020 Revised Edition. 55 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.ParliamentPrivilegesImmunitiesAndPowersAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2 | 5 | Part5
4 | 3 | 3
8 | 7 | 7
11A(7) | (6) | 11A(6)
13(3) | (2) | 13(2)
17(1) | 16 | 16
17(1) | (3) | 17(3)
17(2) | (3) | 17(3)
17(3) | (1) | 17(1)
17(3) | (2) | 17(2)
19 | 20 | 20
19 | 21 | 21
20(2) | (1) | 20(1)
20(2) | 3 | 3
20(2) | 5 | 5
20(2) | 6 | 6
20(3) | (2) | 20(2)
21(1) | 20 | 20
21(1)(a) | 20 | 20
21(1)(c) | 5 | Part5
21(2) | (1)(b) | 21(1)(b)
21(2) | 20 | 20
21(2) | 20 | 20
21(3) | (1) | 21(1)
21(3) | 20 | 20
21(4) | (3) | 21(3)
21(5) | (3) | 21(3)
21(6) | 30(2) | 30(2)
25(3) | (2) | 25(2)
26(1) | 13 | 13
26(1) | 25 | 25
26(4) | (3) | 26(3)
27(2) | (1) | 27(1)
27(2) | 21 | 21
29(2) | (1) | 29(1)
30(2) | 21(3) | 21(3)
30(3) | (2) | 30(2)
31(b) | 13 | 13
31(b) | 25 | 25
35(1)(b) | (a) | 35(1)(a)
35(2) | (1)(a) | 35(1)(a)
35(2) | (b) | 35(1)(b)
35(3) | 36(1)(a) | 36(1)(a)
36(1)(a) | 35 | 35
36(1)(b) | 31(d) | 31(d)
36(1)(b) | (o) | 31(o)
36(1)(b) | (p) | 31(p)
36(1)(b) | (q) | 31(q)
37 | 21(1) | 21(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Constitution of the Republic of Singapore. -/
noncomputable def toConstitutionOfTheRepublicOfSingapore : Tree Ref := refs% "
2 | 64(2) | 64(2)
31(r) | 64A | 64A"

theorem toConstitutionOfTheRepublicOfSingapore_checked : Checked provisions ConstitutionOfTheRepublicOfSingapore.provisions toConstitutionOfTheRepublicOfSingapore .nil :=
  checked ConstitutionOfTheRepublicOfSingapore.sorted (by decide +kernel)

/-- To Parliamentary Pensions Act 1978. -/
noncomputable def toParliamentaryPensionsAct : Tree Ref := refs% "
11A(1)(b) | 7 | 7"

theorem toParliamentaryPensionsAct_checked : Checked provisions ParliamentaryPensionsAct.provisions toParliamentaryPensionsAct .nil :=
  checked ParliamentaryPensionsAct.sorted (by decide +kernel)

/-- To Evidence Act 1893. -/
noncomputable def toEvidenceAct : Tree Ref := refs% "
16(3) | 125 | 125
16(3) | 126 | 126"

theorem toEvidenceAct_checked : Checked provisions EvidenceAct.provisions toEvidenceAct .nil :=
  checked EvidenceAct.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
17(3) | 191 | 191"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

def counts : Counts := ⟨198, 55, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toConstitutionOfTheRepublicOfSingapore.size + toParliamentaryPensionsAct.size + toEvidenceAct.size + toPenalCode.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toConstitutionOfTheRepublicOfSingapore_checked
#print axioms toParliamentaryPensionsAct_checked
#print axioms toEvidenceAct_checked
#print axioms toPenalCode_checked

end Law.ParliamentPrivilegesImmunitiesAndPowersAct
