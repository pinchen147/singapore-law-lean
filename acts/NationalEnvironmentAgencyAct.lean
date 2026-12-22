import Law
import Tables.NationalEnvironmentAgencyAct
import Tables.EnvironmentalProtectionAndManagementAct
import Tables.EnvironmentalPublicHealthAct
import Tables.PublicSectorGovernanceAct
import Tables.InterpretationAct
/-! National Environment Agency Act 2002. 2020 Revised Edition. 54 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.NationalEnvironmentAgencyAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 32(1) | 32(1)
Sch | 33(1) | 33(1)
Sch | 36 | 36
Sch | 37(4) | 37(4)
Sch:1(b) | 2 | Sch:Div2
2 | 12(b) | 12(b)
2 | 3 | 3
2 | 16A(1) | 16A(1)
16A(5) | (1) | 16A(1)
20(3) | (2) | 20(2)
23(2) | (3) | 23(3)
32(1) | the Schedule | Sch
32(2) | (1) | 32(1)
32(3) | (1) | 32(1)
33(1) | the Schedule | Sch
33(2) | (1) | 33(1)
33(3) | (1) | 33(1)
34(1) | 33 | 33
34(4) | 33 | 33
35 | 33 | 33
36 | the Schedule | Sch
36 | 33 | 33
37(4) | the Schedule | Sch
38A(3) | (2) | 38A(2)
38A(4) | 32(2) | 32(2)
38A(4) | (5) | 32(5)
38A(4) | (1) | 38A(1)
38A(5) | 33(2) | 33(2)
38A(5) | 34 | 34
38A(5) | 35 | 35
38A(5) | 37 | 37
38A(5) | 38 | 38
38A(5) | (2) | 38A(2)
41(2) | (1) | 41(1)
41(4) | (2) | 41(2)
41(4) | (1) | 41(1)
42(2)(b) | (1)(a) | 42(1)(a)
42A(1) | (3) | 42A(3)
42A(4) | (1) | 42A(1)
42A(4)(a) | (3) | 42A(3)
42A(5) | (1) | 42A(1)
42A(5) | (3) | 42A(3)
42A(6) | (5) | 42A(5)
42A(6)(a) | (1) | 42A(1)
43(2) | (1) | 43(1)
45(1) | (3) | 45(3)
45(2) | (1) | 45(1)
45(3) | (1) | 45(1)
45(4) | (1) | 45(1)
47(2) | (1) | 47(1)"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def ownMissing : Tree Ref := refs% "
Sch:1(b) | 2 | Sch:Div2 | misread by the checker"

theorem own_checked : Checked provisions provisions own ownMissing :=
  checked sorted (by decide +kernel)

/-- To Environmental Protection and Management Act 1999. -/
noncomputable def toEnvironmentalProtectionAndManagementAct : Tree Ref := refs% "
2(b) | 3(1) | 3(1)"

theorem toEnvironmentalProtectionAndManagementAct_checked : Checked provisions EnvironmentalProtectionAndManagementAct.provisions toEnvironmentalProtectionAndManagementAct .nil :=
  checked EnvironmentalProtectionAndManagementAct.sorted (by decide +kernel)

/-- To Environmental Public Health Act 1987. -/
noncomputable def toEnvironmentalPublicHealthAct : Tree Ref := refs% "
2(c) | 3(1) | 3(1)"

theorem toEnvironmentalPublicHealthAct_checked : Checked provisions EnvironmentalPublicHealthAct.provisions toEnvironmentalPublicHealthAct .nil :=
  checked EnvironmentalPublicHealthAct.sorted (by decide +kernel)

/-- To Public Sector (Governance) Act 2018. -/
noncomputable def toPublicSectorGovernanceAct : Tree Ref := refs% "
13 | 5 | 5"

theorem toPublicSectorGovernanceAct_checked : Checked provisions PublicSectorGovernanceAct.provisions toPublicSectorGovernanceAct .nil :=
  checked PublicSectorGovernanceAct.sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
27 | 33A | 33A"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

def counts : Counts := ⟨259, 54, 1, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toEnvironmentalProtectionAndManagementAct.size + toEnvironmentalPublicHealthAct.size + toPublicSectorGovernanceAct.size + toInterpretationAct.size, ownMissing.size, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toEnvironmentalProtectionAndManagementAct_checked
#print axioms toEnvironmentalPublicHealthAct_checked
#print axioms toPublicSectorGovernanceAct_checked
#print axioms toInterpretationAct_checked

end Law.NationalEnvironmentAgencyAct
