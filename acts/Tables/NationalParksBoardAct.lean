import Law
/-! National Parks Board Act 1996. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.NationalParksBoardAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (35 files). -/
def source : String := "a2d63cd3b53e3562779e630fff14cb67694a9553dc447970b5eb0980839169d8"

noncomputable def provisions : Table := table% "
Sch1 Sch1:1 Sch1:1(a) Sch1:1(b) Sch1:2 Sch1:2(1) Sch1:2(2) Sch1:2(3) Sch1:3 Sch1:4 Sch1:5 Sch1:6 Sch1:7 Sch1:8
Sch1:9 Sch1:9(a) Sch1:9(b) Sch1:10 Sch1:11 Sch1:11(a) Sch1:11(b) Sch1:11(c) Sch1:12 Sch1:13 Sch1:13(1)
Sch1:13(2) Sch1:13(3) Sch1:13(4) Sch1:13(5) Sch1:13(6) Sch1:14 Sch1:15 Sch1:16 Sch2 Sch2:1 Sch2:2 Sch2:3
Sch2:3(a) Sch2:3(b) Sch2:3(c) Sch2:3(d) Sch2:3(e) Sch2:3(f) Sch2:3(g) Sch2:4 Sch2:5 Sch2:6 Sch2:7 Sch2:8
Sch2:9 Sch2:10 Sch2:11 Sch2:12 Sch2:13 Sch2:14 Sch2:15 Sch2:16 Sch2:17 Sch2:18 Sch2:19 Sch2:20 Sch2:21 Sch2:22
Sch2:23 Sch2:24 Sch2:25 Sch3 Sch3:1 Sch3:2 Sch3:3 Sch3:4 Sch3:5 1 2 2(a) 2(b) 2(c) 2(d) 2(e) 2(f) 3 3(a) 3(b)
3(c) 4 4(1) 4(2) 4(3) 4(4) 5 6 6(1) 6(1)(a) 6(1)(b) 6(1)(c) 6(1)(d) 6(1)(e) 6(1)(e)(i) 6(1)(e)(ii)
6(1)(e)(iii) 6(1)(f) 6(1)(g) 6(1)(g)(i) 6(1)(g)(ii) 6(1)(g)(iii) 6(1)(h) 6(1)(i) 6(1)(j) 6(1)(j)(i)
6(1)(j)(ii) 6(1)(j)(iii) 6(1)(j)(iv) 6(1)(k) 6(1)(l) 6(1)(m) 6(1)(n) 6(1)(o) 6(1)(p) 6(1)(q) 6(1)(r) 6(1)(s)
6(1)(t) 6(2) 6(3) 7 7(1) 7(2) 8 8(1) 8(2) 9 10 10(1) 10(1)(a) 10(1)(b) 10(1)(c) 10(1)(d) 10(1)(e) 10(2)
10(2)(a) 10(2)(b) 10(3) 10(3)(a) 10(3)(b) 10(3)(c) 10(4) 10(5) 10(6) 10(6)(a) 10(6)(b) 10(7) 10(7)(a) 10(7)(b)
11 11(a) 11(b) 12 12(1) 12(2) 12(2)(a) 12(2)(b) 12(3) 13 13(a) 13(b) 13(b)(i) 13(b)(ii) 14 15 16 16(1) 16(2)
17 18 18(1) 18(2) 18(3) 19 20 20(1) 20(2) 21 21(1) 21(2) 22 23 23(a) 23(b) 23(c) 23(d) 23(e) 23(f) 23(g) 23(h)
24 24(1) 24(2) 24(2)(a) 24(2)(b) 24(2)(c) 24(2)(d) 24(2)(e) 24(2)(f) 24(2)(g) 24(2)(h) 24(2)(i) 24(3) 24(3)(a)
24(3)(b) 24(4) 24(4)(a) 24(4)(b) 24(4)(c) 24(4)(d) 24(4)(e) 24(4)(f) 24(4)(g) 24(4)(h) 24(5) 25 25(1) 25(1)(a)
25(1)(b) 25(2) 25(2)(a) 25(2)(b) 25(2)(c) 25(3) 25(4) 25(4)(a) 25(4)(b) 25(5) 25(6) 25(6)(a) 25(6)(b) 26 26(1)
26(2) 26(2)(a) 26(2)(b) 26(2)(c) 26(3) 26(3)(a) 26(3)(b) 26(3)(c) 26(4) 26(4)(a) 26(4)(b) 26(5) 26(6) 26(7)
26(7)(a) 26(7)(b) 27 27(a) 27(b) 28 28(1) 28(1)(a) 28(1)(b) 28(2) 29 29(1) 29(2) 30 31 31(1) 31(2) 32 32(1)
32(2) 32(2)(a) 32(2)(b) 32(2)(c) 32(2)(d) Part1 Part2 Part3 Part4 Part5 Part6 Part7 Part8"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.NationalParksBoardAct
