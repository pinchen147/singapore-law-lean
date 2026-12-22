import Law
/-! Financial Procedure Act 1966. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.FinancialProcedureAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (29 files). -/
def source : String := "f6c728d507894cc529a9eaca3ac03cdaa211190482230adadcb0cc8ff41af907"

noncomputable def provisions : Table := table% "
Sch 1 2 2(1) 2(2) 2A 2A(1) 2A(2) 2B 2B(1) 2B(2) 3 4 5 6 6(a) 6(b) 7 7(1) 7(2) 7(3) 7(3)(a) 7(3)(b) 7(3)(c)
7(3)(d) 7(3)(e) 7(3)(f) 7(3)(g) 7(3)(h) 7(4) 7(5) 7(6) 7(7) 7(8) 7(9) 7A 7A(1) 7A(2) 7A(3) 7A(4) 7A(5)
7A(5)(a) 7A(5)(b) 8 8(1) 8(2) 8(2)(a) 8(2)(b) 8(2)(c) 8(3) 8(4) 8(5) 9 10 10(a) 10(b) 10(c) 10(d) 10(e) 11
11(1) 11(2) 12 12(1) 12(2) 12(2)(a) 12(2)(b) 12(3) 12(3)(a) 12(3)(a)(i) 12(3)(a)(ii) 12(3)(b) 12(3)(b)(i)
12(3)(b)(ii) 12(3)(c) 12(4) 13 14 15 15(1) 15(2) 16 17 17(1) 17(2) 17(3) 17(4) 17A 17A(1) 17A(2) 18 18(1)
18(1)(a) 18(1)(b) 18(1)(c) 18(1)(d) 18(1)(e) 18(1)(f) 18(1)(g) 18(1)(h) 18(2) 18(2)(a) 18(2)(b) 18(2)(b)(i)
18(2)(b)(ii) 19 19(a) 19(b) 20 20(1) 20(1)(a) 20(1)(b) 20(1)(c) 20(2) 21 22 23 24 24(1) 24(1)(a) 24(1)(b)
24(1)(c) 24(1)(d) 24(1)(e) 24(1)(f) 24(1)(g) 24(1)(h) 24(1)(h)(i) 24(1)(h)(ii) 24(2) Part1 Part1A Part2 Part3
Part4"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.FinancialProcedureAct
