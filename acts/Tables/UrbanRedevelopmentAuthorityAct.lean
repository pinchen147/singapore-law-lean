import Law
/-! Urban Redevelopment Authority Act 1989. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.UrbanRedevelopmentAuthorityAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (60 files). -/
def source : String := "f1f1d700eb73ea77a0a6b0a340563172b7694bdb5e2863f3adf5911c4f2c7712"

noncomputable def provisions : Table := table% "
Sch1 Sch1:1 Sch1:1(1) Sch1:1(2) Sch1:1(3) Sch1:2 Sch1:3 Sch1:4 Sch1:5 Sch1:6 Sch1:7 Sch1:7(a) Sch1:7(b)
Sch1:7(c) Sch1:8 Sch1:9 Sch1:9(a) Sch1:9(b) Sch1:9(c) Sch1:10 Sch1:11 Sch1:11(1) Sch1:11(2) Sch1:11(3)
Sch1:11(4) Sch1:11(5) Sch1:11(6) Sch1:11(7) Sch1:12 Sch2 Sch2:1 Sch2:2 Sch2:3 Sch2:4 Sch2:5 Sch2:6 Sch2:7
Sch2:8 Sch2:9 Sch2:10 Sch2:11 Sch2:12 Sch2:13 Sch3 Sch3:1 Sch3:2 Sch3:3 Sch4 Sch4:1 Sch4:2 Sch4:3 Sch4:3(1)
Sch4:3(2) Sch4:4 Sch4:5 Sch4:6 Sch4:6(1) Sch4:6(2) Sch4:7 Sch4:8 Sch4:8(1) Sch4:8(2) Sch4:8(3) 1 2 3 3(a) 3(b)
3(c) 3(d) 4 4(1) 4(1)(a) 4(1)(b) 4(2) 5 5(1) 5(2) 5(2)(a) 5(2)(b) 5(3) 5(4) 5(5) 6 6(a) 6(a)(i) 6(a)(ii)
6(a)(iii) 6(a)(iii)(A) 6(a)(iii)(B) 6(b) 6(c) 6(d) 6(e) 6(f) 6(g) 6(h) 6(i) 6(j) 6(k) 6(l) 6(m) 6(n) 7 7(1)
7(1)(a) 7(1)(b) 7(2) 7(3) 7(4) 8 8(1) 8(2) 8(2)(a) 8(2)(b) 8(2)(c) 8(3) 8(4) 9 10 11 12 12(1) 12(2) 13 13(1)
13(2) 13(3) 14 14(1) 14(2) 14(3) 15 15(a) 15(b) 15(c) 15(d) 15(e) 15(f) 16 16(1) 16(1)(a) 16(1)(b) 16(2) 17
17(1) 17(2) 17(2)(a) 17(2)(b) 17(2)(c) 17(3) 17(3)(a) 17(3)(b) 17(4) 18 18(1) 18(2) 18(2)(a) 18(2)(b) 19 19(1)
19(2) 19(3) 20 22 22(1) 22(2) 22(3) 22(3)(a) 22(3)(b) 22A 22A(a) 22A(b) 23 24 25 25(1) 25(2) 25(3) 25(4) 25(5)
27 28 29 30 31 31(1) 31(1)(a) 31(1)(b) 31(2) 31(3) 31(4) 32 34 34(1) 34(2) 34(3) 35 35(1) 35(2) 36 36(1) 36(2)
36(3) 36(4) 37 39 39(1) 39(2) 39(3) 40 41 42 42(a) 42(b) 43 43(1) 43(2) 44 44(1) 44(2) 44(2)(a) 44(2)(a)(i)
44(2)(a)(ii) 44(2)(a)(iii) 44(2)(a)(iv) 44(2)(a)(v) 44(2)(b) 44(2)(b)(i) 44(2)(b)(ii) 44(2)(b)(iii)
44(2)(b)(iv) 44(2)(c) 44(2)(c)(i) 44(2)(c)(ii) 44(2)(c)(iii) 44(2)(c)(iv) 44(3) 44(4) 44(4)(a) 44(4)(b) 44(5)
44(5)(a) 44(5)(b) 44(5)(c) 44(5)(d) 44(6) 44(7) 44(7)(a) 44(7)(b) 44(8) 44(8)(a) 44(8)(b) 44A 44A(1) 44A(1)(a)
44A(1)(b) 44A(2) 45 45(1) 45(1)(a) 45(1)(b) 45(1)(c) 45(1)(d) 45(1)(e) 45(1)(f) 45(1)(g) 45(2) 46 47 48 49 50
50(a) 50(b) 51 51A 51A(1) 51A(2) 51A(3) 51A(4) 52 52(1) 52(2) 53 53(1) 53(2) Part1 Part2 Part3 Part4 Part5
Part6 Part7 Part8"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

/-- Printed as deleted, repealed, omitted or spent. -/
noncomputable def deleted : Tree Nat := table% "
21 26 33 38"

theorem deleted_absent : ∀ k ∈ deleted, ¬ k ∈ provisions := absent sorted (by decide +kernel)

end Law.UrbanRedevelopmentAuthorityAct
