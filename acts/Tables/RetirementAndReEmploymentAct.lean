import Law
/-! Retirement and Re-Employment Act 1993. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.RetirementAndReEmploymentAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (27 files). -/
def source : String := "e7c66bd391153f56de460f54d66ebc5497e5cdd40be6f6c645c7668093300b6c"

noncomputable def provisions : Table := table% "
1 2 2(1) 2(1)(a) 2(1)(b) 2(1)(c) 2(1)(d) 2(1)(b)(i) 2(1)(b)(ii) 2(2) 2(2)(a) 2(2)(b) 2(3) 3 3(1) 3(2) 3(3)
3(4) 4 4(1) 4(2) 4(3) 6 7 7(1) 7(1)(a) 7(1)(b) 7(1)(b)(i) 7(1)(b)(ii) 7(2) 7(3) 7A 7A(1) 7A(2) 7A(2)(a)
7A(2)(b) 7A(2)(b)(i) 7A(2)(b)(ii) 7A(3) 7A(3)(a) 7A(3)(a)(i) 7A(3)(a)(ii) 7A(3)(b) 7A(3)(b)(i) 7A(3)(b)(ii)
7A(4) 7A(5) 7A(6) 7A(7) 7A(7)(a) 7A(7)(b) 7A(9) 7A(10) 7B 7B(1) 7B(2) 7B(2)(a) 7B(2)(b) 7B(3) 7C 7C(1)
7C(1)(a) 7C(1)(b) 7C(1)(b)(i) 7C(1)(b)(ii) 7C(2) 7C(2)(a) 7C(2)(b) 7C(2)(c) 7C(3) 7C(4) 7C(4)(a) 7C(4)(b)
7C(5) 7C(6) 7C(6)(a) 7C(6)(b) 7C(7) 7C(8) 8 8(1) 8(2) 8(3) 8(3)(a) 8(3)(b) 8(4) 8(4)(a) 8(4)(b) 8(4)(c)
8(4)(d) 8(4)(e) 8(5) 8(6) 8(7) 8(8) 8(9) 8(10) 8(11) 8A 8A(1) 8A(2) 8A(3) 8A(4) 8A(4)(a) 8A(4)(b) 8A(4)(c)
8A(4)(d) 8A(5) 8B 8B(1) 8B(2) 8B(3) 8B(3)(a) 8B(3)(b) 8B(4) 8B(4)(a) 8B(4)(b) 8B(5) 8B(6) 8B(6)(a) 8B(6)(b)
8B(7) 8B(7)(a) 8B(7)(b) 8B(8) 8B(9) 8B(10) 8B(10)(a) 8B(10)(b) 8B(11) 8B(12) 8B(13) 8B(14) 8B(15) 8B(16)
8B(17) 8C 8C(1) 8C(2) 8C(2)(a) 8C(2)(b) 8C(3) 8C(3)(a) 8C(3)(b) 9 9(1) 9(1)(a) 9(1)(b) 9(1)(c) 9(1)(d) 9(1)(e)
9(1)(f) 9(1)(g) 9(2) 9A 9A(1) 9A(1)(a) 9A(1)(b) 9A(1)(c) 9A(2) 9A(3) 9B 9B(1) 9B(2) 9C 10 10(1) 10(1)(a)
10(1)(b) 10(2) 10(3) 11 11(1) 11(2) 11A 11A(a) 11A(b) 11B 12 12(1) 12(2) 12(2)(a) 12(2)(b) 12(2)(c) 12(2)(d)
12(2)(d)(i) 12(2)(d)(ii) 13 Part1 Part2 Part3 Part4 Part5"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

/-- Printed as deleted, repealed, omitted or spent. -/
noncomputable def deleted : Tree Nat := table% "
5 7A(8) 8D 8E 8F"

theorem deleted_absent : ∀ k ∈ deleted, ¬ k ∈ provisions := absent sorted (by decide +kernel)

end Law.RetirementAndReEmploymentAct
