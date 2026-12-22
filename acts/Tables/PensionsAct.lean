import Law
/-! Pensions Act 1956. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.PensionsAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (24 files). -/
def source : String := "e573f4d9d17c8af64badac3903f96f5dba3837a4d3e0c40babb41a6d251c9cad"

noncomputable def provisions : Table := table% "
Sch1 Sch1:Part1 Sch1:Part2 Sch1:Part3 Sch1:Part4 Sch1:1 Sch1:2 Sch1:3 Sch1:4 Sch1:5 Sch1:6 Sch1:7 Sch1:8
Sch1:9 Sch1:10 Sch1:11 Sch1:12 Sch1:13 Sch1:14 Sch1:15 Sch1:16 Sch1:17 Sch1:18 Sch1:19 Sch1:20 Sch1:21 Sch1:22
Sch1:23 Sch1:24 Sch1:25 Sch1:26 Sch1:27 Sch1:28 Sch1:29 Sch1:4(1) Sch1:4(2) Sch1:5(a) Sch1:5(b) Sch1:5(c)
Sch1:5(d) Sch1:5(e) Sch1:5(f) Sch1:5(g) Sch1:6(1) Sch1:6(1)(a) Sch1:6(1)(b) Sch1:6(2) Sch1:6(2)(a)
Sch1:6(2)(b) Sch1:6(2)(c) Sch1:6(2)(d) Sch1:6(3) Sch1:7(a) Sch1:7(b) Sch1:8(1) Sch1:8(2) Sch1:8(2)(a)
Sch1:8(2)(b) Sch1:8(2)(c) Sch1:8(2)(d) Sch1:10(1) Sch1:10(2) Sch1:10(3) Sch1:11(a) Sch1:11(b) Sch1:12(1)
Sch1:12(1)(a) Sch1:12(1)(b) Sch1:12(1)(c) Sch1:12(1)(d) Sch1:12(1)(d)(i) Sch1:12(1)(d)(ii) Sch1:12(2)
Sch1:12(2)(a) Sch1:12(2)(b) Sch1:12(2)(c) Sch1:12(3) Sch1:12(3)(a) Sch1:12(3)(b) Sch1:13(1) Sch1:13(2)
Sch1:14(1) Sch1:14(1)(a) Sch1:14(1)(b) Sch1:14(2) Sch1:14(3) Sch1:14(4) Sch1:14(5) Sch1:14(6) Sch1:14(7)
Sch1:15(1) Sch1:15(1)(a) Sch1:15(1)(a)(i) Sch1:15(1)(a)(ii) Sch1:15(1)(a)(iii) Sch1:15(1)(b) Sch1:15(1)(b)(i)
Sch1:15(1)(b)(ii) Sch1:15(2) Sch1:15(3) Sch1:15(4) Sch1:15(5) Sch1:15(6) Sch1:15(6)(a) Sch1:15(6)(b)
Sch1:15(7) Sch1:15(8) Sch1:15(9) Sch1:16(1) Sch1:16(1)(a) Sch1:16(1)(b) Sch1:16(2) Sch1:16(2)(a) Sch1:16(2)(b)
Sch1:16(3) Sch1:17(1) Sch1:17(2) Sch1:17(3) Sch1:17(3)(a) Sch1:17(3)(b) Sch1:18(1) Sch1:18(1)(a) Sch1:18(1)(b)
Sch1:18(2) Sch1:18(3) Sch1:18(4) Sch1:20(1) Sch1:20(1)(a) Sch1:20(1)(b) Sch1:20(1)(c) Sch1:20(1)(c)(i)
Sch1:20(1)(i) Sch1:20(1)(c)(ii) Sch1:20(1)(ii) Sch1:20(1)(c)(iii) Sch1:20(1)(iii) Sch1:20(1)(c)(iv)
Sch1:20(1)(iv) Sch1:20(2) Sch1:20(3) Sch1:20(3)(a) Sch1:20(3)(b) Sch1:20(3)(b)(i) Sch1:20(3)(b)(ii)
Sch1:20(3)(c) Sch1:20(4) Sch1:20(5) Sch1:20(6) Sch1:20(6)(a) Sch1:20(6)(b) Sch1:20(7) Sch1:20(8) Sch1:20(9)
Sch1:20(9)(a) Sch1:20(9)(b) Sch1:20(10) Sch1:20(11) Sch1:20(11)(a) Sch1:20(11)(b) Sch1:20(11)(c)
Sch1:20(11)(d) Sch1:20(12) Sch1:20(12)(a) Sch1:20(12)(b) Sch1:20(12)(c) Sch1:20(13) Sch1:20(14) Sch1:21(1)
Sch1:21(1)(a) Sch1:21(1)(b) Sch1:21(1)(c) Sch1:21(1)(d) Sch1:21(1)(e) Sch1:21(1)(f) Sch1:21(1)(g)
Sch1:21(1)(h) Sch1:21(2) Sch1:21(2)(a) Sch1:21(2)(b) Sch1:21(2)(c) Sch1:21(2)(d) Sch1:21(2)(d)(i)
Sch1:21(2)(d)(ii) Sch1:21(3) Sch1:21(3)(a) Sch1:21(3)(b) Sch1:21(3)(c) Sch1:21(4) Sch1:21(4)(a) Sch1:21(4)(b)
Sch1:21(5) Sch1:21(6) Sch1:21(6)(a) Sch1:21(6)(b) Sch1:21(7) Sch1:21(8) Sch1:21(8)(a) Sch1:21(8)(b) Sch1:22(1)
Sch1:22(1)(a) Sch1:22(1)(b) Sch1:22(1)(c) Sch1:22(1)(d) Sch1:22(2) Sch1:22(3) Sch1:22(3)(a) Sch1:22(3)(b)
Sch1:22(3)(c) Sch1:22(4) Sch1:22(4)(a) Sch1:22(4)(a)(i) Sch1:22(4)(a)(ii) Sch1:22(4)(b) Sch1:22(5)
Sch1:22(5)(a) Sch1:22(5)(b) Sch1:22(5)(c) Sch1:22(5)(d) Sch1:22(5)(e) Sch1:22(5)(f) Sch1:22(6) Sch1:22(6)(a)
Sch1:22(6)(b) Sch1:22(6)(c) Sch1:22(6)(d) Sch1:22(6)(d)(i) Sch1:22(6)(d)(ii) Sch1:22(7) Sch1:23(1)
Sch1:23(1)(a) Sch1:23(1)(b) Sch1:23(2) Sch1:23(2)(a) Sch1:23(2)(b) Sch1:23(3) Sch1:23(3)(a) Sch1:23(3)(b)
Sch1:23(3)(b)(i) Sch1:23(3)(b)(ii) Sch1:23(4) Sch1:23(5) Sch1:23(6) Sch1:23(7) Sch1:23(7)(a) Sch1:23(7)(b)
Sch1:23(8) Sch1:23(9) Sch1:23(9)(a) Sch1:23(9)(b) Sch1:23(10) Sch1:23(11) Sch1:23(12) Sch1:24(1) Sch1:24(2)
Sch1:24(3) Sch1:24(3)(a) Sch1:24(3)(b) Sch1:24(4) Sch1:24(4)(a) Sch1:24(4)(b) Sch1:24(5) Sch1:25(1)
Sch1:25(1)(a) Sch1:25(1)(b) Sch1:25(2) Sch1:27(1) Sch1:27(2) Sch1:27(3) Sch1:27(4) Sch2 Sch3 1 2 2(a) 2(a)(i)
2(a)(ii) 2(a)(iii) 2(b) 3 3(1) 3(1)(a) 3(1)(b) 3(2) 3(3) 3(3)(a) 3(3)(b) 3(3)(b)(i) 3(3)(b)(ii) 3(4) 3(4)(a)
3(4)(b) 4 4(1) 4(2) 4(3) 4(4) 5 5(1) 5(2) 5(2)(a) 5(2)(b) 5(2)(c) 5(2)(d) 5(2)(e) 5(3) 5(4) 5(5) 6 6(1) 6(2)
6(3) 6(4) 6(5) 6(6) 6(7) 6(7)(a) 6(7)(b) 6(7)(c) 7 8 8(1) 8(2) 9 9(a) 9(b) 9(c) 9(d) 9(d)(i) 9(d)(ii) 10 11
11(1) 11(2) 11(2)(a) 11(2)(b) 11(2)(c) 11(2)(d) 11(2)(e) 11(2)(f) 11(2)(g) 11(2)(h) 11(2)(i) 11(3) 11(3)(a)
11(3)(a)(i) 11(3)(a)(ii) 11(3)(b) 11(4) 11(5) 11(5)(a) 11(5)(b) 11(5)(c) 11(6) 11(6)(a) 11(6)(b) 11(6)(c)
11(6)(c)(i) 11(6)(c)(ii) 11(7) 12 12(1) 12(2) 13 13(a) 13(b) 13(c) 13(d) 13(e) 13(f) 13(g) 14 14(1) 14(2)
14(3) 14(4) 14(5) 14(6) 15 15(a) 15(b) 16 16(1) 16(2) 16(3) 17 17(1) 17(2) 17(3) 17(3)(a) 17(3)(b) 17(3)(c)
17(3)(d) 17(4) 17(5) 18 18(1) 18(2) 18(3) 19 19(1) 19(1)(a) 19(1)(b) 19(1)(c) 19(2) 19(2)(a) 19(2)(b) 19(2)(c)
19(3) 20 20(1) 20(1)(a) 20(1)(a)(i) 20(1)(a)(ii) 20(1)(b) 20(1)(c) 20(1)(d) 20(2) 20(2)(a) 20(2)(b) 20(2)(c)
20(2)(d) 20(3) 20(4) 20(5) 21 21(1) 21(2) 21(2)(a) 21(2)(b) 21(2)(c) Part1 Part2 Part3 Part4"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.PensionsAct
