import Law
/-! Singapore Land Authority Act 2001. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.SingaporeLandAuthorityAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (34 files). -/
def source : String := "7565ff82fba67bd480c51764ceb86cfa698df7901c1257f207f4f947b237a15c"

noncomputable def provisions : Table := table% "
Sch1 Sch1:1 Sch1:1(1) Sch1:1(1)(a) Sch1:1(1)(b) Sch1:1(1)(c) Sch1:1(1)(d) Sch1:1(1)(e) Sch1:1(1)(f)
Sch1:1(1)(g) Sch1:1(1)(h) Sch1:1(2) Sch1:2 Sch1:3 Sch1:4 Sch1:5 Sch1:6 Sch1:7 Sch1:8 Sch1:9 Sch1:9(a)
Sch1:9(b) Sch1:9(c) Sch1:9(d) Sch1:10 Sch1:11 Sch1:11(a) Sch1:11(b) Sch1:11(c) Sch1:11(d) Sch1:11(e) Sch1:12
Sch1:13 Sch1:13(1) Sch1:13(2) Sch1:13(3) Sch1:13(4) Sch1:13(5) Sch1:13(6) Sch1:13(6)(a) Sch1:13(6)(b)
Sch1:13(7) Sch1:13(8) Sch1:14 Sch3 Sch3:1 Sch3:2 Sch3:3 Sch3:4 Sch3:5 Sch3:6 1 2 2(a) 2(b) 2(c) 3 3(a) 3(b)
3(c) 4 4(1) 4(2) 4(3) 4(4) 5 5(1) 5(1)(a) 5(1)(b) 5(1)(c) 5(2) 6 6(1) 6(1)(a) 6(1)(b) 6(1)(c) 6(1)(d) 6(1)(e)
6(1)(e)(i) 6(1)(e)(ii) 6(1)(e)(iii) 6(1)(e)(iv) 6(1)(f) 6(1)(g) 6(1)(h) 6(1)(i) 6(1)(j) 6(1)(k) 6(1)(l)
6(1)(m) 6(2) 6(2)(a) 6(2)(b) 6(3) 6(4) 7 7(1) 7(1)(a) 7(1)(b) 7(1)(c) 7(1)(d) 7(1)(e) 7(1)(f) 7(1)(g) 7(1)(h)
7(1)(i) 7(1)(j) 7(1)(k) 7(1)(l) 7(1)(m) 7(1)(n) 7(1)(o) 7(1)(p) 7(1)(q) 7(1)(r) 7(1)(s) 7(2) 8 8(1) 8(2)
8(2)(a) 8(2)(b) 8(2)(c) 8(2)(d) 8(2)(e) 8(2)(f) 8(3) 8(3)(a) 8(3)(a)(i) 8(3)(a)(ii) 8(3)(a)(iii) 8(3)(b) 8(4)
9 9(1) 9(2) 10 10(1) 10(2) 10(3) 11 11(1) 11(2) 11(2)(a) 11(2)(b) 11(3) 12 12(1) 12(2) 14 14(a) 14(b) 14(c)
14(d) 14(e) 14(f) 14(g) 14(h) 15 15(a) 15(b) 15(c) 15(d) 15(e) 15(f) 15(g) 15(h) 15(i) 15(j) 16 16(1) 16(2) 17
17(1) 17(2) 17(3) 18 19 20 20(a) 20(b) 20(c) 20A 20A(a) 20A(b) 21 22 30 30(1) 30(2) 31 31(1) 31(1)(a) 31(1)(b)
31(1)(c) 31(2) 31(2)(a) 31(2)(b) 31(2)(c) 32 32(1) 32(2) 32(3) 32(4) 32(5) 33 33(1) 33(2) 34 34(1) 34(2)
34(2)(a) 34(2)(b) 34(3) 34(4) 34(5) 34(5)(a) 34(5)(b) 34(5)(c) 35 35(1) 35(2) 36 36(1) 36(2) 36(2)(a) 36(2)(b)
37 37(1) 37(2) Part1 Part2 Part3 Part4 Part5 Part6 Part7"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

/-- Printed as deleted, repealed, omitted or spent. -/
noncomputable def deleted : Tree Nat := table% "
13 29 Sch2"

theorem deleted_absent : ∀ k ∈ deleted, ¬ k ∈ provisions := absent sorted (by decide +kernel)

end Law.SingaporeLandAuthorityAct
