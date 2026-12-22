import Law
/-! National Heritage Board Act 1993. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.NationalHeritageBoardAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (43 files). -/
def source : String := "07c2b93e49669aa81df6599b703088a4641dd42bf95a07d316ac22ad49a20cf3"

noncomputable def provisions : Table := table% "
Sch Sch:1 Sch:1(1) Sch:1(2) Sch:1(3) Sch:2 Sch:3 Sch:4 Sch:5 Sch:6 Sch:7 Sch:7(a) Sch:7(b) Sch:8 Sch:9
Sch:9(a) Sch:9(b) Sch:9(c) Sch:10 Sch:11 Sch:11(1) Sch:11(2) Sch:11(3) Sch:11(4) Sch:11(5) Sch:11(6) Sch:11(7)
Sch:12 1 2 3 3(a) 3(b) 3(c) 4 4(1) 4(2) 4(2)(a) 4(2)(b) 4(3) 5 5(1) 5(1)(a) 5(1)(b) 5(1)(c) 5(2) 6 6(a) 6(b)
6(c) 6(d) 6(e) 7 7(1) 7(2) 7(2)(a) 7(2)(b) 7(2)(c) 7(2)(d) 7(2)(e) 7(2)(f) 7(2)(g) 7(2)(h) 7(2)(i) 7(2)(j)
7(2)(k) 7(2)(l) 7(2)(m) 7(2)(n) 8 8(1) 8(2) 8(3) 10 10(1) 10(2) 11 11(1) 11(2) 11(3) 12 13 13(1) 13(1)(a)
13(1)(b) 13(2) 13(3) 13(4) 14 14(1) 14(1)(a) 14(1)(b) 14(2) 15 15(1) 15(2) 15(3) 15(3)(a) 15(3)(b) 15(4) 15(5)
15(6) 16 16(1) 16(2) 16(2)(a) 16(2)(b) 16(3) 16(3)(a) 16(3)(b) 16(4) 17 28 28(1) 28(2) 28(2)(a) 28(2)(b) 29 31
31(1) 31(1)(a) 31(1)(b) 31(1)(c) 31(1)(d) 31(1)(e) 31(1)(f) 31(2) 31(3) 31(4) 32 32(1) 32(1)(a) 32(1)(b)
32(1)(c) 32(2) 32A 33 34 34(a) 34(b) 35 35(1) 35(1)(a) 35(1)(b) 35(1)(c) 35(2) 35(3) 35(4) 36 37 37(1) 37(2)
37(3) 38 39 40 40(1) 40(2) 41 41(1) 41(2) 41(3) 41(4) 42 43 43(1) 43(2) 44 45 46 46(1) 46(2) 46(3) 46(4) 46(5)
46(6) 46(7) 46(8) 46(9) 46(10) 46(11) 46(11)(a) 46(11)(b) 46(12) 47 47(1) 47(2) 47A 47A(1) 47A(1)(a) 47A(1)(b)
47A(2) 48 49 49(1) 49(2) 49(2)(a) 49(2)(b) 49(2)(c) 49(2)(d) 50 50(1) 50(2) Part1 Part2 Part3 Part4 Part5
Part6 Part7 Part8"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

/-- Printed as deleted, repealed, omitted or spent. -/
noncomputable def deleted : Tree Nat := table% "
30 9"

theorem deleted_absent : ∀ k ∈ deleted, ¬ k ∈ provisions := absent sorted (by decide +kernel)

end Law.NationalHeritageBoardAct
