import Law
import Tables.NationalCadetCorpsAct
/-! National Cadet Corps Act 1972. 2020 Revised Edition. 11 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.NationalCadetCorpsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2 | 8 | 8
2 | 6 | 6
2 | 5 | 5
2 | 9 | 9
4(4) | (1) | 4(1)
16(1) | 9 | 9
16(2)(b) | 15 | 15
16(3)(a) | (2)(a)(ii) | 16(2)(a)(ii)
16(3)(b) | 15 | 15
16(3)(d) | 15 | 15
18(2) | (1) | 18(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

def counts : Counts := ⟨77, 11, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.NationalCadetCorpsAct
