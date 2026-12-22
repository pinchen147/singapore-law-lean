import Law
/-! Guardianship of Infants Act 1934. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.GuardianshipOfInfantsAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (22 files). -/
def source : String := "c6e40d84d2f8e66221c1b6d7372664fec6dca1af38b83f5c6f6c8dab642fb15c"

noncomputable def provisions : Table := table% "
1 2 3 4 5 6 6(1) 6(2) 6(3) 7 7(1) 7(2) 7(3) 7(4) 7(5) 7(6) 8 8(a) 8(b) 8(c) 9 9(1) 9(2) 10 11 11A 12 13 13(a)
13(b) 14 15 15(1) 15(2) 16 16(1) 16(1)(a) 16(1)(b) 16(2) 16(3) 17 18 18(1) 18(2) 19 19(1) 19(2) 19(3) 20 21"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.GuardianshipOfInfantsAct
