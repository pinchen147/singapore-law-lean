import Law
/-! Bretton Woods Agreements Act 1966. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.BrettonWoodsAgreementsAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (15 files). -/
def source : String := "7f17f779581811f27897aeeee9da573645cdad3136b3e1c6dd5d42cafe29cdc3"

noncomputable def provisions : Table := table% "
Sch1 Sch1:1 Sch1:1(a) Sch1:1(b) Sch1:1(c) Sch1:2 Sch1:3 Sch1:4 Sch1:5 Sch1:6 Sch1:6(b) Sch1:7 Sch1:8 Sch1:8(a)
Sch1:8(b) Sch1:9 Sch2 Sch2:1 Sch2:1(a) Sch2:1(b) Sch2:1(c) Sch2:1(d) Sch2:1(e) Sch2:2 Sch2:3 Sch2:4 Sch2:4(a)
Sch2:4(a)(i) Sch2:4(a)(ii) Sch2:4(b) Sch2:5 Sch2:6 Sch2:6(a) Sch2:6(b) Sch2:6(c) Sch2:6(d) Sch2:6(e) Sch2:7 1
2 2(a) 2(b) 3 3(a) 3(b) 4 4(1) 4(2) 4(3) 5 5(1) 5(1)(a) 5(1)(b) 5(1)(c) 5(2) 6 6(a) 6(b) 6(c) 6(d) 6A 6A(1)
6A(2) 6A(2)(a) 6A(2)(b) 6A(2)(c) 6A(2)(c)(i) 6A(2)(c)(ii) 6A(2)(d) 6A(3) 6A(4) 7 7(1) 7(2) 7(3) 7(4) 8 8(a)
8(b) 9 10 11 11(1) 11(2) 12"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.BrettonWoodsAgreementsAct
