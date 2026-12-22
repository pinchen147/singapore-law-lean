import Law
/-! Criminal Law (Temporary Provisions) Act 1955. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.CriminalLawTemporaryProvisionsAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (57 files). -/
def source : String := "96412ec2ce56217169c42fd47da56f16f529efb6cd3a2379556cb60f976de07f"

noncomputable def provisions : Table := table% "
Sch1 Sch1:Part1 Sch1:Part2 Sch1:1 Sch1:2 Sch1:3 Sch1:4 Sch1:5 Sch1:6 Sch1:7 Sch1:8 Sch1:9 Sch1:10 Sch1:11
Sch1:12 Sch1:13 Sch1:14 Sch1:15 Sch1:16 Sch1:17 Sch1:18 Sch1:19 Sch1:20 Sch1:21 Sch1:22 Sch1:23 Sch1:24
Sch1:25 Sch1:26 Sch1:27 Sch1:28 Sch1:28(a) Sch1:28(b) Sch1:28(c) Sch1:28(d) Sch1:28(e) Sch1:28(f) Sch1:28(g)
Sch1:29 Sch1:29(a) Sch1:29(b) Sch1:29(c) Sch1:29(d) Sch1:29(e) Sch1:29(f) Sch1:30 Sch1:31 Sch1:(2) Sch1:(3)
Sch1:(4) Sch1:(5) Sch1:(6) Sch1:(7) Sch1:(1) Sch1:(7)(name) Sch2 Sch2:1 Sch2:2 Sch3 Sch3:1 Sch3:2 Sch3:3
Sch3:4 Sch3:5 Sch3:6 Sch3:7 Sch3:8 Sch4 Sch4:1 1 1(1) 1(2) 1(3) 2 2(a) 2(b) 2(c) 3 3(1) 3(2) 3(3) 3(4) 3(5) 4
4(1) 4(2) 4(3) 4(4) 4(4)(a) 4(4)(b) 5 5(a) 5(b) 6 6(1) 6(1)(a) 6(1)(b) 6(1)(c) 6(2) 6(2)(a) 6(2)(b) 6(2)(c)
6(3) 6(4) 6(4)(a) 6(4)(b) 6(4)(c) 6(5) 6(5)(a) 6(5)(b) 6(5)(c) 6(6) 6(6)(a) 6(6)(b) 6(6)(c) 6(7) 6(8) 6(9)
6(10) 6(10)(a) 6(10)(b) 6(10)(c) 7 8 9 9(1) 9(2) 10 10(a) 10(b) 11 12 13 13(1) 13(2) 13(3) 13(4) 14 14(1)
14(2) 14(2)(a) 14(2)(b) 14(3) 14(4) 15 16 16(1) 16(2) 16(3) 17 17(1) 17(2) 18 19 20 21 22 22(1) 22(2) 23 24
24(1) 24(2) 25 25(1) 25(2) 25(3) 26 26(1) 26(2) 27 27(1) 27(1)(a) 27(1)(b) 27(1)(c) 27(1)(d) 27(2) 27(3)
27(3)(a) 27(3)(b) 27(3)(c) 27A 27A(1) 27A(1)(a) 27A(1)(b) 27A(1)(c) 27A(1)(d) 27A(2) 27A(2)(a) 27A(2)(b)
27A(2)(c) 27A(3) 27A(3)(a) 27A(3)(b) 27A(3)(c) 27A(4) 27A(4)(a) 27A(4)(b) 27A(5) 27A(5)(a) 27A(5)(b) 27A(6)
27B 27B(1) 27B(1)(a) 27B(1)(b) 27B(1)(c) 27B(2) 27B(3) 27B(4) 27C 27C(1) 27C(1)(a) 27C(1)(b) 27C(2) 27C(2)(a)
27C(2)(b) 27C(2)(c) 27C(2)(c)(i) 27C(2)(c)(ii) 27C(2)(d) 27C(2)(e) 27C(2)(f) 27C(3) 27C(3)(a) 27C(3)(b) 27C(4)
27C(4)(a) 27C(4)(b) 27C(4)(c) 28 29 30 30(1) 30(1)(a) 30(1)(b) 30(2) 30(3) 31 31(1) 31(2) 31(3) 32 32(1) 32(2)
33 33(1) 33(2) 33(2)(a) 33(2)(b) 33(3) 33(4) 33(4)(a) 33(4)(b) 35 38 38(1) 38(2) 38A 39 40 40(1) 40(2) 40(3)
41 42 42(1) 42(2) 42(3) 42(4) 43 43(1) 43(2) 43(3) 43(4) 43(5) 43(6) 43(7) 43(8) 43(9) 44 44(1) 44(2) 44(3)
44(4) 45 45(1) 45(2) 46 47 47(1) 47(2) 47(3) 47(4) 47(5) 47(6) 47(6)(a) 47(6)(b) 47(7) 48 49 49(1) 49(2)
49(2)(a) 49(2)(b) 49(2)(c) Part1 Part2 Part3 Part4 Part5"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

/-- Printed as deleted, repealed, omitted or spent. -/
noncomputable def deleted : Tree Nat := table% "
34 36 37"

theorem deleted_absent : ∀ k ∈ deleted, ¬ k ∈ provisions := absent sorted (by decide +kernel)

end Law.CriminalLawTemporaryProvisionsAct
