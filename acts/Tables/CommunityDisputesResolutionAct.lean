import Law
/-! Community Disputes Resolution Act 2015. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.CommunityDisputesResolutionAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (33 files). -/
def source : String := "c4517c1f29edd97ccdc298163ddfb25a9f88653840800dd3156a55d4df5fd9fa"

noncomputable def provisions : Table := table% "
1 2 3 4 4(1) 4(2) 4(2)(a) 4(2)(b) 4(2)(c) 4(2)(d) 4(2)(e) 4(2)(f) 4(2)(g) 4(3) 4(4) 4(4)(a) 4(4)(b) 4(5) 5
5(1) 5(1)(a) 5(1)(b) 5(1)(c) 5(1)(d) 5(1)(e) 5(2) 5(2)(a) 5(2)(a)(i) 5(2)(a)(ii) 5(2)(a)(iii) 5(2)(b) 5(2)(c)
6 6(1) 6(2) 6(3) 6(4) 6(5) 6(6) 6(7) 6(8) 6(9) 6(10) 7 7(1) 7(1)(a) 7(1)(b) 7(2) 7(3) 7(4) 8 9 9(1) 9(2) 9(3)
9(4) 9(4)(a) 9(4)(a)(i) 9(4)(a)(ii) 9(4)(a)(iii) 9(4)(b) 9(5) 10 10(1) 10(1)(a) 10(1)(b) 10(2) 10(3) 11 11(1)
11(2) 11(3) 11(4) 11(5) 11(5)(a) 11(5)(b) 12 13 14 14(1) 14(1)(a) 14(1)(b) 14(2) 15 16 17 17(1) 17(2) 17(2)(a)
17(2)(b) 17(3) 17(3)(a) 17(3)(b) 17(4) 17(4)(a) 17(4)(b) 17(4)(c) 17(4)(d) 17(5) 18 18(1) 18(1)(a) 18(1)(b)
18(2) 19 20 20(1) 20(2) 20(2)(a) 20(2)(b) 20(3) 21 21(a) 21(b) 22 22(1) 22(2) 22(3) 22(3)(a) 22(3)(b) 22(4)
22(5) 22(5)(a) 22(5)(b) 22(6) 23 23(1) 23(2) 23(3) 23(4) 24 25 26 26(1) 26(1)(a) 26(1)(b) 26(1)(c) 26(1)(d)
26(2) 26(3) 27 27(1) 27(2) 28 29 29(1) 29(2) 29(2)(a) 29(2)(b) 29(2)(c) 29(3) 29(3)(a) 29(3)(b) 29(4) 29(5) 30
30(1) 30(2) 30(3) 31 32 32(1) 32(1)(a) 32(1)(b) 32(1)(c) 32(2) 32(2)(a) 32(2)(b) 32(2)(c) 32(2)(d) 32(2)(d)(i)
32(2)(i) 32(2)(d)(ii) 32(2)(ii) 32(2)(d)(iii) 32(2)(iii) 32(2)(e) 32(2)(f) 32(2)(g) 32(2)(h) 32(2)(j) 32(2)(k)
32(2)(l) 32(2)(m) 32(2)(n) 32(3) 32(4) 33 33(1) 33(2) Part1 Part2 Part3 Part3Div1 Part3Div2 Part3Div3
Part3Div4 Part4"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.CommunityDisputesResolutionAct
