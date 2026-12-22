import Law
import Tables.ParliamentaryPensionsAbolitionAct
import Tables.ConstitutionOfTheRepublicOfSingapore
import Tables.ParliamentaryPensionsAct
import Tables.ParliamentPrivilegesImmunitiesAndPowersAct
import Tables.PensionFundAct
import Tables.PublicServiceMonthlyVariableComponentAndNonPensionableAnnualAllowanceAct
/-! Parliamentary Pensions (Abolition) Act 2012. 2020 Revised Edition. 27 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.ParliamentaryPensionsAbolitionAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 5(2) | 5(2)
Sch:3(2) | (1) | Sch:3(1)
Sch:3(3) | (1) | Sch:3(1)
Sch:4(3) | (2) | Sch:4(2)
1(1) | 5 | 5
1(1) | 6 | 6
1(1) | the Schedule | Sch
1(2) | 5 | 5
1(2) | 6 | 6
1(2) | the Schedule | Sch
5(2) | the Schedule | Sch
6(2)(a) | (a) | 2(a)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Constitution of the Republic of Singapore. -/
noncomputable def toConstitutionOfTheRepublicOfSingapore : Tree Ref := refs% "
2(a) | 39(1)(a) | 39(1)(a)
2(b) | 39(1)(b) | 39(1)(b)
2(c) | 39(1)(c) | 39(1)(c)"

theorem toConstitutionOfTheRepublicOfSingapore_checked : Checked provisions ConstitutionOfTheRepublicOfSingapore.provisions toConstitutionOfTheRepublicOfSingapore .nil :=
  checked ConstitutionOfTheRepublicOfSingapore.sorted (by decide +kernel)

/-- To Parliamentary Pensions Act 1978. -/
noncomputable def toParliamentaryPensionsAct : Tree Ref := refs% "
4(1)(a) | 3 | 3
4(2)(a) | 4 | 4
4(3) | 4 | 4
4(3) | 5 | 5
4(3)(b) | 4 | 4
4(4) | 13 | 13
4(4) | 15 | 15"

theorem toParliamentaryPensionsAct_checked : Checked provisions ParliamentaryPensionsAct.provisions toParliamentaryPensionsAct .nil :=
  checked ParliamentaryPensionsAct.sorted (by decide +kernel)

/-- To Parliament (Privileges, Immunities and Powers) Act 1962. -/
noncomputable def toParliamentPrivilegesImmunitiesAndPowersAct : Tree Ref := refs% "
6(1) | 11A(1) | 11A(1)
6(1) | (b) | 11A(1)(b)"

theorem toParliamentPrivilegesImmunitiesAndPowersAct_checked : Checked provisions ParliamentPrivilegesImmunitiesAndPowersAct.provisions toParliamentPrivilegesImmunitiesAndPowersAct .nil :=
  checked ParliamentPrivilegesImmunitiesAndPowersAct.sorted (by decide +kernel)

/-- To Pension Fund Act 1995. -/
noncomputable def toPensionFundAct : Tree Ref := refs% "
6(2)(a) | 2 | 2
6(2)(b) | the Schedule | Sch"

theorem toPensionFundAct_checked : Checked provisions PensionFundAct.provisions toPensionFundAct .nil :=
  checked PensionFundAct.sorted (by decide +kernel)

/-- To Public Service (Monthly Variable Component and Non-Pensionable Annual Allowance) Act 1988. -/
noncomputable def toPublicServiceMonthlyVariableComponentAndNonPensionableAnnualAllowanceAct : Tree Ref := refs% "
6(3) | 4 | 4"

theorem toPublicServiceMonthlyVariableComponentAndNonPensionableAnnualAllowanceAct_checked : Checked provisions PublicServiceMonthlyVariableComponentAndNonPensionableAnnualAllowanceAct.provisions toPublicServiceMonthlyVariableComponentAndNonPensionableAnnualAllowanceAct .nil :=
  checked PublicServiceMonthlyVariableComponentAndNonPensionableAnnualAllowanceAct.sorted (by decide +kernel)

def counts : Counts := ⟨54, 27, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toConstitutionOfTheRepublicOfSingapore.size + toParliamentaryPensionsAct.size + toParliamentPrivilegesImmunitiesAndPowersAct.size + toPensionFundAct.size + toPublicServiceMonthlyVariableComponentAndNonPensionableAnnualAllowanceAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toConstitutionOfTheRepublicOfSingapore_checked
#print axioms toParliamentaryPensionsAct_checked
#print axioms toParliamentPrivilegesImmunitiesAndPowersAct_checked
#print axioms toPensionFundAct_checked
#print axioms toPublicServiceMonthlyVariableComponentAndNonPensionableAnnualAllowanceAct_checked

end Law.ParliamentaryPensionsAbolitionAct
