import Law
/-! Hotels Act 1954. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.HotelsAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (17 files). -/
def source : String := "7eb05cfe383cd95707d763e8abe9aa7db9246ca5c7974cbea6ed9dd557c3f7a2"

noncomputable def provisions : Table := table% "
1 2 3 3(1) 3(2) 3(3) 3(4) 3(5) 3(6) 3(7) 3(8) 4 5 5(1) 5(2) 5(3) 5(4) 6 6(a) 6(b) 6(c) 6(d) 6(e) 7 7(1) 7(2)
7(3) 7(3)(a) 7(3)(b) 7(4) 7(5) 7(5)(a) 7(5)(b) 7(6) 7(6)(a) 7(6)(b) 7(7) 8 8(1) 8(1)(a) 8(1)(b) 8(1)(c) 8(2)
8(3) 8(3)(a) 8(3)(b) 8(4) 8(5) 9 9(a) 9(b) 10 11 11(a) 11(b) 11(c) 11(d) 12 13 13(1) 13(2) 13(3) 14 14(a)
14(b) 15 15(1) 15(2) 16 16(1) 16(2) 16(3) 16(4) 16(5) 16(6) 16(7) 16(8) 17 17(1) 17(2) 17(2)(a) 17(2)(b)
17(2)(c) 17(2)(d) 17(2)(e) 17(2)(f) 17(2)(g) 17(2)(h) 17(2)(i) 17(2)(j)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.HotelsAct
