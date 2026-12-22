import Law
/-! Oaths and Declarations Act 2000. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.OathsAndDeclarationsAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (21 files). -/
def source : String := "feca507a31ec0cfdaadcc97e28b5653aa61cdfb560053f9b9e7a7ccc6041bed6"

noncomputable def provisions : Table := table% "
Sch1 Sch1:(1) Sch1:(2) Sch1:(3) Sch1:(4) Sch1:(5) Sch2 Sch2:Part1 Sch2:Part2 Sch2:Part3 1 2 3 3(1) 3(2) 4 4(1)
4(1)(a) 4(1)(b) 4(2) 4(2)(a) 4(2)(b) 5 5(a) 5(b) 6 7 8 8(a) 8(b) 9 10 11 11(1) 11(1)(a) 11(1)(b) 11(2) 12
12(1) 12(2) 13 14 14(1) 14(1)(a) 14(1)(b) 14(1)(c) 14(1)(d) 14(2) 14(2)(a) 14(2)(b) 14(2)(b)(i) 14(2)(b)(ii)
14(3) 14(4) 15 15(1) 15(2) 15(3) 16 16(a) 16(b) 17 18 19 19(a) 19(b) 19(c) Part1 Part2 Part3 Part4 Part5"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.OathsAndDeclarationsAct
