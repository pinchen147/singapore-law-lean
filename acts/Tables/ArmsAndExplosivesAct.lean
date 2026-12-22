import Law
/-! Arms and Explosives Act 1913. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.ArmsAndExplosivesAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (58 files). -/
def source : String := "e3f2cbc3b50e7d038b39b135f4c6bfa305e7b0d4844e7f59cd1744b6b2a3f79c"

noncomputable def provisions : Table := table% "
Sch1 Sch2 Sch2:1 Sch2:1(a) Sch2:1(b) Sch2:2 Sch2:3 Sch2:4 Sch2:5 Sch2:6 Sch2:7 Sch2:8 Sch2:9 Sch2:10 Sch2:11
Sch2:12 Sch2:13 Sch2:14 Sch2:15 1 2 2(1) 2(1)(a) 2(1)(b) 2(1)(c) 2(2) 2(3) 3 3(1) 3(1)(a) 3(1)(b) 3(1)(c)
3(1)(c)(i) 3(1)(c)(ii) 3(1)(c)(iii) 3(1)(c)(iv) 3(1)(c)(v) 3(1)(c)(vi) 3(1)(d) 3(1)(e) 3(1)(f) 3(1)(g) 3(1)(h)
3(2) 3(3) 3(3)(a) 3(3)(b) 3(3)(c) 3(3)(d) 4 4(1) 4(2) 5 5(1) 5(1)(a) 5(1)(b) 5(1)(c) 5(2) 6 6(1) 6(1)(a)
6(1)(a)(i) 6(1)(a)(ii) 6(1)(a)(iii) 6(1)(b) 6(2) 6(2)(a) 6(2)(b) 6(3) 6(4) 6(4)(a) 6(4)(b) 7 7(1) 7(1)(a)
7(1)(a)(i) 7(1)(a)(ii) 7(1)(a)(iii) 7(1)(b) 7(2) 7(3) 8 8(1) 8(2) 9 9(1) 9(1)(a) 9(1)(b) 9(1)(c) 9(2) 10 10(1)
10(1)(a) 10(1)(b) 10(1)(c) 10(2) 11 11(1) 11(2) 12 12(1) 12(1)(a) 12(1)(b) 12(1)(c) 12(1)(d) 12(2) 12(3)
12(3)(a) 12(3)(b) 13 13(1) 13(1)(a) 13(1)(b) 13(1)(c) 13(1)(d) 13(2) 13(2)(a) 13(2)(b) 13(2)(c) 13(3) 13(4)
13(5) 13(6) 16 16(1) 16(2) 16(3) 16(4) 17 17(1) 17(2) 17(3) 18 18(1) 18(2) 19 19(1) 19(2) 19(3) 19(4) 20 21
21(a) 21(b) 21A 21A(1) 21A(2) 21A(2)(a) 21A(2)(b) 21B 21B(1) 21B(2) 21C 21D 21D(1) 21D(1)(a) 21D(1)(b) 21D(2)
21D(2)(a) 21D(2)(b) 21E 21E(a) 21E(b) 21F 21F(a) 21F(b) 21G 21G(a) 21G(b) 21G(c) 21H 21H(a) 21H(b) 22 22(1)
22(2) 22(2)(a) 22(2)(b) 23 24 24(a) 24(b) 24(c) 25 26 26(a) 26(b) 27 27(1) 27(1)(a) 27(1)(b) 27(1)(c) 27(1)(d)
27(1)(e) 27(2) 27(2)(a) 27(2)(b) 28 28(1) 28(1)(a) 28(1)(b) 28(2) 29 29(1) 29(1)(a) 29(1)(b) 29(1)(c) 29(1)(d)
29(2) 29(2)(a) 29(2)(b) 29(2)(c) 29(3) 29(3)(a) 29(3)(b) 29(4) 29(4)(a) 29(4)(b) 29(4)(c) 29(5) 30 30(1) 30(2)
31 31(a) 31(b) 31(c) 32 33 34 35 36 36(1) 36(1)(a) 36(1)(b) 36(2) 37 37(1) 37(2) 37(3) 37(3)(a) 37(3)(b) 38 39
40 40(1) 40(2) 40(3) 40(4) 41 41(a) 41(b) 42 42(1) 42(1)(a) 42(1)(b) 42(2) 43 43(1) 43(2) 43(3) 44 44A 44A(1)
44A(1)(a) 44A(1)(b) 44A(2) 44A(3) 44A(3)(a) 44A(3)(b) 44A(4) 44A(4)(a) 44A(4)(b) 44A(5) 44A(5)(a) 44A(5)(b)
44A(6) 44B 45 46 46(1) 46(1)(a) 46(1)(b) 46(1)(c) 46(1)(d) 46(1)(e) 46(1)(f) 46(1)(g) 46(1)(ga) 46(1)(h)
46(1)(i) 46(1)(j) 46(1)(k) 46(1)(l) 46(1)(m) 46(1)(n) 46(1)(o) 46(1)(p) 46(1)(q) 46(1)(r) 46(1)(r)(i)
46(1)(r)(ii) 46(1)(r)(iii) 46(1)(r)(iv) 46(1)(r)(v) 46(1)(s) 46(1)(t) 46(1)(u) 46(2) 46(2)(a) 46(2)(b) 46(3)
46(4) Part1 Part2 Part3 Part3A Part3B Part4 Part5 Part6"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

/-- Printed as deleted, repealed, omitted or spent. -/
noncomputable def deleted : Tree Nat := table% "
14 15"

theorem deleted_absent : ∀ k ∈ deleted, ¬ k ∈ provisions := absent sorted (by decide +kernel)

end Law.ArmsAndExplosivesAct
