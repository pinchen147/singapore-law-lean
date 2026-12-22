import Law
import Tables.StatutoryBodiesAndGovernmentCompaniesProtectionOfSecrecyAct
/-! Statutory Bodies and Government Companies (Protection of Secrecy) Act 1983. 2020 Revised Edition. 6 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.StatutoryBodiesAndGovernmentCompaniesProtectionOfSecrecyAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 2 | 2
Sch | 5 | 5
2 | the Schedule | Sch
3(2) | (1) | 3(1)
3(3) | (1) | 3(1)
5 | the Schedule | Sch"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

def counts : Counts := ⟨48, 6, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.StatutoryBodiesAndGovernmentCompaniesProtectionOfSecrecyAct
