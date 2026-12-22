import Law
/-! Destitute Persons Act 1989. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.DestitutePersonsAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (20 files). -/
def source : String := "19babf10022176cb0009bcaa94e9c3eb82af6d9897917de63405593e0b4ec061"

noncomputable def provisions : Table := table% "
1 2 2(1) 2(1)(a) 2(1)(b) 2(2) 3 3(1) 3(2) 3(3) 3(4) 4 4(1) 4(2) 5 6 6(1) 6(2) 6(3) 7 7(1) 7(2) 7(3) 8 8(1)
8(2) 9 9(a) 9(b) 9(c) 9(d) 9(e) 10 10(1) 10(2) 10(3) 11 12 12(1) 12(1)(a) 12(1)(b) 12(2) 12(3) 13 13(1) 13(2)
14 15 16 16(a) 16(b) 16(c) 17 17(a) 17(b) 17(c) 18 19 20"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.DestitutePersonsAct
