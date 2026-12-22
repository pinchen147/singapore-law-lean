import Law
/-! Singapore Examinations and Assessment Board Act 2003. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.SingaporeExaminationsAndAssessmentBoardAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (46 files). -/
def source : String := "9ca556ef86f0cd7ff0002272032d11debbe1ae0f0338d6418f4a7aa184bd79f6"

noncomputable def provisions : Table := table% "
Sch Sch:1 Sch:2 1 2 3 3(a) 3(b) 3(c) 4 4(1) 4(2) 4(3) 4(4) 4(5) 5 5(1) 5(1)(a) 5(1)(b) 5(2) 6 7 7(1) 7(2) 7(3)
7(4) 7(5) 8 9 9(1) 9(2) 9(3) 9(4) 9(5) 9(6) 9(7) 11 11(1) 11(1)(a) 11(1)(b) 11(1)(c) 11(1)(d) 11(1)(e) 11(2)
11(2)(a) 11(2)(a)(i) 11(2)(a)(ii) 11(2)(b) 11(3) 12 12(1) 12(1)(a) 12(1)(b) 12(1)(c) 12(1)(d) 12(1)(e)
12(1)(f) 12(1)(g) 12(1)(h) 12(1)(i) 12(1)(j) 12(1)(k) 12(1)(l) 12(1)(m) 12(2) 13 14 14(1) 14(2) 15 15(1) 15(2)
16 16(1) 16(2) 16(2)(a) 16(2)(b) 16(3) 17 17(1) 17(2) 19 21 21(a) 21(b) 21(c) 21(d) 21(e) 21(f) 21(g) 22 23
23(a) 23(b) 23(c) 24 24(a) 24(b) 25 25(1) 25(2) 26 27 32 32(1) 32(1)(a) 32(1)(b) 32(1)(c) 32(2) 32(3) 32(4)
32(5) 32(5)(a) 32(5)(b) 32(6) 33 33(1) 33(2) 33(3) 34 34(1) 34(2) 34(3) 34(4) 34(5) 35 36 37 37(1) 37(2) 37(3)
37(4) 38 40 40(1) 40(2) 40(2)(a) 40(2)(b) 41 41(1) 41(1)(a) 41(1)(b) 41(2) 42 42(1) 42(2) 42(3) 42(4) 42(5)
42(5)(a) 42(5)(b) 43 43(1) 43(2) 44 45 45(1) 45(2) 45(2)(a) 45(2)(b) 45(2)(c) 45(2)(d) 45(3) Part1 Part2 Part3
Part4 Part5 Part6 Part7"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

/-- Printed as deleted, repealed, omitted or spent. -/
noncomputable def deleted : Tree Nat := table% "
10 18 20 28 29 30 31 39"

theorem deleted_absent : ∀ k ∈ deleted, ¬ k ∈ provisions := absent sorted (by decide +kernel)

end Law.SingaporeExaminationsAndAssessmentBoardAct
