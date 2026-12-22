import Law
/-! Corrosive and Explosive Substances and Offensive Weapons Act 1958. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.CorrosiveAndExplosiveSubstancesAndOffensiveWeaponsAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (14 files). -/
def source : String := "a2b4eeb99f0e9736b1cc5779ca762c6e9eb3a917a74a9f150ed260827381c7c3"

noncomputable def provisions : Table := table% "
Sch1 Sch1:1 Sch1:2 Sch1:3 Sch1:4 Sch1:5 Sch1:6 Sch1:7 Sch1:8 Sch1:9 Sch2 Sch2:1 Sch2:2 Sch2:3 Sch2:4 Sch2:5
Sch2:6 Sch2:7 1 2 3 4 5 6 6(1) 6(2) 6(3) 6(3)(a) 6(3)(b) 6(4) 7 7(1) 7(1)(a) 7(1)(b) 7(1)(c) 7(2) 7(3) 8 8(1)
8(2) 9 9(1) 9(2) 9(2)(a) 9(2)(b) 9(2)(c) 9(3) 10 10(1) 10(2) 10(3) 11 11(1) 11(2) 11(2)(a) 11(2)(b) 11(2)(c)
12"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.CorrosiveAndExplosiveSubstancesAndOffensiveWeaponsAct
