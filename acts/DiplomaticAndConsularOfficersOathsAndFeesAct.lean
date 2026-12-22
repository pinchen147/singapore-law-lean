import Law
import Tables.DiplomaticAndConsularOfficersOathsAndFeesAct
/-! Diplomatic and Consular Officers (Oaths and Fees) Act 1968. 2020 Revised Edition. 5 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.DiplomaticAndConsularOfficersOathsAndFeesAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
3(3) | (2) | 3(2)
5 | 4 | 4
6(1) | 4 | 4
6(2) | (1) | 6(1)
11 | 10 | 10"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

def counts : Counts := ⟨25, 5, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.DiplomaticAndConsularOfficersOathsAndFeesAct
