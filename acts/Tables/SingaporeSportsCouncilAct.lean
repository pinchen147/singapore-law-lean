import Law
/-! Singapore Sports Council Act 1973. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.SingaporeSportsCouncilAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (27 files). -/
def source : String := "905af7b8168e518677151eddf4948cfef63081cb56dec1be6e8f4528cd43f9a0"

noncomputable def provisions : Table := table% "
Sch Sch:1 Sch:2 Sch:2(a) Sch:2(b) Sch:3 Sch:3(1) Sch:3(2) Sch:3(2)(a) Sch:3(2)(b) Sch:3(2)(c) Sch:3(3)
Sch:3(4) Sch:3(5) Sch:3(6) Sch:4 1 2 3 3(1) 3(2) 4 4(1) 4(2) 4(3) 4(4) 4(4)(a) 4(4)(b) 4(5) 4(6) 4A 4A(1)
4A(1)(a) 4A(1)(b) 4A(2) 4A(3) 4A(3)(a) 4A(3)(b) 4A(3)(c) 5 6 6(1) 6(2) 6(3) 6(4) 6(5) 6(6) 8 8(a) 8(b) 8(c)
8(d) 8(e) 8(f) 8(g) 8(h) 8(i) 8(j) 8(k) 9 9(a) 9(b) 9(c) 9(d) 9(e) 9(f) 9(g) 9(g)(i) 9(g)(ii) 9(h) 9(i) 10
10(1) 10(2) 11 11(1) 11(2) 11(3) 12 12(1) 12(2) 13 14 14(1) 14(2) 14(2)(a) 14(2)(b) 15 16 16(1) 16(2) 16(2)(a)
16(2)(b) 16(2)(c) 16(2)(d) 16(2)(e) 16(2)(f) 16(2)(g) 16(2)(h) 16(3) 16(4) 16(5) 16(6) 17 19 19(a) 19(b) 19(c)
19(d) 19(e) 20 20(1) 20(1)(a) 20(1)(b) 20(1)(c) 20(2) 20(2)(a) 20(2)(b) 20A 20A(a) 20A(b) 21 21(1) 21(2) 21(3)
22 23 24 24(1) 24(1)(a) 24(1)(b) 24(1)(c) 24(1)(d) 24(1)(e) 24(2) Part1 Part2 Part3 Part4 Part5 Part6 Part7"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

/-- Printed as deleted, repealed, omitted or spent. -/
noncomputable def deleted : Tree Nat := table% "
18 7"

theorem deleted_absent : ∀ k ∈ deleted, ¬ k ∈ provisions := absent sorted (by decide +kernel)

end Law.SingaporeSportsCouncilAct
