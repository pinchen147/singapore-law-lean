import Law
/-! Poisons Act 1938. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.PoisonsAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (23 files). -/
def source : String := "1c79cc474f9b8ef0e8f4f40094c61928aa03d71722b3436ed6351c5ea0d2e663"

noncomputable def provisions : Table := table% "
Sch Sch:(a) Sch:(b) 1 2 3 3(1) 3(2) 4 5 6 6(1) 6(1)(a) 6(1)(a)(i) 6(1)(a)(ii) 6(1)(a)(iii) 6(1)(a)(iv)
6(1)(a)(v) 6(1)(b) 6(2) 6(2)(a) 6(2)(b) 6(2)(c) 6(2)(d) 6(3) 6(3)(a) 6(3)(b) 6(3)(b)(i) 6(3)(b)(ii) 7 7(1)
7(1)(a) 7(1)(b) 7(1)(c) 7(1)(d) 7(1)(e) 7(2) 7(3) 7(3)(a) 7(3)(b) 7(3)(c) 7(3)(d) 7(4) 7(5) 8 8(a) 8(b) 8(c)
8(d) 8(e) 8(f) 8(g) 8(g)(i) 8(g)(ii) 9 9(1) 9(1)(a) 9(1)(b) 9(2) 9(3) 9(3)(a) 9(3)(b) 9(3)(c) 9(3)(d) 10 10(1)
10(2) 10(3) 10(4) 10(5) 10(6) 11 11(1) 11(2) 11(3) 12 12(1) 12(2) 12(3) 12(4) 12(5) 13 14 14(1) 14(2) 14(3)
14(4) 15 15(1) 15(1)(a) 15(1)(b) 15(2) 16 16(1) 16(2) 16(3) 16(4) 16(5) 17 18 18(1) 18(2) 19 19(1) 19(2) 19(3)
19A 19A(1) 19A(2) 19B 20 20(1) 20(1)(a) 20(1)(b) 20(1)(c) 20(1)(c)(i) 20(1)(c)(ii) 20(1)(c)(iii) 20(1)(d)
20(1)(e) 20(1)(f) 20(1)(g) 20(1)(h) 20(1)(i) 20(1)(j) 20(1)(k) 20(1)(l) 20(1)(m) 20(1)(n) 20(2) 20(3)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.PoisonsAct
