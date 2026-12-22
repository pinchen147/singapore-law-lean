import Law
/-! Societies Act 1966. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.SocietiesAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (42 files). -/
def source : String := "9e82a754342c609b01bb6ccfa7db3b60b728303fb4bd2c3c8a6f1cb4c7a32745"

noncomputable def provisions : Table := table% "
Sch Sch:1 Sch:1(a) Sch:1(b) Sch:1(c) Sch:2 Sch:3 Sch:4 Sch:4(a) Sch:4(b) Sch:4(c) Sch:5 Sch:6 Sch:7 Sch:8
Sch:9 Sch:10 Sch:10(a) Sch:10(b) Sch:10(c) Sch:11 Sch:12 Sch:12(a) Sch:12(b) Sch:12(c) Sch:12(d) Sch:12(e)
Sch:13 Sch:13(a) Sch:13(b) 1 2 2(a) 2(b) 2(c) 2(d) 2(e) 2(f) 2(g) 2(h) 2(i) 3 4 4(1) 4(2) 4(2)(a) 4(2)(b)
4(2)(c) 4(2)(d) 4(2)(e) 4(3) 4(3)(a) 4(3)(b) 4(3)(c) 4(3)(c)(i) 4(3)(c)(ii) 4(3)(c)(iii) 4(4) 4(5) 4A 4A(1)
4A(2) 4A(2)(a) 4A(2)(b) 4A(2)(c) 4A(2)(d) 4A(3) 4A(3)(a) 4A(3)(b) 4A(4) 4A(5) 4A(5)(a) 4A(5)(b) 4A(6) 5 6 6(1)
6(2) 7 7(1) 7(2) 8 8(1) 8(2) 8(3) 9 9(1) 9(2) 9(2)(a) 9(2)(b) 9(3) 9(4) 10 10(1) 10(2) 10(3) 10(4) 11 11(1)
11(1)(a) 11(1)(b) 11(2) 11(3) 11(4) 11A 11A(1) 11A(1)(a) 11A(1)(b) 11A(1)(c) 11A(1)(d) 11A(2) 11A(3) 11A(4)
11A(5) 11A(6) 12 12(1) 12(1)(a) 12(1)(b) 12(2) 13 13(1) 13(2) 13(3) 13(3)(a) 13(3)(b) 14 14(1) 14(1)(a)
14(1)(b) 14(2) 14(3) 14(4) 15 15(1) 15(2) 16 16(1) 16(2) 17 18 19 19(1) 19(2) 19(3) 19(4) 20 21 21(1) 21(1)(a)
21(1)(b) 21(1)(c) 21(2) 21(2)(a) 21(2)(b) 21(2)(c) 22 22(1) 22(2) 23 23(1) 23(2) 23(3) 24 24(1) 24(1)(a)
24(1)(b) 24(1)(c) 24(1)(d) 24(1)(e) 24(1)(f) 24(1)(g) 24(2) 24(3) 24(4) 24(5) 24(6) 25 25(1) 25(1)(a) 25(1)(b)
25(1)(b)(i) 25(1)(b)(ii) 25(2) 25(3) 26 27 28 28(1) 28(2) 29 29(1) 29(2) 29(3) 29(4) 29(5) 29(6) 30 30(1)
30(2) 31 31(1) 31(2) 32 33 33A 34 34(1) 34(1)(a) 34(1)(b) 34(1)(c) 34(1)(d) 34(1)(e) 34(1)(f) 34(1)(g)
34(1)(g)(i) 34(1)(g)(ii) 34(1)(h) 34(1)(i) 34(1)(j) 34(2) 34(3) 35 35(1) 35(1)(a) 35(1)(b) 35(1)(c) 35(1)(d)
35(1)(e) 35(1)(f) 35(1)(g) 35(1)(h) 35(2) 36 36(1) 36(2) 36(2)(a) 36(2)(b) 36(3) 37 38"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.SocietiesAct
