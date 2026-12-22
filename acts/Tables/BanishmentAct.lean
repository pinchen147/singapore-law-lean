import Law
/-! Banishment Act 1959. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.BanishmentAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (24 files). -/
def source : String := "897047bc83b5f7203fb95b1ed8a68966fca0472d58d0d28c1098206920d6c766"

noncomputable def provisions : Table := table% "
Sch 1 2 3 3(1) 3(2) 4 4(1) 4(2) 5 5(1) 5(2) 5(3) 6 6(1) 6(2) 6(3) 6(4) 7 7(1) 7(2) 7(3) 8 8(1) 8(2) 8(3) 8(4)
8(5) 8(6) 8(7) 8(8) 8(9) 9 9(1) 9(2) 10 11 12 13 13(1) 13(2) 14 14(1) 14(2) 14(2)(a) 14(2)(b) 14(2)(c) 14(3)
14(4) 15 15(a) 15(b) 15(c) 16 16(1) 16(2) 17 18 18(1) 18(2) 19 20 21 22 22(1) 22(2) 23 23(a) 23(b)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.BanishmentAct
