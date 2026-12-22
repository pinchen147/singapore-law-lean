import Law
/-! Unfair Contract Terms Act 1977. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.UnfairContractTermsAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (21 files). -/
def source : String := "f7b56f728b06a50c60e1a07d9b714a7cf1717c87d31afa6d6dc827db49cf5aba"

noncomputable def provisions : Table := table% "
Sch1 Sch1:1 Sch1:1(a) Sch1:1(b) Sch1:1(c) Sch1:1(d) Sch1:1(d)(i) Sch1:1(d)(ii) Sch1:1(e) Sch1:2 Sch1:2(a)
Sch1:2(b) Sch1:2(c) Sch1:3 Sch1:3(a) Sch1:3(b) Sch1:4 Sch2 Sch2:(a) Sch2:(b) Sch2:(c) Sch2:(d) Sch2:(e) 1 1(1)
1(1)(a) 1(1)(b) 1(2) 1(3) 1(4) 2 2(1) 2(2) 2(3) 3 3(1) 3(2) 3(2)(a) 3(2)(b) 3(2)(b)(i) 3(2)(b)(ii) 4 4(1) 4(2)
4(2)(a) 4(2)(b) 5 5(1) 5(1)(a) 5(1)(b) 5(2) 5(2)(a) 5(2)(b) 5(3) 6 6(1) 6(1)(a) 6(1)(b) 6(2) 6(2)(a) 6(2)(b)
6(3) 6(4) 7 7(1) 7(2) 7(3) 7(3A) 7(4) 7(4)(a) 7(4)(b) 9 9(1) 9(2) 10 11 11(1) 11(2) 11(3) 11(4) 11(4)(a)
11(4)(b) 11(5) 12 12(1) 12(1)(a) 12(1)(b) 12(1)(c) 12(2) 12(3) 13 13(1) 13(1)(a) 13(1)(b) 13(1)(c) 13(2) 14 26
26(1) 26(2) 26(3) 26(3)(a) 26(3)(b) 26(4) 26(4)(a) 26(4)(b) 26(4)(c) 27 27(1) 27(2) 27(2)(a) 27(2)(b) 28 28(1)
28(2) 29 29(1) 29(1)(a) 29(1)(b) 29(2) 29(3) 30 30(1) 30(2) Part1 Part2 Part3"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

/-- Printed as deleted, repealed, omitted or spent. -/
noncomputable def deleted : Tree Nat := table% "
8"

theorem deleted_absent : ∀ k ∈ deleted, ¬ k ∈ provisions := absent sorted (by decide +kernel)

end Law.UnfairContractTermsAct
