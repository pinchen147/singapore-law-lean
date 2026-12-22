import Law
/-! Science Centre Act 1970. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.ScienceCentreAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (21 files). -/
def source : String := "f25854419865e46ea3afef27a7a895ce3b20f7b32951d4c64f58b9ade20035eb"

noncomputable def provisions : Table := table% "
1 2 3 3(1) 3(2) 3(2)(a) 3(2)(b) 3(2)(c) 3(2)(c)(i) 3(2)(c)(ii) 3(2)(c)(iii) 3(2)(c)(iv) 4 4(1) 4(1)(a) 4(1)(b)
4(1)(c) 4(2) 4(3) 4(4) 4(5) 4(6) 4(7) 5 5(a) 5(b) 6 6(a) 6(b) 6(c) 6(d) 6(e) 6(f) 6(g) 6(h) 6(i) 6(j) 6(k) 7
7(1) 7(2) 7(2)(a) 7(2)(b) 7(3) 9 9(1) 9(2) 10 10(1) 10(2) 11 11(1) 11(2) 12 13 13A 14 15 15(a) 15(b) 18 18(1)
18(2) 18(3) 19 20 20(1) 20(1)(a) 20(1)(b) 20(1)(c) 20(1)(d) 20(2) 20(2)(a) 20(2)(b)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

/-- Printed as deleted, repealed, omitted or spent. -/
noncomputable def deleted : Tree Nat := table% "
16 17 8"

theorem deleted_absent : ∀ k ∈ deleted, ¬ k ∈ provisions := absent sorted (by decide +kernel)

end Law.ScienceCentreAct
