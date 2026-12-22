import Law
/-! Education Act 1957. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.EducationAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (68 files). -/
def source : String := "fe6fb29ad440565fa6358875f0b78a76bbe659f8de74cdc41952440475d2847b"

noncomputable def provisions : Table := table% "
Sch Sch:Part1 Sch:Part2 Sch:2 Sch:2(a) Sch:2(a)(i) Sch:2(a)(ii) Sch:2(b) Sch:2(c) Sch:2(d) Sch:2(e)
Sch:2(e)(i) Sch:2(e)(ii) Sch:2(e)(iii) Sch:2(f) Sch:2(f)(i) Sch:2(f)(ii) Sch:2(g) Sch:2(g)(i) Sch:2(g)(ii)
Sch:2(h) Sch:2(i) Sch:2(j) Sch:2(k) Sch:2(l) Sch:3 Sch:4 Sch:4(a) Sch:4(a)(i) Sch:4(a)(ii) Sch:4(a)(iii)
Sch:4(a)(iv) Sch:4(a)(v) Sch:4(b) Sch:5 Sch:5(i) Sch:5(xi) Sch:5(ii) Sch:5(xii) Sch:5(iii) Sch:5(xiii)
Sch:5(iv) Sch:5(xiv) Sch:5(v) Sch:5(xv) Sch:5(vi) Sch:5(xvi) Sch:5(vii) Sch:5(xvii) Sch:5(viii) Sch:5(xviii)
Sch:5(ix) Sch:5(xix) Sch:5(x) Sch:5(xx) Sch:7 Sch:7(i) Sch:7(iv) Sch:7(ii) Sch:7(v) Sch:7(iii) Sch:7(vi) Sch:8
Sch:9 Sch:1 Sch:3(a) Sch:3(b) Sch:3(c) Sch:3(d) Sch:2(b)(ii) Sch:1(b) Sch:6 Sch:10 Sch:10(a) Sch:10(b)
Sch:10(c) Sch:11 Sch:11(a) Sch:11(b) Sch:12 Sch:13 1 2 2(a) 2(b) 3 4 4(a) 4(b) 4(c) 4A 4A(1) 4A(1)(a) 4A(1)(b)
4A(2) 4A(2)(a) 4A(2)(b) 4A(2)(c) 4A(2)(d) 4A(2)(e) 4A(3) 5 6 6(1) 6(2) 6(2)(a) 6(2)(b) 6(2)(c) 6(3) 6(4) 6(5)
6(6) 6(7) 6(8) 6(9) 7 7(a) 7(b) 8 9 9(1) 9(2) 9(2)(a) 9(2)(b) 9(2)(c) 9(2)(d) 9(2)(e) 9(2)(f) 9(3) 9(4) 9(5)
9(6) 9(7) 9(8) 9(9) 9(10) 10 10(1) 10(2) 10(3) 11 12 12(1) 12(2) 12(3) 12(4) 13 13(1) 13(2) 13(2)(a) 13(2)(b)
13(2)(c) 13(2)(d) 13(3) 13(4) 13(5) 13(6) 13(7) 14 14(1) 14(2) 14(3) 14(4) 14(5) 14(6) 15 16 16(a) 16(b) 16(c)
16(d) 17 18 19 19(1) 19(1)(a) 19(1)(b) 19(1)(c) 19(1)(d) 19(2) 20 20(a) 20(b) 20(c) 21 22 22(1) 22(2) 22(3) 23
23(1) 23(1)(a) 23(1)(b) 23(1)(c) 23(2) 23(3) 23(3)(a) 23(3)(b) 23(3)(c) 23(3)(d) 23(4) 24 24(a) 24(b) 24(c)
24(d) 24(e) 24(f) 24(g) 24(h) 24(i) 24(j) 24(k) 24(l) 24(m) 24(n) 24(o) 24(p) 24(q) 24(r) 25 25(1) 25(1)(a)
25(1)(b) 25(1)(c) 25(1)(d) 25(1)(e) 25(2) 26 26(1) 26(2) 26(3) 27 27(1) 27(2) 28 28(1) 28(2) 28(3) 29 29(a)
29(b) 29(c) 29(c)(i) 29(c)(ii) 29(d) 29(e) 30 30(1) 30(2) 31 31(1) 31(2) 32 33 33(a) 33(b) 33(c) 33(d) 33(e)
33(f) 34 34(a) 34(b) 34(c) 34(d) 34(e) 34(f) 34(g) 35 36 37 38 38(a) 38(b) 38(c) 38(d) 38(e) 38(f) 38(g) 38(h)
39 39(a) 39(b) 39(c) 39(d) 40 40(1) 40(2) 41 41(1) 41(2) 41(3) 42 42(a) 42(b) 43 43(1) 43(1)(a) 43(1)(b) 43(2)
44 44(1) 44(2) 45 46 47 48 48(1) 48(2) 48(2)(a) 48(2)(b) 49 49(1) 49(2) 49(3) 49(4) 50 51 51(a) 51(b) 51(c) 52
53 53(1) 53(2) 53(3) 53(4) 54 54(1) 54(2) 54(3) 55 55(1) 55(2) 56 56(1) 56(2) 56(3) 57 58 59 60 60(1) 60(2)
60(3) 61 61(1) 61(1)(a) 61(1)(b) 61(1)(c) 61(1)(d) 61(1)(e) 61(1)(f) 61(1)(g) 61(1)(h) 61(1)(i) 61(1)(j)
61(1)(k) 61(1)(l) 61(2) 61(3) 62 62(1) 62(1)(a) 62(1)(b) 62(1)(c) 62(1)(d) 62(1)(e) 62(1)(f) 62(2) 63 64 65 66
66(1) 66(2) 66(3) Part1 Part2 Part3 Part4 Part5 Part6 Part7 Part8 Part9 Part10 Part11 Part12 Part13"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.EducationAct
