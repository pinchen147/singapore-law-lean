import Law
/-! Price Control Act 1950. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.PriceControlAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (19 files). -/
def source : String := "08934b02d6f4541cac7c5068cc588ae45baa7a0ef366cef5a2a1eb2a77e8034b"

noncomputable def provisions : Table := table% "
1 2 3 3(1) 3(2) 3(3) 4 4(1) 4(1)(a) 4(1)(b) 4(1)(c) 4(1)(d) 4(2) 5 5(a) 5(b) 5(c) 5(d) 5(e) 5(f) 5(g) 5(h) 6 7
8 9 9(1) 9(2) 10 10(a) 10(b) 11 11(a) 11(b) 11(c) 11(d) 12 12(1) 12(1)(a) 12(1)(b) 12(2) 12(3) 13 14 15 15(1)
15(2) 16 16(1) 16(2) 16(3) 16(4) 16(5) 16(6) 16(7) 17 18 18(1) 18(2) 18(2)(a) 18(2)(b) 18(2)(c) 18(2)(d)
18(2)(e) 18(2)(f) 18(3) 18(4) 18(5) 18(6) 19"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.PriceControlAct
