import Law
import Tables.LocalForcesReliefOfFinancialHardshipAct
import Tables.PoliceForceAct
import Tables.SingaporeArmedForcesAct
import Tables.VigilanteCorpsAct
/-! Local Forces (Relief of Financial Hardship) Act 1953. 2020 Revised Edition. 14 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.LocalForcesReliefOfFinancialHardshipAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 2 | 2
Sch | 6 | 6
2 | the Schedule | Sch
3(2) | (1) | 3(1)
4(1) | 5 | 5
4(2) | 3(1) | 3(1)
5(2) | (1) | 5(1)
6 | the Schedule | Sch
7 | 3 | 3
7 | 5 | 5
7 | 6 | 6"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Police Force Act 2004. -/
noncomputable def toPoliceForceAct : Tree Ref := refs% "
Sch:2 | 8 | Part8"

theorem toPoliceForceAct_checked : Checked provisions PoliceForceAct.provisions toPoliceForceAct .nil :=
  checked PoliceForceAct.sorted (by decide +kernel)

/-- To Singapore Armed Forces Act 1972. -/
noncomputable def toSingaporeArmedForcesAct : Tree Ref := refs% "
Sch:3 | 7 | 7"

theorem toSingaporeArmedForcesAct_checked : Checked provisions SingaporeArmedForcesAct.provisions toSingaporeArmedForcesAct .nil :=
  checked SingaporeArmedForcesAct.sorted (by decide +kernel)

/-- To Vigilante Corps Act 1967. -/
noncomputable def toVigilanteCorpsAct : Tree Ref := refs% "
Sch:4 | 3 | 3"

theorem toVigilanteCorpsAct_checked : Checked provisions VigilanteCorpsAct.provisions toVigilanteCorpsAct .nil :=
  checked VigilanteCorpsAct.sorted (by decide +kernel)

def counts : Counts := ⟨26, 14, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toPoliceForceAct.size + toSingaporeArmedForcesAct.size + toVigilanteCorpsAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toPoliceForceAct_checked
#print axioms toSingaporeArmedForcesAct_checked
#print axioms toVigilanteCorpsAct_checked

end Law.LocalForcesReliefOfFinancialHardshipAct
