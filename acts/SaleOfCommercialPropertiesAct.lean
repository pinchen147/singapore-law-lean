import Law
import Tables.SaleOfCommercialPropertiesAct
import Tables.HousingDevelopersControlAndLicensingAct
import Tables.LandTitlesStrataAct
import Tables.PlanningAct
/-! Sale of Commercial Properties Act 1979. 2020 Revised Edition. 9 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.SaleOfCommercialPropertiesAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
5(2) | (1) | 5(1)
8(2) | (1) | 8(1)
8(3) | (1) | 8(1)
10(2) | (1) | 10(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Housing Developers (Control and Licensing) Act 1965. -/
noncomputable def toHousingDevelopersControlAndLicensingAct : Tree Ref := refs% "
2 | 3 | 3"

theorem toHousingDevelopersControlAndLicensingAct_checked : Checked provisions HousingDevelopersControlAndLicensingAct.provisions toHousingDevelopersControlAndLicensingAct .nil :=
  checked HousingDevelopersControlAndLicensingAct.sorted (by decide +kernel)

/-- To Land Titles (Strata) Act 1967. -/
noncomputable def toLandTitlesStrataAct : Tree Ref := refs% "
2 | 10 | 10"

theorem toLandTitlesStrataAct_checked : Checked provisions LandTitlesStrataAct.provisions toLandTitlesStrataAct .nil :=
  checked LandTitlesStrataAct.sorted (by decide +kernel)

/-- To Planning Act 1998. -/
noncomputable def toPlanningAct : Tree Ref := refs% "
8(1)(b) | 14 | 14"

theorem toPlanningAct_checked : Checked provisions PlanningAct.provisions toPlanningAct .nil :=
  checked PlanningAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
8(1)(a) | 16 | earlierVersion
8(1)(d) | 16 | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨52, 7, 0, 2, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toHousingDevelopersControlAndLicensingAct.size + toLandTitlesStrataAct.size + toPlanningAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toHousingDevelopersControlAndLicensingAct_checked
#print axioms toLandTitlesStrataAct_checked
#print axioms toPlanningAct_checked

end Law.SaleOfCommercialPropertiesAct
