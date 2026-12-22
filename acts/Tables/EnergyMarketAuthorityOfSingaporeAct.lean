import Law
/-! Energy Market Authority of Singapore Act 2001. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.EnergyMarketAuthorityOfSingaporeAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (34 files). -/
def source : String := "9a35cd7bef2cd2b0d9e20d04374df121a665db6204d59b12f88886374076a744"

noncomputable def provisions : Table := table% "
Sch1 Sch1:1 Sch1:1(1) Sch1:1(2) Sch1:2 Sch1:2(1) Sch1:2(2) Sch1:3 Sch1:4 Sch1:5 Sch1:6 Sch1:6(a) Sch1:6(b)
Sch1:6(c) Sch1:6(d) Sch1:6(e) Sch1:6(f) Sch1:7 Sch1:8 Sch1:8(a) Sch1:8(b) Sch1:8(c) Sch1:9 Sch1:9(1) Sch1:9(2)
Sch1:9(3) Sch1:9(4) Sch1:10 Sch1:11 Sch1:11(1) Sch1:11(2) Sch1:11(3) Sch1:12 Sch1:13 Sch1:13(1) Sch1:13(2)
Sch1:14 Sch1:14(1) Sch1:14(2) Sch1:14(3) Sch2 Sch2:1 Sch2:1(a) Sch2:1(b) Sch2:2 Sch2:3 Sch2:4 Sch2:5 Sch2:6 1
2 2(a) 2(b) 2(a)(i) 2(a)(ii) 3 3(a) 3(b) 3(c) 4 4(1) 4(2) 5 5(1) 5(1)(a) 5(1)(b) 5(2) 6 6(1) 6(1)(a)
6(1)(a)(i) 6(1)(a)(ii) 6(1)(b) 6(1)(c) 6(1)(d) 6(1)(e) 6(1)(f) 6(1)(g) 6(1)(h) 6(1)(i) 6(2) 6(2)(a) 6(2)(b)
6(3) 7 7(1) 7(2) 7(3) 8 8(1) 8(2) 8(2)(a) 8(2)(b) 8(2)(b)(i) 8(2)(b)(ii) 8(2)(b)(iii) 8(3) 8(4) 8(5) 9 9(1)
9(2) 9(2)(a) 9(2)(b) 9(3) 11 12 12A 13 14 15 16 16(1) 16(2) 17 18 20 20(1) 20(2) 21 21(1) 21(2) 21(3) 21(4)
21(4)(a) 21(4)(b) 22 22(1) 22(1)(a) 22(1)(b) 22(2) 23 23(1) 23(2) 24 25 25(1) 25(2) 25(3) 26 27 27(1) 27(1)(a)
27(1)(b) 27(1)(c) 27(2) 27(2)(a) 27(2)(b) 27(2)(c) 28 28(1) 28(2) 29 30 30(1) 30(2) 30(3) 31 Part1 Part2 Part3
Part4 Part5"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

/-- Printed as deleted, repealed, omitted or spent. -/
noncomputable def deleted : Tree Nat := table% "
10 19"

theorem deleted_absent : ∀ k ∈ deleted, ¬ k ∈ provisions := absent sorted (by decide +kernel)

end Law.EnergyMarketAuthorityOfSingaporeAct
