import Law
/-! Settled Estates Act 1934. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.SettledEstatesAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (32 files). -/
def source : String := "91c217d7ed91834726833dbd9282e30069677a41e89ee1d5ba7af3a4ca65ebea"

noncomputable def provisions : Table := table% "
1 2 2(a) 2(b) 3 3(1) 3(2) 4 4(1) 4(2) 4(3) 4(4) 4(5) 5 5(1) 5(2) 5(3) 5(4) 5(5) 5(6) 6 7 7(a) 7(b) 7(c) 8 8(1)
8(2) 9 10 10(1) 10(2) 10(3) 11 12 12(1) 12(2) 12(3) 13 14 15 15(1) 15(2) 15(3) 16 16(1) 16(2) 16(2)(a)
16(2)(b) 16(2)(c) 16(2)(c)(i) 16(2)(c)(ii) 17 17(1) 17(2) 17(3) 17(4) 18 19 20 21 22 22(1) 22(2) 23 23(1)
23(2) 23(3) 23(4) 24 25 25(1) 25(2) 26 27 27(a) 27(b) 27(c) 27(d) 28 29 29(1) 29(2) 30 31 32 32(1) 32(2)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.SettledEstatesAct
