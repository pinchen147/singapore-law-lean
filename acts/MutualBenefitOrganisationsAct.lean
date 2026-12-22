import Law
import Tables.MutualBenefitOrganisationsAct
/-! Mutual Benefit Organisations Act 1960. 2020 Revised Edition. 17 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.MutualBenefitOrganisationsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 4(3) | 4(3)
4(3) | the Schedule | Sch
4(4) | (2) | 4(2)
5(2) | (1) | 5(1)
5(3) | (2) | 5(2)
5(4) | (1) | 5(1)
5(5) | (1) | 5(1)
7 | 5(1) | 5(1)
7 | (5) | 5(5)
7 | 6 | 6
12(2) | (1) | 12(1)
23 | 22(2) | 22(2)
29(1) | 28(3) | 28(3)
29(2) | (1) | 29(1)
29(3) | (1) | 29(1)
30(1) | 28(3) | 28(3)
31(2) | (1) | 31(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

def counts : Counts := ⟨214, 17, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.MutualBenefitOrganisationsAct
