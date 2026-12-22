import Law
/-! National Arts Council Act 1991. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.NationalArtsCouncilAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (29 files). -/
def source : String := "1c5cd4ef5a2528c208e91c7cd4c96e711cfc5d9f47db4ce3fc67b34a5a30e8a4"

noncomputable def provisions : Table := table% "
Sch1 Sch1:1 Sch1:1(1) Sch1:1(2) Sch1:1(3) Sch1:2 Sch1:2(1) Sch1:2(2) Sch1:2(3) Sch1:2(3)(a) Sch1:2(3)(b)
Sch1:2(3)(c) Sch1:2(3)(d) Sch1:3 Sch1:3(1) Sch1:3(1)(a) Sch1:3(1)(b) Sch1:3(2) Sch1:3(3) Sch1:3(3)(a)
Sch1:3(3)(b) Sch1:3(3)(c) Sch1:4 Sch1:5 Sch1:6 Sch1:7 Sch1:8 Sch1:8(a) Sch1:8(b) Sch1:9 Sch1:10 Sch1:10(a)
Sch1:10(b) Sch1:10(c) Sch1:11 Sch1:12 Sch1:12(1) Sch1:12(2) Sch1:12(3) Sch1:12(4) Sch1:12(5) Sch1:12(6)
Sch1:12(7) Sch1:13 Sch2 Sch2:1 Sch2:2 Sch3 Sch3:1 Sch3:2 Sch3:3 Sch3:4 Sch3:5 Sch3:6 Sch3:7 Sch3:8 1 2 3 3(a)
3(b) 3(c) 4 4(1) 4(2) 5 5(a) 5(b) 5(c) 5(d) 5(e) 5(f) 5(g) 5(h) 5(i) 5(j) 5(k) 6 6(1) 6(2) 6(2)(a) 6(2)(b)
6(2)(c) 6(2)(d) 6(2)(e) 6(2)(f) 6(2)(g) 6(2)(h) 7 7(a) 7(b) 9 9(1) 9(2) 10 10(1) 10(2) 10(2)(a) 10(2)(b) 11
11A 11A(1) 11A(2) 11A(2)(a) 11A(2)(a)(i) 11A(2)(a)(ii) 11A(2)(b) 11A(2)(c) 12 12(1) 12(1)(a) 12(1)(b) 12(1)(c)
12(1)(d) 12(2) 12(3) 12(4) 12(5) 12A 13 13(1) 13(1)(a) 13(1)(b) 13(1)(c) 13(1)(d) 13(2) 13(3) 13(4) 14 15
15(a) 15(b) 16 17 18 18(1) 18(1)(a) 18(1)(b) 18(2) 19 19(1) 19(1)(a) 19(1)(b) 19(2) 19(3) 19(4) 20 20(1) 20(2)
20(3) 20(4) 21 22 22(1) 22(2) 23 24 24(1) 24(2) Part1 Part2 Part3 Part4 Part5 Part6"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

/-- Printed as deleted, repealed, omitted or spent. -/
noncomputable def deleted : Tree Nat := table% "
8"

theorem deleted_absent : ∀ k ∈ deleted, ¬ k ∈ provisions := absent sorted (by decide +kernel)

end Law.NationalArtsCouncilAct
