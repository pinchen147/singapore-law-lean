import Law
/-! Terrorism (Suppression of Financing) Act 2002. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.TerrorismSuppressionOfFinancingAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (45 files). -/
def source : String := "1983a2dc5465544d0a2fd8b2c32cc424484537e630ec161d23c739af4a5128ec"

noncomputable def provisions : Table := table% "
Sch1 Sch1:1 Sch1:1(a) Sch1:1(b) Sch1:2 Sch1:2(a) Sch1:2(b) Sch1:2(c) Sch1:2(d) Sch1:2(e) Sch1:2(f) Sch1:2(g)
Sch1:2(h) Sch1:2(i) Sch1:2(j) Sch1:2(k) Sch1:2(l) Sch1:2(m) Sch1:2(n) Sch1:2(o) Sch1:2(p) Sch1:2(q) Sch1:2(r)
Sch1:2(s) Sch1:2(t) Sch1:2(u) Sch1:2(v) Sch1:2(w) Sch1:2(x) Sch1:2(y) Sch1:2(z) Sch1:2(za) Sch1:2(zb)
Sch1:2(zc) Sch1:2(zd) Sch1:2(ze) Sch1:2(zf) Sch1:2(zg) Sch1:2(zh) Sch1:2(zi) Sch1:2(zj) Sch1:2(zk) Sch1:2(zl)
Sch1:2(zm) Sch1:2(zn) Sch1:2(zo) Sch1:2(zp) Sch1:2(zq) Sch1:2(zr) Sch1:2(zs) Sch1:2(zt) Sch1:3 Sch2 Sch2:Part1
Sch2:Part2 Sch2:Part3 Sch2:Part4 Sch2:Part5 Sch2:Part6 Sch2:Part7 Sch2:1 Sch2:2 Sch2:(a) Sch2:(b) Sch2:(c)
Sch2:(d) Sch2:(d)(i) Sch2:(d)(ii) Sch2:(e) Sch2:(f) 1 2 2(1) 2(1)(a) 2(1)(b) 2(1)(c) 2(1)(d) 2(1)(e) 2(2)
2(2)(a) 2(2)(a)(i) 2(2)(a)(ii) 2(2)(a)(iii) 2(2)(a)(iv) 2(2)(a)(v) 2(2)(a)(vi) 2(2)(a)(vi)(A) 2(2)(a)(vi)(B)
2(2)(a)(vi)(C) 2(2)(a)(vii) 2(2)(a)(viii) 2(2)(a)(ix) 2(2)(b) 2(2)(b)(i) 2(2)(b)(ii) 2(3) 2(4) 2(4)(a) 2(4)(b)
2(5) 3 3(1) 3(1)(a) 3(1)(b) 3(2) 4 4(1) 4(1)(a) 4(1)(b) 4(2) 4(3) 5 5(1) 5(1)(a) 5(1)(b) 5(2) 6 6(1) 6(1)(a)
6(1)(b) 6(1)(c) 6(2) 6(3) 6A 6A(a) 6A(b) 6A(b)(i) 6A(b)(ii) 6B 7 7(1) 7(2) 7(3) 7(4) 7(4)(a) 7(4)(b) 8 8(1)
8(1)(a) 8(1)(b) 8(2) 8(3) 8(3)(a) 8(3)(b) 8(3)(c) 8(3)(c)(i) 8(3)(c)(i)(A) 8(3)(c)(i)(B) 8(3)(c)(ii) 8(4) 8(5)
8(6) 8(6)(a) 8(6)(b) 9 9(1) 9(2) 9(2)(a) 9(2)(b) 9(2)(b)(i) 9(2)(b)(ii) 9(2)(b)(iii) 9(2)(b)(iv) 9(3) 9(4) 10
10(1) 10(1)(a) 10(1)(b) 10(2) 10(2)(a) 10(2)(b) 10(2)(c) 10(2)(c)(i) 10(2)(c)(i)(A) 10(2)(c)(i)(B)
10(2)(c)(ii) 10(3) 10(4) 10A 10A(1) 10A(1)(a) 10A(1)(b) 10A(1)(b)(i) 10A(1)(b)(ii) 10A(2) 10A(3) 10A(3)(a)
10A(3)(b) 10A(4) 10B 10B(1) 10B(1)(a) 10B(1)(b) 10B(2) 10B(2)(a) 10B(2)(b) 10B(3) 10B(3)(a) 10B(3)(b)
10B(3)(b)(i) 10B(3)(b)(ii) 10B(4) 10B(4)(a) 10B(4)(b) 10B(4)(b)(i) 10B(4)(b)(ii) 10B(5) 10B(6) 10B(7) 10B(8)
10B(9) 10B(10) 11 11(1) 11(1)(a) 11(1)(a)(i) 11(1)(a)(ii) 11(1)(b) 11(2) 11(2)(a) 11(2)(b) 11(3) 11(4) 12 13
14 15 15(1) 15(1)(a) 15(1)(b) 15(2) 16 16(1) 16(1)(a) 16(1)(b) 16(2) 16(3) 16(4) 16(5) 17 17(a) 17(b) 17(c) 18
19 19(1) 19(1)(a) 19(1)(b) 19(2) 19(2)(a) 19(2)(b) 19(3) 19(4) 19(4)(a) 19(4)(b) 19(4)(c) 19(4)(c)(i)
19(4)(c)(ii) 19(5) 19(6) 19(6)(a) 19(6)(a)(i) 19(6)(a)(ii) 19(6)(b) 20 20(1) 20(2) 20(3) 21 21(a) 21(b) 22 23
23(1) 23(2) 23(3) 24 24(1) 24(2) 25 25(1) 25(1)(a) 25(1)(b) 25(1)(c) 25(2) 25(2)(a) 25(2)(b) 26 26(1) 26(2)
26(2)(a) 26(2)(b) 27 27(1) 27(2) 28 28(a) 28(b) 28(c) 29 29(a) 29(b) 30 31 32 32(1) 32(1)(a) 32(1)(b) 32(2)
32(3) 32(4) 32(4)(a) 32(4)(b) 33 33(1) 33(2) 33(3) 33(4) 33(5) 33(5)(a) 33(5)(b) 33(6) 33(7) 33(7)(a) 33(7)(b)
33(8) 33(8)(a) 33(8)(b) 34 34(1) 34(2) 35 35(a) 35(b) 36 37 38 38(a) 38(b) 39 Part1 Part2 Part3 Part4 Part5
Part6 Part7"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.TerrorismSuppressionOfFinancingAct
