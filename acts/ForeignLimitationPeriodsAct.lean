import Law
import Tables.ForeignLimitationPeriodsAct
/-! Foreign Limitation Periods Act 2012. 2020 Revised Edition. 8 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.ForeignLimitationPeriodsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
3(2) | (1) | 3(1)
3(3) | (1)(a) | 3(1)(a)
3(4) | (1)(a) | 3(1)(a)
4(1) | 3 | 3
4(2) | 3 | 3
4(3) | 3 | 3
4(4) | (3) | 4(3)
6(2) | (1) | 6(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

def counts : Counts := ⟨25, 8, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.ForeignLimitationPeriodsAct
