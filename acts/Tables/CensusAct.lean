import Law
/-! Census Act 1973. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.CensusAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (28 files). -/
def source : String := "d5b52a52328fdbd3d897283ae047980c16eb6e9564432b06e208e36865385a15"

noncomputable def provisions : Table := table% "
Sch1 Sch1:1 Sch2 Sch2:1 1 2 3 3(a) 3(b) 4 4(1) 4(2) 5 6 7 7(1) 7(2) 8 9 10 10(1) 10(2) 10(3) 10(4) 11 11(1)
11(1)(a) 11(1)(b) 11(2) 11(2)(a) 11(2)(b) 12 12(a) 12(b) 13 13(1) 13(2) 13(3) 14 14(1) 14(1)(a) 14(1)(b) 14(2)
15 16 16(1) 16(2) 17 17(1) 17(2) 17(3) 17(4) 17(4)(a) 17(4)(b) 17(4)(c) 17(4)(d) 17(5) 18 18(1) 18(1)(a)
18(1)(b) 18(2) 18(3) 18(4) 18(5) 19 19(a) 19(b) 19(c) 19(d) 19(e) 20 20(a) 20(b) 20(c) 20(d) 20(e) 20(f) 21 22
23 24 24(a) 24(b) 24(c) 24(d) 25 25(1) 25(2) 26"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.CensusAct
