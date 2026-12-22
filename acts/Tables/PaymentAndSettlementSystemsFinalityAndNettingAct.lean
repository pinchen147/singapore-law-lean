import Law
/-! Payment and Settlement Systems (Finality and Netting) Act 2002. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.PaymentAndSettlementSystemsFinalityAndNettingAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (30 files). -/
def source : String := "5f1bfa2fb4781e4f6c44897e1bedea10cf41d97e23edb06924d8f4b5e3192764"

noncomputable def provisions : Table := table% "
1 2 2(1) 2(1)(a) 2(1)(a)(i) 2(1)(a)(ii) 2(1)(b) 2(1)(c) 2(2) 2(2)(a) 2(2)(b) 3 3(1) 3(1)(a) 3(1)(b) 3(1)(c)
3(2) 3(2)(a) 3(2)(b) 4 4(1) 4(1)(a) 4(1)(a)(i) 4(1)(a)(ii) 4(1)(a)(iii) 4(1)(a)(iv) 4(1)(a)(v) 4(1)(b) 4(1)(c)
4(2) 4(3) 4(4) 4A 4A(1) 4A(1)(a) 4A(1)(b) 4A(2) 5 5(1) 5(2) 6 6(1) 6(1)(a) 6(1)(b) 6(2) 6(3) 7 7(1) 7(1)(a)
7(1)(b) 7(1)(c) 7(2) 8 8(1) 8(1)(a) 8(1)(b) 8(1)(c) 8(2) 8(2)(a) 8(2)(b) 8(3) 8(4) 9 9(a) 9(b) 9(c) 10 11
11(1) 11(2) 11(2)(a) 11(2)(b) 12 12(a) 12(b) 12(c) 13 13(a) 13(b) 13(c) 13(c)(i) 13(c)(ii) 13(d) 14 14(a)
14(b) 15 15(1) 15(1)(a) 15(1)(b) 15(2) 15(2)(a) 15(2)(b) 15(2)(c) 15A 15A(1) 15A(1)(a) 15A(1)(b) 15A(1)(c)
15A(2) 15A(3) 15A(4) 15A(5) 15A(5)(a) 15A(5)(b) 15A(6) 15B 15B(1) 15B(1)(a) 15B(1)(b) 15B(2) 15B(3) 16 16(1)
16(1)(a) 16(1)(b) 16(1)(c) 16(2) 16(3) 16(3)(a) 16(3)(b) 17 17(1) 17(2) 17(3) 17(4) 17A 17A(1) 17A(1)(a)
17A(1)(b) 17A(2) 17A(2)(a) 17A(2)(a)(i) 17A(2)(a)(ii) 17A(2)(b) 17A(2)(b)(i) 17A(2)(b)(ii) 17A(2)(b)(iii)
17A(3) 17A(4) 17A(4)(a) 17A(4)(b) 17A(5) 17A(6) 17A(6)(a) 17A(6)(b) 17B 17B(1) 17B(1)(a) 17B(1)(b) 17B(2)
17B(2)(a) 17B(2)(a)(i) 17B(2)(a)(ii) 17B(2)(a)(iii) 17B(2)(b) 17B(2)(b)(i) 17B(2)(b)(ii) 17B(2)(b)(iii) 17B(3)
17B(4) 17B(4)(a) 17B(4)(b) 17B(5) 17B(6) 17B(6)(a) 17B(6)(b) 17C 17C(1) 17C(2) 17C(2)(a) 17C(2)(b) 18 19 19(1)
19(1)(a) 19(1)(b) 19(2) 19(2)(a) 19(2)(b) 19(3) 19A 19A(1) 19A(2) 19A(2)(a) 19A(2)(b) 19A(2)(b)(i)
19A(2)(b)(i)(A) 19A(2)(b)(i)(B) 19A(2)(b)(i)(C) 19A(2)(b)(ii) 19A(3) 19A(3)(a) 19A(3)(b) 19A(4) 19A(5) 19A(6)
20 20(1) 20(2) 20(3) 20(3)(a) 20(3)(b) 20A 20A(1) 20A(1)(a) 20A(1)(b) 20A(1)(c) 20A(2) 20A(2)(a) 20A(2)(b)
20A(2)(c) 20A(2)(d) 20A(3) 20A(3)(a) 20A(3)(b) 20A(3)(c) 20A(4) 20A(5) 20A(6) 20B 20B(1) 20B(2) 20B(2)(a)
20B(2)(b) 20B(2)(b)(i) 20B(2)(b)(ii) 20B(3) 20B(3)(a) 20B(3)(b) 20B(4) 21 Part1 Part2 Part3 Part4"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.PaymentAndSettlementSystemsFinalityAndNettingAct
