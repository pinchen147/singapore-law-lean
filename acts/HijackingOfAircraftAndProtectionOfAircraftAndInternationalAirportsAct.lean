import Law
import Tables.HijackingOfAircraftAndProtectionOfAircraftAndInternationalAirportsAct
import Tables.ArmsOffencesAct
import Tables.CorrosiveAndExplosiveSubstancesAndOffensiveWeaponsAct
import Tables.ExplosiveSubstancesAct
import Tables.KidnappingAct
import Tables.ExtraditionAct
/-! Hijacking of Aircraft and Protection of Aircraft and International Airports Act 1978. 2020 Revised Edition. 51 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.HijackingOfAircraftAndProtectionOfAircraftAndInternationalAirportsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(1)(b) | (a) | 2(1)(a)
2(2)(b) | (a) | 2(2)(a)
3(1) | (2) | 3(2)
3(2) | (1) | 3(1)
5(1) | (5) | 5(5)
5(2) | (5) | 5(5)
5(3) | (2) | 5(2)
5(3)(a) | (1) | 5(1)
5(4) | (5) | 5(5)
5(4) | (1) | 5(1)
5(4) | (2) | 5(2)
5(5) | (1) | 5(1)
5(5) | (2) | 5(2)
6(1) | (5) | 6(5)
6(1) | (6) | 6(6)
6(2) | (1) | 6(1)
6(3) | (4) | 6(4)
6(3) | (5) | 6(5)
6(4) | (3) | 6(3)
6(5) | (1) | 6(1)
6(5) | (3) | 6(3)
6(6) | (1) | 6(1)
7(2) | (4) | 7(4)
7(3) | (4) | 7(4)
7(3) | (1) | 7(1)
7(3) | (2) | 7(2)
7(4) | (2)(a)(ii) | 7(2)(a)(ii)
8(a) | 3(2) | 3(2)
8(b) | (4) | 5(4)
8(b) | 5 | 5
8(c) | (5) | 6(5)
8(c) | (6) | 6(6)
8(c) | 6 | 6
8(d) | (4) | 7(4)
8(d) | 7 | 7
10(2) | (1) | 10(1)
11(3) | (2) | 11(2)
11(4)(a) | 3(2) | 3(2)
11(4)(a) | 5(5) | 5(5)
11(4)(a) | 6(5) | 6(5)
11(4)(a) | (6) | 6(6)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Arms Offences Act 1973. -/
noncomputable def toArmsOffencesAct : Tree Ref := refs% "
2(1)(a)(i) | 4 | 4"

theorem toArmsOffencesAct_checked : Checked provisions ArmsOffencesAct.provisions toArmsOffencesAct .nil :=
  checked ArmsOffencesAct.sorted (by decide +kernel)

/-- To Corrosive and Explosive Substances and Offensive Weapons Act 1958. -/
noncomputable def toCorrosiveAndExplosiveSubstancesAndOffensiveWeaponsAct : Tree Ref := refs% "
2(1)(a)(ii) | 3 | 3
2(1)(a)(ii) | 4 | 4"

theorem toCorrosiveAndExplosiveSubstancesAndOffensiveWeaponsAct_checked : Checked provisions CorrosiveAndExplosiveSubstancesAndOffensiveWeaponsAct.provisions toCorrosiveAndExplosiveSubstancesAndOffensiveWeaponsAct .nil :=
  checked CorrosiveAndExplosiveSubstancesAndOffensiveWeaponsAct.sorted (by decide +kernel)

/-- To Explosive Substances Act 1924. -/
noncomputable def toExplosiveSubstancesAct : Tree Ref := refs% "
2(1)(a)(iii) | 3 | 3
2(1)(a)(iii) | 4 | 4"

theorem toExplosiveSubstancesAct_checked : Checked provisions ExplosiveSubstancesAct.provisions toExplosiveSubstancesAct .nil :=
  checked ExplosiveSubstancesAct.sorted (by decide +kernel)

/-- To Kidnapping Act 1961. -/
noncomputable def toKidnappingAct : Tree Ref := refs% "
2(1)(a)(iv) | 3 | 3"

theorem toKidnappingAct_checked : Checked provisions KidnappingAct.provisions toKidnappingAct .nil :=
  checked KidnappingAct.sorted (by decide +kernel)

/-- To Extradition Act 1968. -/
noncomputable def toExtraditionAct : Tree Ref := refs% "
11(1) | First | Sch1
11(2)(a) | 4 | 4
11(3) | 4 | 4
11(4)(b) | 4 | 4"

theorem toExtraditionAct_checked : Checked provisions ExtraditionAct.provisions toExtraditionAct .nil :=
  checked ExtraditionAct.sorted (by decide +kernel)

def counts : Counts := ⟨82, 51, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toArmsOffencesAct.size + toCorrosiveAndExplosiveSubstancesAndOffensiveWeaponsAct.size + toExplosiveSubstancesAct.size + toKidnappingAct.size + toExtraditionAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toArmsOffencesAct_checked
#print axioms toCorrosiveAndExplosiveSubstancesAndOffensiveWeaponsAct_checked
#print axioms toExplosiveSubstancesAct_checked
#print axioms toKidnappingAct_checked
#print axioms toExtraditionAct_checked

end Law.HijackingOfAircraftAndProtectionOfAircraftAndInternationalAirportsAct
