import Law
import Tables.HydrogenCyanideFumigationAct
/-! Hydrogen Cyanide (Fumigation) Act 1947. 2020 Revised Edition. 1 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.HydrogenCyanideFumigationAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(2) | (1) | 2(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

def counts : Counts := ⟨34, 1, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.HydrogenCyanideFumigationAct
