import Law
import Tables.ThirdPartiesRightsAgainstInsurersAct
import Tables.InsolvencyRestructuringAndDissolutionAct
import Tables.WorkInjuryCompensationAct
/-! Third Parties (Rights against Insurers) Act 1930. 2020 Revised Edition. 16 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.ThirdPartiesRightsAgainstInsurersAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
1(3) | (a) | 1(1)(a)
1(3) | (b) | 1(1)(b)
1(3) | (1) | 1(1)
1(4) | (1) | 1(1)
1(4) | (2) | 1(2)
1(4) | 3 | 3
2(2) | (1) | 2(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Insolvency, Restructuring and Dissolution Act 2018. -/
noncomputable def toInsolvencyRestructuringAndDissolutionAct : Tree Ref := refs% "
1(2) | 419 | 419
1(3) | 419 | 419
2(1) | 419 | 419"

theorem toInsolvencyRestructuringAndDissolutionAct_checked : Checked provisions InsolvencyRestructuringAndDissolutionAct.provisions toInsolvencyRestructuringAndDissolutionAct .nil :=
  checked InsolvencyRestructuringAndDissolutionAct.sorted (by decide +kernel)

/-- To Work Injury Compensation Act 2019. -/
noncomputable def toWorkInjuryCompensationAct : Tree Ref := refs% "
1(6)(b) | 28(1) | 28(1)
1(6)(b) | (2) | 28(2)
1(6)(b) | (3) | 28(3)"

theorem toWorkInjuryCompensationAct_checked : Checked provisions WorkInjuryCompensationAct.provisions toWorkInjuryCompensationAct .nil :=
  checked WorkInjuryCompensationAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
1(6)(b) | 19(1) | earlierVersion
1(6)(b) | (1A) | earlierVersion
1(6)(b) | (2) | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨20, 13, 0, 3, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toInsolvencyRestructuringAndDissolutionAct.size + toWorkInjuryCompensationAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toInsolvencyRestructuringAndDissolutionAct_checked
#print axioms toWorkInjuryCompensationAct_checked

end Law.ThirdPartiesRightsAgainstInsurersAct
