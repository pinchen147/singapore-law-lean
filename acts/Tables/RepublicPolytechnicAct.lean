import Law
/-! Republic Polytechnic Act 2002. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.RepublicPolytechnicAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (18 files). -/
def source : String := "87219e1e43cc18a0c902a7d5da284e6db46d7e69732269499c49673b55b944e3"

noncomputable def provisions : Table := table% "
Sch Sch:Part1 Sch:Part2 Sch:Part3 Sch:Part4 Sch:Part5 Sch:Part6 Sch:1 Sch:1(1) Sch:1(2) Sch:1(2)(a)
Sch:1(2)(b) Sch:1(2)(c) Sch:2 Sch:2(1) Sch:2(2) Sch:2(3) Sch:2(3)(a) Sch:2(3)(b) Sch:2(3)(c) Sch:2(4) Sch:2(5)
Sch:2(6) Sch:2(7) Sch:3 Sch:3(1) Sch:3(2) Sch:3(2)(a) Sch:3(2)(b) Sch:3(2)(c) Sch:3(3) Sch:3(4) Sch:4 Sch:5
Sch:5(1) Sch:5(1)(a) Sch:5(1)(b) Sch:5(1)(c) Sch:5(1)(d) Sch:5(2) Sch:6 Sch:6(1) Sch:6(2) Sch:6(2)(a)
Sch:6(2)(b) Sch:6(2)(c) Sch:6(2)(d) Sch:6(2)(e) Sch:6(2)(f) Sch:6(2)(g) Sch:6(2)(h) Sch:6(2)(i) Sch:6(2)(j)
Sch:6(2)(k) Sch:6(2)(l) Sch:6(2)(m) Sch:6(2)(n) Sch:6(2)(o) Sch:6(3) Sch:6(3)(a) Sch:6(3)(b) Sch:6(3)(c)
Sch:6(3)(d) Sch:6(3)(e) Sch:6(3)(f) Sch:6(3)(g) Sch:6(3)(h) Sch:6(4) Sch:7 Sch:7(1) Sch:7(2) Sch:8 Sch:9
Sch:9(1) Sch:9(2) Sch:9(3) Sch:9(4) Sch:9(5) Sch:9(6) Sch:9(7) Sch:9(8) Sch:10 Sch:10(1) Sch:10(1)(a)
Sch:10(1)(b) Sch:10(1)(c) Sch:10(1)(d) Sch:10(2) Sch:10(3) Sch:10(4) Sch:11 Sch:11(a) Sch:11(b) Sch:11(c)
Sch:11(d) Sch:11(e) Sch:11(f) Sch:11(g) Sch:11(h) Sch:11(i) Sch:11(j) Sch:11(k) Sch:11(l) Sch:11(m) Sch:11(n)
Sch:12 Sch:12(1) Sch:12(1)(a) Sch:12(1)(b) Sch:12(1)(c) Sch:12(1)(d) Sch:12(1)(e) Sch:12(1)(f) Sch:12(1)(g)
Sch:12(1)(h) Sch:12(1)(i) Sch:12(2) Sch:13 Sch:14 Sch:15 Sch:16 Sch:17 Sch:17(1) Sch:17(2) Sch:18 Sch:19
Sch:19(1) Sch:19(2) Sch:19(3) Sch:19(4) 1 2 3 3(a) 3(b) 3(c) 4 4(1) 4(2) 4(3) 5 5(1) 5(1)(a) 5(1)(b) 5(1)(c)
5(2) 5(2)(a) 5(2)(b) 5(2)(c) 5(2)(d) 5(2)(e) 5(2)(f) 5(2)(g) 5(2)(h) 5(3) 5(3)(a) 5(3)(b) 6 6(1) 6(2) 6(3)
6(4) 7 7(1) 7(2) 7(3) 8 8(1) 8(2) 8(3) 9 9(1) 9(2) 9(3) 9(4) 10 10(1) 10(2) 10(3) 11 12 12(a) 12(b) 13 13(1)
13(2) 14 15 15(a) 15(b) 15(c) 16 16(1) 16(2) Part1 Part2 Part3 Part4 Part5 Part6"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

/-- Printed as deleted, repealed, omitted or spent. -/
noncomputable def deleted : Tree Nat := table% "
9A"

theorem deleted_absent : ∀ k ∈ deleted, ¬ k ∈ provisions := absent sorted (by decide +kernel)

end Law.RepublicPolytechnicAct
