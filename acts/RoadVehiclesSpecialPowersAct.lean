import Law
import Tables.RoadVehiclesSpecialPowersAct
import Tables.ArmsOffencesAct
import Tables.BettingAct
import Tables.CommonGamingHousesAct
import Tables.CorrosiveAndExplosiveSubstancesAndOffensiveWeaponsAct
import Tables.HostageTakingAct
import Tables.MiscellaneousOffencesPublicOrderAndNuisanceAct
import Tables.MisuseOfDrugsAct
import Tables.InternalSecurityAct
import Tables.SocietiesAct
import Tables.PenalCode
/-! Road Vehicles (Special Powers) Act 1960. 2020 Revised Edition. 51 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.RoadVehiclesSpecialPowersAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 2 | 2
Sch:2 | 1 | Sch:1
2 | the Schedule | Sch
3(2)(b) | (1) | 3(1)
4(4) | (2) | 4(2)
4(5) | (4) | 4(4)
4(6) | (5) | 4(5)
5(3) | (1) | 5(1)
5(3) | (2) | 5(2)
6(1) | 5(2) | 5(2)
6(2) | 5(2) | 5(2)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Arms Offences Act 1973. -/
noncomputable def toArmsOffencesAct : Tree Ref := refs% "
Sch:1(a) | 3(1) | 3(1)
Sch:1(a) | (2) | 3(2)"

theorem toArmsOffencesAct_checked : Checked provisions ArmsOffencesAct.provisions toArmsOffencesAct .nil :=
  checked ArmsOffencesAct.sorted (by decide +kernel)

/-- To Betting Act 1960. -/
noncomputable def toBettingAct : Tree Ref := refs% "
Sch:1(b) | 3(1)(a) | 3(1)(a)
Sch:1(b) | (e) | 3(1)(e)
Sch:1(b) | 5(3)(a) | 5(3)(a)
Sch:1(b) | 6 | 6"

theorem toBettingAct_checked : Checked provisions BettingAct.provisions toBettingAct .nil :=
  checked BettingAct.sorted (by decide +kernel)

/-- To Common Gaming Houses Act 1961. -/
noncomputable def toCommonGamingHousesAct : Tree Ref := refs% "
Sch:1(c) | 4(1)(a) | 4(1)(a)
Sch:1(c) | (d) | 4(1)(d)
Sch:1(c) | 5(a) | 5(a)
Sch:1(c) | (d) | 5(d)"

theorem toCommonGamingHousesAct_checked : Checked provisions CommonGamingHousesAct.provisions toCommonGamingHousesAct .nil :=
  checked CommonGamingHousesAct.sorted (by decide +kernel)

/-- To Corrosive and Explosive Substances and Offensive Weapons Act 1958. -/
noncomputable def toCorrosiveAndExplosiveSubstancesAndOffensiveWeaponsAct : Tree Ref := refs% "
Sch:1(d) | 3 | 3
Sch:1(d) | 4 | 4
Sch:1(d) | 5 | 5
Sch:1(d) | 6 | 6"

theorem toCorrosiveAndExplosiveSubstancesAndOffensiveWeaponsAct_checked : Checked provisions CorrosiveAndExplosiveSubstancesAndOffensiveWeaponsAct.provisions toCorrosiveAndExplosiveSubstancesAndOffensiveWeaponsAct .nil :=
  checked CorrosiveAndExplosiveSubstancesAndOffensiveWeaponsAct.sorted (by decide +kernel)

/-- To Hostage-Taking Act 2010. -/
noncomputable def toHostageTakingAct : Tree Ref := refs% "
Sch:1(e) | 3 | 3"

theorem toHostageTakingAct_checked : Checked provisions HostageTakingAct.provisions toHostageTakingAct .nil :=
  checked HostageTakingAct.sorted (by decide +kernel)

/-- To Miscellaneous Offences (Public Order and Nuisance) Act 1906. -/
noncomputable def toMiscellaneousOffencesPublicOrderAndNuisanceAct : Tree Ref := refs% "
Sch:1(f) | 27(2) | 27(2)
Sch:1(f) | (3) | 27(3)"

theorem toMiscellaneousOffencesPublicOrderAndNuisanceAct_checked : Checked provisions MiscellaneousOffencesPublicOrderAndNuisanceAct.provisions toMiscellaneousOffencesPublicOrderAndNuisanceAct .nil :=
  checked MiscellaneousOffencesPublicOrderAndNuisanceAct.sorted (by decide +kernel)

/-- To Misuse of Drugs Act 1973. -/
noncomputable def toMisuseOfDrugsAct : Tree Ref := refs% "
Sch:1(g) | 7 | 7
Sch:1(g) | 8(a) | 8(a)"

theorem toMisuseOfDrugsAct_checked : Checked provisions MisuseOfDrugsAct.provisions toMisuseOfDrugsAct .nil :=
  checked MisuseOfDrugsAct.sorted (by decide +kernel)

/-- To Internal Security Act 1960. -/
noncomputable def toInternalSecurityAct : Tree Ref := refs% "
Sch:1(h) | 59 | 59"

theorem toInternalSecurityAct_checked : Checked provisions InternalSecurityAct.provisions toInternalSecurityAct .nil :=
  checked InternalSecurityAct.sorted (by decide +kernel)

/-- To Societies Act 1966. -/
noncomputable def toSocietiesAct : Tree Ref := refs% "
Sch:1(i) | 14(3) | 14(3)"

theorem toSocietiesAct_checked : Checked provisions SocietiesAct.provisions toSocietiesAct .nil :=
  checked SocietiesAct.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
Sch:1(j) | 143 | 143
Sch:1(j) | 144 | 144
Sch:1(j) | 145 | 145
Sch:1(j) | 147 | 147
Sch:1(j) | 148 | 148
Sch:1(j) | 302 | 302
Sch:1(j) | 307 | 307
Sch:1(j) | 324 | 324
Sch:1(j) | 325 | 325
Sch:1(j) | 326 | 326
Sch:1(j) | 363 | 363
Sch:1(j) | 363A | 363A
Sch:1(j) | 364 | 364
Sch:1(j) | 364A | 364A
Sch:1(j) | 365 | 365
Sch:1(j) | 368 | 368
Sch:1(j) | 506 | 506
Sch:1(j) | 17 | Chap17
Sch:1(k) | 120B | 120B"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def toPenalCodeMissing : Tree Ref := refs% "
Sch:1(j) | 364A | 364A | old law on purpose"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode toPenalCodeMissing :=
  checked PenalCode.sorted (by decide +kernel)

def counts : Counts := ⟨49, 51, 1, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toArmsOffencesAct.size + toBettingAct.size + toCommonGamingHousesAct.size + toCorrosiveAndExplosiveSubstancesAndOffensiveWeaponsAct.size + toHostageTakingAct.size + toMiscellaneousOffencesPublicOrderAndNuisanceAct.size + toMisuseOfDrugsAct.size + toInternalSecurityAct.size + toSocietiesAct.size + toPenalCode.size, toPenalCodeMissing.size, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toArmsOffencesAct_checked
#print axioms toBettingAct_checked
#print axioms toCommonGamingHousesAct_checked
#print axioms toCorrosiveAndExplosiveSubstancesAndOffensiveWeaponsAct_checked
#print axioms toHostageTakingAct_checked
#print axioms toMiscellaneousOffencesPublicOrderAndNuisanceAct_checked
#print axioms toMisuseOfDrugsAct_checked
#print axioms toInternalSecurityAct_checked
#print axioms toSocietiesAct_checked
#print axioms toPenalCode_checked

end Law.RoadVehiclesSpecialPowersAct
