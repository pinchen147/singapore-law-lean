import Law
/-! Apostille Act 2020. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.ApostilleAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (22 files). -/
def source : String := "f74e25835780bb8364516232efb38fafabd844d2671a281732d58b70da71251a"

noncomputable def provisions : Table := table% "
Sch1 Sch1:Art1 Sch1:Art1(a) Sch1:Art1(b) Sch1:Art1(c) Sch1:Art1(d) Sch1:Art2 Sch1:Art3 Sch1:Art4 Sch1:Art5
Sch1:Art6 Sch1:Art7 Sch1:Art7(a) Sch1:Art7(b) Sch1:Art8 Sch1:Art9 Sch1:Art10 Sch1:Art11 Sch1:Art12 Sch1:Art13
Sch1:Art14 Sch1:Art15 Sch1:Art15(a) Sch1:Art15(b) Sch1:Art15(c) Sch1:Art15(d) Sch1:Art15(e) Sch1:Art15(f)
Sch1:Art15(1) Sch1:Art15(2) Sch1:Art15(3) Sch1:Art15(4) Sch1:Art15(5) Sch1:Art15(7) Sch1:Art15(8)
Sch1:Art15(9) Sch2 Sch2:1 1 2 2(a) 2(b) 3 3(1) 3(2) 3(2)(a) 3(2)(b) 3(3) 4 5 5(a) 5(b) 6 6(a) 6(a)(i)
6(a)(i)(A) 6(a)(i)(B) 6(a)(i)(C) 6(a)(i)(D) 6(a)(ii) 6(a)(ii)(A) 6(a)(ii)(B) 6(b) 7 7(a) 7(b) 7(c) 8 9 9(1)
9(2) 10 10(a) 10(b) 11 11(1) 11(2) 11(3) 11(3)(a) 11(3)(b) 11(3)(c) 11(3)(d) 11(3)(d)(i) 11(3)(i)
11(3)(d)(i)(A) 11(3)(i)(A) 11(3)(d)(i)(B) 11(3)(i)(B) 11(3)(d)(i)(C) 11(3)(i)(C) 11(3)(d)(i)(D) 11(3)(i)(D)
11(3)(d)(ii) 11(3)(ii) 12 12(1) 12(1)(a) 12(1)(b) 12(2) 12(2)(a) 12(2)(b) 12(3) 12(4) 12(4)(a) 12(4)(b) 13 14
14(a) 14(a)(i) 14(a)(i)(A) 14(a)(i)(B) 14(a)(i)(C) 14(a)(i)(D) 14(a)(ii) 14(b) 14(b)(i) 14(b)(ii) 15 16 16(1)
16(1)(a) 16(1)(b) 16(2) 16(2)(a) 16(2)(b) 16(2)(c) 16(3) 17 17(1) 17(1)(a) 17(1)(b) 17(1)(c) 17(1)(d) 17(1)(e)
17(1)(f) 17(2) 17(2)(a) 17(2)(b) 18 18(1) 18(2) 18(2)(a) 18(2)(b) 18(2)(c) 18(2)(d) 18(3) 18(4) 19 19(1) 19(2)
19(2)(a) 19(2)(b) 20 20(a) 20(b) 20(c) Part1 Part2 Part3 Part4"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.ApostilleAct
