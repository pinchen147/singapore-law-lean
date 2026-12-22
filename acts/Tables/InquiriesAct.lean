import Law
/-! Inquiries Act 2007. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.InquiriesAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (18 files). -/
def source : String := "a67793b33eebaf13b09d9d2fb4499a702e3989c58dd4b4cdddbdbcd327b69688"

noncomputable def provisions : Table := table% "
Sch Sch:1 Sch:1(1) Sch:1(2) Sch:1(2)(a) Sch:1(2)(b) Sch:1(2)(c) Sch:1(2)(d) Sch:1(2)(d)(i) Sch:1(2)(d)(ii)
Sch:1(2)(e) Sch:1(2)(f) Sch:1(3) Sch:1(3)(a) Sch:1(3)(b) Sch:1(3)(c) Sch:1(4) Sch:1(5) Sch:1(6) Sch:1(7)
Sch:1(8) Sch:2 Sch:2(1) Sch:2(1)(a) Sch:2(1)(b) Sch:2(2) Sch:2(3) Sch:3 Sch:4 Sch:5 Sch:5(1) Sch:5(1)(a)
Sch:5(1)(b) Sch:5(1)(b)(i) Sch:5(1)(b)(ii) Sch:5(1)(c) Sch:5(1)(d) Sch:5(2) Sch:6 Sch:6(1) Sch:6(1)(a)
Sch:6(1)(b) Sch:6(2) Sch:7 Sch:7(1) Sch:7(1)(a) Sch:7(1)(b) Sch:7(1)(c) Sch:7(1)(d) Sch:7(1)(e) Sch:7(1)(f)
Sch:7(1)(g) Sch:7(2) Sch:8 Sch:8(1) Sch:8(2) Sch:8(3) Sch:9 Sch:9(1) Sch:9(2) Sch:9(2)(a) Sch:9(2)(b) Sch:10
Sch:10(1) Sch:10(2) Sch:11 Sch:11(1) Sch:11(2) Sch:12 Sch:12(1) Sch:12(2) Sch:12(3) Sch:12(4) Sch:12(5)
Sch:12(5)(a) Sch:12(5)(b) Sch:13 Sch:14 Sch:14(1) Sch:14(1)(a) Sch:14(1)(b) Sch:14(1)(c) Sch:14(2) Sch:15
Sch:15(1) Sch:15(1)(a) Sch:15(1)(b) Sch:15(2) Sch:15(3) Sch:15(4) Sch:15(5) Sch:15(6) Sch:15(7) Sch:16
Sch:16(a) Sch:16(b) 1 2 3 3(1) 3(1)(a) 3(1)(b) 3(1)(c) 3(2) 3(2)(a) 3(2)(b) 3(2)(c) 3(2)(d) 3(2)(e) 3(3) 3(4)
4 4(1) 4(2) 4(3) 4(4) 4(5) 4(5)(a) 4(5)(b) 4(5)(b)(i) 4(5)(b)(ii) 4(6) 4(7) 4(8) 5 6 6(a) 6(b) 6(c) 6(d) 6(e)
7 7(1) 7(2) 7(2)(a) 7(2)(b) 7(3) 8 9 9(1) 9(1)(a) 9(1)(b) 9(1)(c) 9(1)(d) 9(2) 9(2)(a) 9(2)(b) 9(2)(c) 9(2)(d)
9(2)(e) 9(3) 9(4) 10 10(1) 10(2) 10(3) 10(4) 10(5) 10(5)(a) 10(5)(b) 10(5)(b)(i) 10(5)(b)(ii) 10(6) 10(7)
10(8) 11 12 12(a) 12(b) 12(c) 12(d) 12(e) 13 13(1) 13(2) 13(2)(a) 13(2)(b) 13(3) 14 15 15(1) 15(2) 15(2)(a)
15(2)(b) 15(3) 15(3)(a) 15(3)(b) 16 16(1) 16(2) 16(2)(a) 16(2)(b) 16(3) 16(3)(a) 16(3)(b) 17 Part1 Part2 Part3
Part4 Part5"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.InquiriesAct
