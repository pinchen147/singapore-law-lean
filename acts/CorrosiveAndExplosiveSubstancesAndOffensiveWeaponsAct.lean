import Law
import Tables.CorrosiveAndExplosiveSubstancesAndOffensiveWeaponsAct
/-! Corrosive and Explosive Substances and Offensive Weapons Act 1958. 2020 Revised Edition. 17 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.CorrosiveAndExplosiveSubstancesAndOffensiveWeaponsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 2 | 2
Sch1 | 12 | 12
Sch2 | 2 | 2
Sch2 | 12 | 12
2 | First | Sch1
2 | Second | Sch2
5 | 3 | 3
6(2) | (1) | 6(1)
6(4) | (1) | 6(1)
7(2) | (1) | 7(1)
7(3) | (1) | 7(1)
8(1) | 6 | 6
10(1) | (2) | 10(2)
10(1) | 9 | 9
10(2) | 9 | 9
11(2) | 3 | 3
11(2) | 5 | 5"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

def counts : Counts := ⟨58, 17, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.CorrosiveAndExplosiveSubstancesAndOffensiveWeaponsAct
