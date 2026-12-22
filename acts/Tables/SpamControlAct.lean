import Law
/-! Spam Control Act 2007. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.SpamControlAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (21 files). -/
def source : String := "3ba1474024b2fbcb4106a73dbf535c4b2b8db1e16b37461a9ea900671dc47f41"

noncomputable def provisions : Table := table% "
Sch1 Sch1:1 Sch1:2 Sch2 Sch2:1 Sch2:2 Sch2:2(1) Sch2:2(1)(a) Sch2:2(1)(b) Sch2:2(2) Sch2:2(3) Sch2:2(3)(a)
Sch2:2(3)(b) Sch2:2(4) Sch2:2(4)(a) Sch2:2(4)(b) Sch2:2(5) Sch2:2(5)(a) Sch2:2(5)(a)(i) Sch2:2(5)(a)(ii)
Sch2:2(5)(b) Sch2:2(6) Sch2:2(7) Sch2:2(8) Sch2:2(9) Sch2:3 Sch2:3(1) Sch2:3(1)(a) Sch2:3(1)(b) Sch2:3(1)(c)
Sch2:3(1)(d) Sch2:3(2) Sch2:3(3) 1 2 2(a) 2(b) 3 3(1) 3(1)(a) 3(1)(b) 3(1)(c) 3(1)(d) 3(1)(e) 3(1)(f) 3(1)(g)
3(1)(h) 3(1)(i) 3(1)(j) 3(1)(k) 3(1)(l) 3(1)(m) 3(1)(n) 3(1)(o) 3(2) 3(2)(a) 3(2)(b) 3(3) 3(3)(a) 3(3)(b)
3(3)(c) 3(4) 3(5) 4 4(1) 4(2) 4(2)(a) 4(2)(b) 4(3) 4A 4A(a) 4A(b) 5 5(1) 5(1)(a) 5(1)(b) 5(2) 5(3) 6 6(1)
6(1)(a) 6(1)(b) 6(1)(c) 6(2) 7 7(1) 7(2) 7(2)(a) 7(2)(b) 7(2)(b)(i) 7(2)(b)(ii) 7(2)(b)(ii)(A) 7(2)(b)(ii)(B)
7(2)(c) 7(2)(d) 7(2)(d)(i) 7(2)(d)(ii) 7(2)(e) 7(3) 8 8(1) 8(2) 9 9(a) 9(b) 10 11 12 12(1) 12(1)(a) 12(1)(b)
12(1)(c) 12(1)(d) 12(2) 12(2)(a) 12(2)(b) 13 13(1) 13(1)(a) 13(1)(b) 13(2) 14 14(1) 14(1)(a) 14(1)(b) 14(1)(c)
14(2) 14(3) 14(3)(a) 14(3)(b) 14(3)(b)(i) 14(3)(b)(ii) 14(4) 14(4)(a) 14(4)(b) 14(4)(c) 14(4)(d) 14(4)(e)
14(5) 15 15(a) 15(b) 16 16(1) 16(1)(a) 16(1)(b) 16(2) 17 17(1) 17(2) 18 18(a) 18(b) Part1 Part2 Part3 Part4
Part5"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.SpamControlAct
