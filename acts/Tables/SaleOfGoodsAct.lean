import Law
/-! Sale of Goods Act 1979. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.SaleOfGoodsAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (68 files). -/
def source : String := "e5056e934bafe760c71dca1234a04dd97cb07c2ade79e4d3ec4a661e098b4db9"

noncomputable def provisions : Table := table% "
Sch Sch:1 Sch:1(1) Sch:1(2) Sch:1(3) Sch:2 Sch:3 Sch:4 Sch:5 Sch:6 Sch:9 Sch:10 Sch:11 Sch:11(1) Sch:11(2)
Sch:11(3) Sch:12 Sch:13 1 1(1) 1(2) 1(3) 1(4) 2 2(1) 2(2) 2(3) 2(4) 2(5) 2(6) 3 3(1) 3(2) 3(3) 4 4(1) 4(2) 5
5(1) 5(2) 5(3) 6 7 8 8(1) 8(2) 8(3) 9 9(1) 9(2) 10 10(1) 10(2) 10(3) 11 11(1) 11(2) 11(3) 11(4) 11(5) 12 12(1)
12(2) 12(2)(a) 12(2)(b) 12(3) 12(4) 12(5) 12(5)(a) 12(5)(b) 12(5)(c) 12(6) 13 13(1) 13(2) 13(3) 13(4) 14 14(1)
14(2) 14(2A) 14(2B) 14(2B)(a) 14(2B)(b) 14(2B)(c) 14(2B)(d) 14(2B)(e) 14(2C) 14(2C)(a) 14(2C)(b) 14(2C)(c)
14(3) 14(3)(a) 14(3)(b) 14(4) 14(5) 14(6) 15 15(1) 15(2) 15(2)(a) 15(2)(b) 15(3) 15A 15A(1) 15A(1)(a)
15A(1)(b) 15A(2) 15A(3) 16 17 17(1) 17(2) 18 18(a) 18(b) 18(c) 18(d) 18(d)(i) 18(i) 18(d)(ii) 18(ii) 18(e)
18(e)(ii) 18(e)(iii) 18(e)(iii)(A) 18(e)(iii)(B) 18(e)(iv) 19 19(1) 19(2) 19(3) 20 20(1) 20(2) 20(3) 20A
20A(1) 20A(1)(a) 20A(1)(b) 20A(2) 20A(2)(a) 20A(2)(b) 20A(3) 20A(4) 20A(5) 20A(6) 20B 20B(1) 20B(1)(a)
20B(1)(b) 20B(2) 20B(3) 20B(3)(a) 20B(3)(b) 20B(3)(c) 21 21(1) 21(2) 21(2)(a) 21(2)(b) 22 23 24 25 26 26(a)
26(b) 26(c) 26(d) 27 28 29 29(1) 29(2) 29(3) 29(4) 29(5) 29(6) 30 30(1) 30(2) 30(2A) 30(2A)(a) 30(2A)(b)
30(2B) 30(3) 30(4) 31 31(1) 31(2) 32 32(1) 32(2) 32(3) 33 34 35 35(1) 35(1)(a) 35(1)(b) 35(2) 35(2)(a)
35(2)(b) 35(3) 35(4) 35(5) 35(6) 35(6)(a) 35(6)(b) 35(7) 35(8) 35A 35A(1) 35A(1)(a) 35A(1)(b) 35A(2) 35A(3)
35A(4) 36 37 37(1) 37(2) 38 38(1) 38(1)(a) 38(1)(b) 38(2) 39 39(1) 39(1)(a) 39(1)(b) 39(1)(c) 39(2) 41 41(1)
41(1)(a) 41(1)(b) 41(1)(c) 41(2) 42 43 43(1) 43(1)(a) 43(1)(b) 43(1)(c) 43(2) 44 45 45(1) 45(2) 45(3) 45(4)
45(5) 45(6) 45(7) 46 46(1) 46(2) 46(3) 46(4) 47 47(1) 47(2) 47(2)(a) 47(2)(b) 48 48(1) 48(2) 48(3) 48(4) 49
49(1) 49(2) 50 50(1) 50(2) 50(3) 51 51(1) 51(2) 51(3) 52 52(1) 52(2) 52(3) 53 53(1) 53(1)(a) 53(1)(b) 53(2)
53(3) 53(4) 54 55 55(1) 55(2) 55(3) 56 57 57(1) 57(2) 57(3) 57(4) 57(5) 57(6) 59 60 61 61(1) 61(1)(a) 61(1)(b)
61(2) 61(3) 61(4) 61(4A) 61(4B) 61(5) 62 62(1) 62(2) 62(3) 62(4) 63 Part1 Part2 Part3 Part4 Part5 Part6 Part7"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

/-- Printed as deleted, repealed, omitted or spent. -/
noncomputable def deleted : Tree Nat := table% "
40 58 Sch:7 Sch:8"

theorem deleted_absent : ∀ k ∈ deleted, ¬ k ∈ provisions := absent sorted (by decide +kernel)

end Law.SaleOfGoodsAct
