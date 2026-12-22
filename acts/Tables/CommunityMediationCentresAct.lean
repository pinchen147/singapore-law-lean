import Law
/-! Community Mediation Centres Act 1997. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.CommunityMediationCentresAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (24 files). -/
def source : String := "dd9b16a61ed30e64d609c1599df6643dc8876481ed2cd4fbcf388a3eb2a855ee"

noncomputable def provisions : Table := table% "
1 2 2(1) 2(1)(a) 2(1)(b) 2(1)(c) 2(2) 2(3) 2(4) 3 4 5 5(1) 5(2) 5(3) 5(4) 5(5) 6 6(1) 6(2) 7 7(1) 7(2) 8 8(1)
8(2) 9 9(1) 9(2) 9(3) 9(4) 10 10(1) 10(2) 10(3) 10(4) 10(5) 11 11(1) 11(2) 11(3) 12 12(1) 12(2) 12(3) 13 13(1)
13(2) 14 14(1) 14(1)(a) 14(1)(a)(i) 14(1)(a)(ii) 14(1)(b) 14(2) 14(2)(a) 14(2)(b) 14(2)(c) 14(2)(d) 14(3)
14(4) 15 15(1) 15(1)(a) 15(1)(b) 15(2) 15(3) 15A 15A(1) 15A(1)(a) 15A(1)(b) 15A(2) 16 17 17(1) 17(1)(a)
17(1)(b) 17(2) 18 18(1) 18(1)(a) 18(1)(b) 18(2) 18(3) 18(3)(a) 18(3)(b) 18(3)(c) 19 19(1) 19(1)(a) 19(1)(b)
19(2) 19(2)(a) 19(2)(b) 19(2)(c) 19(3) 19(4) 19(5) 19(5)(a) 19(5)(b) 19(5)(c) 19(6) 19(6)(a) 19(6)(b) 20 20(a)
20(b) 20(c) 20(d) 20(e) 20(f) 22 23 23(1) 23(1)(a) 23(1)(b) 23(1)(c) 23(2) Part1 Part2 Part3 Part4"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

/-- Printed as deleted, repealed, omitted or spent. -/
noncomputable def deleted : Tree Nat := table% "
21"

theorem deleted_absent : ∀ k ∈ deleted, ¬ k ∈ provisions := absent sorted (by decide +kernel)

end Law.CommunityMediationCentresAct
