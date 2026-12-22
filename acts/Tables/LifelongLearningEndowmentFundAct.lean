import Law
/-! Lifelong Learning Endowment Fund Act 2001. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.LifelongLearningEndowmentFundAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (18 files). -/
def source : String := "ebe6c2e705cc6b84694e64101b3973f5eb28d35292a539266a0ac0d7a68b7a83"

noncomputable def provisions : Table := table% "
Sch Sch:1 Sch:1(1) Sch:1(2) Sch:1(3) Sch:1(3)(a) Sch:1(3)(b) Sch:1(3)(c) Sch:1(3)(d) Sch:2 Sch:3 Sch:4 Sch:5
Sch:6 Sch:7 1 2 3 3(1) 3(1)(a) 3(1)(b) 3(1)(c) 3(2) 3(3) 4 4(1) 4(2) 4(3) 4(4) 5 5(1) 5(1)(a) 5(1)(b) 5(2)
5(2)(a) 5(2)(b) 5(2)(c) 5(2)(d) 5(2)(e) 5(2)(f) 6 6(1) 6(2) 6(3) 7 8 9 9(1) 9(2) 10 11 11(1) 11(2) 11(3) 11(4)
11(4)(a) 11(4)(b) 11(4)(c) 11(4)(d) 11(5) 11(5)(a) 11(5)(b) 11(6) 12 12(1) 12(2) 13 14 14(a) 14(b) 15 15(1)
15(1)(a) 15(1)(b) 15(2) 16 16(1) 16(2) 17 17(a) 17(b) 17(c) 17(d) Part1 Part2 Part3 Part4"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.LifelongLearningEndowmentFundAct
