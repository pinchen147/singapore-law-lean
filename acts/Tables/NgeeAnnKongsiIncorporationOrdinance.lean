import Law
/-! Ngee Ann Kongsi (Incorporation) Ordinance 1933. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.NgeeAnnKongsiIncorporationOrdinance

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (29 files). -/
def source : String := "7e13a6ae3bbcb464201be63a5040de6fc541dafaeac105ac5cc1e387a6029701"

noncomputable def provisions : Table := table% "
Sch1 Sch1:(c) Sch2 Sch2:1 Sch2:2 Sch2:3 Sch2:4 Sch2:5 Sch2:6 Sch2:7 Sch2:8 Sch2:9 Sch2:10 Sch2:11 Sch2:12
Sch2:13 Sch2:14 Sch2:14(1) Sch2:14(2) Sch2:14(3) Sch2:14(4) Sch2:15 Sch2:15(1) Sch2:15(2) Sch2:15(3) Sch2:16
Sch2:17 Sch2:18 Sch2:19 Sch2:20 Sch2:21 1 2 3 3(1) 3(2) 3(2)(a) 3(2)(b) 3(3) 3(4) 3(5) 4 4(1) 4(2) 4(3) 5 6
6(a) 6(b) 6(c) 6(d) 6(e) 6(f) 7 7(1) 7(2) 7(2)(a) 7(2)(b) 7(2)(c) 7(2)(d) 7(3) 7(3)(a) 7(3)(b) 7(4) 7(5)
7(5)(a) 7(5)(b) 7(5A) 7(5A)(a) 7(5A)(b) 7(6) 7(6)(a) 7(6)(b) 7(6A) 7(6A)(a) 7(6A)(b) 7(7) 7(8) 7(9) 7(10)
7(11) 7(11)(a) 7(11)(b) 7(12) 7(13) 8 8(a) 8(b) 8(c) 8(d) 8(e) 8(f) 8(g) 8(h) 8(i) 8(j) 8(k) 8(l) 8(m) 8(n)
8(o) 8(p) 8(q) 8(r) 8(s) 8(t) 8(u) 8(v) 8(w) 8(x) 8(y) 9 9(1) 9(2) 9(3) 9(4) 9A 9A(1) 9A(2) 9A(2)(a) 9A(2)(b)
9A(3) 9A(4) 9B 9B(a) 9B(b) 10 10(1) 10(2) 10(3) 10(4) 11 11(1) 11(2) 11(3) 11(4) 12 12(1) 12(2) 13 13(1) 13(2)
13(3) 13(4) 14 14(1) 14(2) 14(3) 14(3)(a) 14(3)(b) 14(3)(c) 14(4) 14(5) 14(6) 14(6)(a) 14(6)(b) 14(7) 14(8)
14(8)(a) 14(8)(b) 14(8)(c) 15 16 16(1) 16(1A) 16(2) 16(3) 16(4) 16A 17 17(1) 17(2) 18 18(1) 18(2) 19 19(1)
19(2) 19(3) 20 20(1) 20(2) 20(3) 20(4) 20(5) 20(6) 20A 20A(1) 20A(1)(a) 20A(1)(b) 20A(1)(c) 20A(2) 20A(2)(a)
20A(2)(b) 20A(3) 20A(3)(a) 20A(3)(b) 20A(4) 20A(5) 20A(5)(a) 20A(5)(b) 20A(5)(c) 20A(5)(d) 20A(6) 20A(6)(a)
20A(6)(b) 20A(7) 20A(8) 20A(8)(a) 20A(8)(b) 20A(8)(c) 20B 20B(1) 20B(2) 20B(3) 20B(4) 20B(5) 20B(5)(a)
20B(5)(b) 20B(6) 20B(6)(a) 20B(6)(b) 20B(6)(c) 20B(6)(d) 20B(6)(e) 21 21(a) 21(b) 21(c) 21(d) 21(e) 21(f)
21(g) 21(h) 21(i) 21(j) 22"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.NgeeAnnKongsiIncorporationOrdinance
