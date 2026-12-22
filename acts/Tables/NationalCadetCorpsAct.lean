import Law
/-! National Cadet Corps Act 1972. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.NationalCadetCorpsAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (18 files). -/
def source : String := "6229531e6df3bd55390b9134489a9292aa2b6d76ba1c657d013f5bf9d63a408b"

noncomputable def provisions : Table := table% "
1 2 3 4 4(1) 4(2) 4(3) 4(4) 5 5(1) 5(2) 5(3) 6 6(1) 6(2) 6(3) 7 8 8(1) 8(2) 9 9(1) 9(2) 9(3) 9(4) 9(5) 10 11
11(1) 11(2) 11(3) 12 12(a) 12(b) 13 13(a) 13(b) 13(c) 14 14(1) 14(2) 14(2)(a) 14(2)(b) 14(3) 14(3)(a) 14(3)(b)
14(3)(c) 15 16 16(1) 16(2) 16(2)(a) 16(2)(a)(i) 16(2)(i) 16(2)(a)(ii) 16(2)(ii) 16(2)(b) 16(3) 16(3)(a)
16(3)(b) 16(3)(c) 16(3)(d) 16(4) 16(4)(a) 16(4)(b) 17 18 18(1) 18(2) 18(2)(a) 18(2)(b) 18(2)(c) 18(2)(d)
18(2)(e) 18(2)(f) 18(2)(g) 18(2)(h)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.NationalCadetCorpsAct
