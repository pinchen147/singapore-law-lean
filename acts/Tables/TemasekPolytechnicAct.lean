import Law
/-! Temasek Polytechnic Act 1990. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.TemasekPolytechnicAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (18 files). -/
def source : String := "2faea427b913504f9fc70fded36b4cf64eea26ccb8c36ed1d32e497529e59dad"

noncomputable def provisions : Table := table% "
Sch Sch:Part1 Sch:Part2 Sch:Part3 Sch:Part4 Sch:Part5 Sch:Part6 Sch:1 Sch:1(1) Sch:1(2) Sch:1(2)(a)
Sch:1(2)(b) Sch:1(2)(c) Sch:2 Sch:2(1) Sch:2(2) Sch:2(3) Sch:2(3)(a) Sch:2(3)(b) Sch:2(3)(c) Sch:2(4) Sch:2(5)
Sch:2(6) Sch:2(7) Sch:3 Sch:3(1) Sch:3(2) Sch:3(2)(a) Sch:3(2)(b) Sch:3(2)(c) Sch:3(2)(d) Sch:3(3) Sch:3(4)
Sch:4 Sch:5 Sch:5(1) Sch:5(1)(a) Sch:5(1)(b) Sch:5(1)(c) Sch:5(1)(d) Sch:5(2) Sch:6 Sch:6(1) Sch:6(2)
Sch:6(2)(a) Sch:6(2)(b) Sch:6(2)(c) Sch:6(2)(d) Sch:6(2)(e) Sch:6(2)(f) Sch:6(2)(g) Sch:6(2)(h) Sch:6(2)(i)
Sch:6(2)(j) Sch:6(2)(k) Sch:6(2)(l) Sch:6(2)(m) Sch:6(2)(n) Sch:6(2)(o) Sch:6(3) Sch:6(3)(a) Sch:6(3)(b)
Sch:6(3)(c) Sch:6(3)(d) Sch:6(3)(e) Sch:6(3)(f) Sch:6(3)(g) Sch:6(3)(h) Sch:6(4) Sch:7 Sch:7(1) Sch:7(2) Sch:8
Sch:9 Sch:9(1) Sch:9(2) Sch:9(3) Sch:9(4) Sch:9(5) Sch:9(6) Sch:9(7) Sch:9(8) Sch:10 Sch:10(1) Sch:10(1)(a)
Sch:10(1)(b) Sch:10(1)(c) Sch:10(1)(d) Sch:10(2) Sch:10(3) Sch:10(4) Sch:10(5) Sch:11 Sch:11(1) Sch:11(1)(a)
Sch:11(1)(b) Sch:11(1)(c) Sch:11(1)(d) Sch:11(1)(e) Sch:11(1)(f) Sch:11(1)(g) Sch:11(1)(h) Sch:11(1)(i)
Sch:11(1)(j) Sch:11(1)(k) Sch:12 Sch:12(1) Sch:12(1)(a) Sch:12(1)(b) Sch:12(1)(c) Sch:12(1)(d) Sch:12(1)(e)
Sch:12(1)(f) Sch:12(1)(g) Sch:12(1)(h) Sch:12(1)(i) Sch:12(2) Sch:13 Sch:13(1) Sch:13(2) Sch:14 Sch:15 Sch:16
Sch:17 Sch:17(1) Sch:17(2) Sch:18 Sch:19 Sch:19(1) Sch:19(2) Sch:19(3) 1 2 3 3(1) 3(2) 3(2)(a) 3(2)(b) 3(2)(c)
4 4(1) 4(1)(a) 4(1)(b) 4(1)(c) 4(2) 4(2)(a) 4(2)(b) 4(2)(c) 4(2)(d) 4(2)(e) 5 5(1) 5(2) 5(3) 5(4) 6 6(1) 6(2)
6(3) 7 7(1) 7(2) 7(3) 8 8(1) 8(2) 8(3) 8(4) 9 9(1) 9(2) 9(3) 9(4) 9(5) 10 11 11(a) 11(b) 12 12(1) 12(1)(a)
12(1)(b) 12(1)(c) 12(2) 12(3) 13 13(1) 13(2) 13(3) 14 14(1) 14(2) 15 16 16(1) 16(2) Part1 Part2 Part3 Part4
Part5 Part6"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

/-- Printed as deleted, repealed, omitted or spent. -/
noncomputable def deleted : Tree Nat := table% "
8A"

theorem deleted_absent : ∀ k ∈ deleted, ¬ k ∈ provisions := absent sorted (by decide +kernel)

end Law.TemasekPolytechnicAct
