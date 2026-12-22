import Law
/-! Human Cloning and Other Prohibited Practices Act 2004. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.HumanCloningAndOtherProhibitedPracticesAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (22 files). -/
def source : String := "7a04fccc58ecf3fe4a18b68c04df3845242bf5ec7643d74a75bc12425db43e66"

noncomputable def provisions : Table := table% "
1 2 2(1) 2(1)(a) 2(1)(b) 2(1)(c) 2(2) 2(2)(a) 2(2)(b) 2(3) 2(4) 3 4 4(1) 4(2) 4(3) 4(4) 4(4)(a) 4(4)(b) 4(5) 5
6 7 8 9 10 10(a) 10(b) 10(c) 11 12 12(a) 12(b) 13 13(1) 13(1)(a) 13(1)(b) 13(2) 13(3) 13(4) 13(5) 13(5)(a)
13(5)(b) 14 14(1) 14(2) 14(2)(a) 14(2)(b) 14(2)(c) 14(2)(d) 14(2)(d)(i) 14(2)(d)(ii) 14(2)(d)(iii)
14(2)(d)(iv) 14(2)(d)(v) 14(2)(e) 14(3) 14(4) 14(5) 14(6) 14(6)(a) 14(6)(b) 15 16 17 17(1) 17(1)(a) 17(1)(b)
17(2) 17(3) 17(3)(a) 17(3)(b) 17(4) 17(4)(a) 17(4)(b) 17(5) 17(5)(a) 17(5)(b) 18 19 20 21 21(1) 21(1)(a)
21(1)(b) 21(1)(c) 21(1)(d) 21(1)(d)(i) 21(1)(d)(ii) 21(2) 21(3) 22 Part1 Part2 Part3 Part3Div1 Part3Div2 Part4
Part5"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.HumanCloningAndOtherProhibitedPracticesAct
