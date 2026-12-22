import Law
import Tables.JudicialProceedingsRegulationOfReportsAct
/-! Judicial Proceedings (Regulation of Reports) Act 1960. 2020 Revised Edition. 3 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.JudicialProceedingsRegulationOfReportsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(2) | (1)(b) | 2(1)(b)
2(2) | (1)(a) | 2(1)(a)
3 | 2 | 2"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

def counts : Counts := ⟨16, 3, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.JudicialProceedingsRegulationOfReportsAct
