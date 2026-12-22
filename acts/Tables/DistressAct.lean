import Law
/-! Distress Act 1934. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.DistressAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (24 files). -/
def source : String := "5382f98d95a40ea9fc741c60b46223010d50f3e845d54192269c87f2c09e3c3e"

noncomputable def provisions : Table := table% "
1 2 3 4 5 5(1) 5(2) 5(3) 6 7 8 8(a) 8(b) 8(c) 8(d) 8(e) 8(f) 9 9(1) 9(2) 10 10(1) 10(1)(a) 10(1)(b) 10(1)(c)
10(2) 10(3) 10(4) 11 11(1) 11(2) 12 12(a) 12(b) 12(c) 12(d) 12(e) 13 14 15 16 17 18 19 19(1) 19(2) 20 20(1)
20(2) 20(3) 20(4) 21 21(1) 21(2) 22 22(1) 22(2) 23 23(1) 23(1)(a) 23(1)(b) 23(1)(c) 23(2) 23(3) 23(4) 23(5) 24"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.DistressAct
