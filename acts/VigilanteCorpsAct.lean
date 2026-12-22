import Law
import Tables.VigilanteCorpsAct
/-! Vigilante Corps Act 1967. 2020 Revised Edition. 39 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.VigilanteCorpsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 16(1) | 16(1)
Sch | 17(1) | 17(1)
Sch | 24(1) | 24(1)
2 | 6 | 6
13(3) | (2) | 13(2)
14(2) | (1) | 14(1)
16(1) | the Schedule | Sch
16(2) | (1) | 16(1)
16(4) | (1) | 16(1)
17(1) | the Schedule | Sch
17(1) | 16(1) | 16(1)
17(3) | (1) | 17(1)
18 | 16 | 16
18 | 17 | 17
19 | 16 | 16
19 | 17 | 17
22 | 16 | 16
22 | 17 | 17
23 | 12 | 12
24(1) | the Schedule | Sch
24(1) | 16 | 16
24(1) | 17 | 17
24(2) | (1) | 24(1)
24(3) | (2) | 24(2)
25(2) | (1) | 25(1)
26(2) | (1) | 26(1)
27(1) | (2) | 27(2)
27(1) | 16 | 16
27(1) | 17 | 17
27(2) | (1) | 27(1)
27(3) | (1) | 27(1)
29(1) | (2) | 29(2)
29(1)(a)(iii) | 16 | 16
29(1)(a)(iii) | 17 | 17
29(1)(d) | 16 | 16
29(1)(d) | 17 | 17
29(2) | (1) | 29(1)
30(2) | (1) | 30(1)
31(2) | (1) | 31(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

def counts : Counts := ⟨141, 39, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.VigilanteCorpsAct
