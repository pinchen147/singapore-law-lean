import Law
/-! Significant Infrastructure Government Loan Act 2021. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.SignificantInfrastructureGovernmentLoanAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (25 files). -/
def source : String := "e6edadfe99fada12aad6fc23a943afa27f5e85e4f8087509ee44488f09fc41ab"

noncomputable def provisions : Table := table% "
1 2 2(a) 2(b) 2(b)(i) 2(b)(ii) 2(b)(iii) 2(b)(iv) 2(b)(v) 2(b)(vi) 2(b)(vii) 2(c) 3 4 4(1) 4(2) 4(3) 4(3)(a)
4(3)(b) 4(3)(c) 4(3)(d) 5 5(1) 5(1)(a) 5(1)(a)(i) 5(1)(a)(ii) 5(1)(b) 5(2) 5(2)(a) 5(2)(a)(i) 5(2)(a)(ii)
5(2)(b) 5(3) 5(4) 5(5) 5(5)(a) 5(5)(b) 5(5)(b)(i) 5(5)(b)(ii) 5(5)(c) 6 6(a) 6(b) 7 8 9 10 10(1) 10(1)(a)
10(1)(b) 10(2) 11 11(1) 11(2) 11(2)(a) 11(2)(b) 11(2)(c) 11(2)(c)(i) 11(2)(c)(ii) 11(2)(c)(iii) 11(3) 11(3)(a)
11(3)(b) 11(3)(c) 11(4) 11(4)(a) 11(4)(b) 11(4)(c) 11(5) 11(5)(a) 11(5)(b) 11(6) 11(6)(a) 11(6)(b) 11(7)
11(7)(a) 11(7)(b) 11(7)(c) 12 12(a) 12(b) 12(b)(i) 12(b)(ii) 13 13(1) 13(2) 13(2)(a) 13(2)(b) 13(3) 13(3)(a)
13(3)(b) 13(4) 14 14(1) 14(2) 14(3) 14(3)(a) 14(3)(b) 15 15(a) 15(b) 15(c) 16 17 17(1) 17(1)(a) 17(1)(b) 17(2)
17(2)(a) 17(2)(b) 17(3) 18 18(1) 18(2) 18(2)(a) 18(2)(b) 18(3) 18(4) 18(5) 19 19(1) 19(1)(a) 19(1)(b)
19(1)(b)(i) 19(1)(b)(ii) 19(1)(b)(iii) 19(1)(c) 19(2) 20 20(1) 20(2) 20(2)(a) 20(2)(b) 20(2)(c) 20(2)(d) 20(3)
21 21(1) 21(2) 21(2)(a) 21(2)(b) 21(3) 21(3)(a) 21(3)(b) 21(4) 21(5) 22 22(1) 22(1)(a) 22(1)(b) 22(2) 23 23(1)
23(2) 24 24(a) 24(b) 24(c) 24(d) 25 Part1 Part2 Part3 Part4 Part5"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.SignificantInfrastructureGovernmentLoanAct
