import Law
import Tables.PoisonsAct
import Tables.HealthSciencesAuthorityAct
/-! Poisons Act 1938. 2020 Revised Edition. 19 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.PoisonsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 2 | 2
2 | 4 | 4
2 | the Schedule | Sch
7(1) | 6 | 6
7(1)(e) | (2) | 7(2)
7(1)(e) | (3) | 7(3)
7(1)(e) | (4) | 7(4)
7(4) | (3) | 7(3)
8 | 6(1)(a)(v) | 6(1)(a)(v)
8 | (2) | 6(2)
8 | (3) | 6(3)
9(3)(a) | (1)(a) | 9(1)(a)
10(3) | (1) | 10(1)
10(6) | (3) | 10(3)
14(2) | (1) | 14(1)
16(1) | 7 | 7
16(1) | 8 | 8
19(3) | (2) | 19(2)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Health Sciences Authority Act 2001. -/
noncomputable def toHealthSciencesAuthorityAct : Tree Ref := refs% "
2 | 15 | 15"

theorem toHealthSciencesAuthorityAct_checked : Checked provisions HealthSciencesAuthorityAct.provisions toHealthSciencesAuthorityAct .nil :=
  checked HealthSciencesAuthorityAct.sorted (by decide +kernel)

def counts : Counts := ⟨131, 19, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toHealthSciencesAuthorityAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toHealthSciencesAuthorityAct_checked

end Law.PoisonsAct
