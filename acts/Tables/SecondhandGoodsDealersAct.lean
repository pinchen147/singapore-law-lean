import Law
/-! Secondhand Goods Dealers Act 2007. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.SecondhandGoodsDealersAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (23 files). -/
def source : String := "599f0a0ddf7c3609d4ed435929d3c8d9f62607d90fb8c17f950ce77a7e693fc8"

noncomputable def provisions : Table := table% "
Sch Sch:1 Sch:2 Sch:3 Sch:4 Sch:5 Sch:6 Sch:7 Sch:8 Sch:9 Sch:10 Sch:10(a) Sch:10(b) Sch:10(c) Sch:10(d)
Sch:10(e) Sch:10(f) Sch:10(g) Sch:10(h) Sch:10(i) Sch:10(j) Sch:10(k) Sch:10(l) Sch:10(m) Sch:10(n) Sch:10(o)
Sch:10(p) Sch:10(q) Sch:10(r) Sch:10(s) Sch:10(t) Sch:11 1 2 2(1) 2(2) 2(3) 3 3(a) 3(b) 4 4(1) 4(2) 5 5(1)
5(1)(a) 5(1)(b) 5(1)(b)(i) 5(1)(b)(ii) 5(2) 5(3) 5(4) 5(4)(a) 5(4)(b) 5(5) 5(6) 5(7) 5(7)(a) 5(7)(b) 6 6(a)
6(b) 6(c) 7 7(1) 7(2) 8 8(1) 8(1)(a) 8(1)(a)(i) 8(1)(a)(ii) 8(1)(a)(iii) 8(1)(a)(iv) 8(1)(a)(v) 8(1)(a)(vi)
8(1)(a)(vii) 8(1)(a)(viii) 8(1)(b) 8(2) 8(3) 8(4) 8(5) 8(6) 9 9(1) 9(2) 10 10(1) 10(1)(a) 10(1)(b) 10(2) 10(3)
10(4) 10(5) 10(5)(a) 10(5)(b) 11 11(1) 11(2) 11(2)(a) 11(2)(b) 11(3) 12 12(1) 12(2) 12(3) 12(4) 13 13(1) 13(2)
14 14(1) 14(2) 14(3) 14(3)(a) 14(3)(b) 15 15(1) 15(1)(a) 15(1)(b) 15(2) 15(3) 15(3)(a) 15(3)(b) 15(4) 15(4)(a)
15(4)(b) 15(5) 15(5)(a) 15(5)(b) 16 16(1) 16(2) 17 18 19 19(1) 19(2) 19(3) 20 20(1) 20(2) 21 22 22(a) 22(b)
22(c) 22(d)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.SecondhandGoodsDealersAct
