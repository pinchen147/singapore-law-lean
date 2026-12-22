import Law
import Tables.NationalEmblemsControlOfDisplayAct
import Tables.InternationalOrganisationsImmunitiesAndPrivilegesAct
/-! National Emblems (Control of Display) Act 1949. 2020 Revised Edition. 8 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.NationalEmblemsControlOfDisplayAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
4 | 3 | 3
5 | 3 | 3
7 | 5 | 5
8(1)(a) | 5 | 5
8(1)(b) | 5 | 5"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To International Organisations (Immunities and Privileges) Act 1948. -/
noncomputable def toInternationalOrganisationsImmunitiesAndPrivilegesAct : Tree Ref := refs% "
4(a)(iii) | 3 | Sch2:Part3
4(a)(iii) | Second | Sch2"

theorem toInternationalOrganisationsImmunitiesAndPrivilegesAct_checked : Checked provisions InternationalOrganisationsImmunitiesAndPrivilegesAct.provisions toInternationalOrganisationsImmunitiesAndPrivilegesAct .nil :=
  checked InternationalOrganisationsImmunitiesAndPrivilegesAct.sorted (by decide +kernel)

/-- Not settled by the words as printed, so not looked up. -/
noncomputable def unclear : Tree Aside := aside% "
4(a)(iii) | 2 | otherPart"

theorem unclear_placed : Placed provisions unclear := placed (by decide +kernel)

def counts : Counts := ⟨23, 7, 0, 0, 1⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toInternationalOrganisationsImmunitiesAndPrivilegesAct.size, 0, 0, unclear.size⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toInternationalOrganisationsImmunitiesAndPrivilegesAct_checked

end Law.NationalEmblemsControlOfDisplayAct
