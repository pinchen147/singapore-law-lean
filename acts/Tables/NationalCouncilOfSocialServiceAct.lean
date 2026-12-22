import Law
/-! National Council of Social Service Act 1992. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.NationalCouncilOfSocialServiceAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (34 files). -/
def source : String := "e077112f20c4e4818b3a2480e6caaec557dc41c3bcb0b30e7943ced3664492a3"

noncomputable def provisions : Table := table% "
1 2 3 4 4(1) 4(2) 4(2)(a) 4(2)(b) 4(3) 4(4) 5 5(1) 5(1)(a) 5(1)(b) 5(1)(b)(i) 5(1)(b)(ii) 5(1)(c) 5(1)(d)
5(1)(e) 5(1)(f) 5(1)(g) 5(1)(h) 5(1)(i) 5(1)(j) 5(2) 5(3) 5(4) 5(5) 5(6) 5(7) 5(8) 5(8)(a) 5(8)(b) 5(9)
5(9)(a) 5(9)(b) 5(10) 5(10)(a) 5(10)(b) 6 6(1) 6(2) 7 8 9 9(1) 9(2) 9(3) 10 10(a) 10(b) 10(c) 10(d) 10(e)
10(f) 10(g) 10(h) 10(i) 10(j) 10(k) 10(l) 11 11(1) 11(1)(a) 11(1)(b) 11(1)(c) 11(1)(d) 11(1)(e) 11(1)(f)
11(1)(g) 11(1)(h) 11(1)(i) 11(2) 11(3) 12 12(1) 12(1)(a) 12(1)(b) 12(1)(c) 12(2) 12(3) 13 13(1) 13(2) 13(3)
13(4) 13(4)(a) 13(4)(b) 13(5) 13(6) 13(6)(a) 13(6)(b) 13(7) 14 14(1) 14(2) 14(3) 15 15(1) 15(1)(a) 15(1)(b)
15(1)(c) 15(2) 15(3) 15(4) 16 16(1) 16(2) 17 17(1) 17(2) 17(3) 18 19 20 21 22 22(1) 22(2) 22(2)(a) 22(2)(b) 23
24 24(1) 24(2) 24(3) 24A 26 28 29 34 36 37 37(1) 37(2) 37(2)(a) 37(2)(b) 37(2)(c) 37(2)(d) 37(2)(e) 37(2)(f)
37(2)(g) 37(2)(h) 37(2)(i) 37(2)(j) 37(3) Part1 Part2 Part3 Part4 Part5 Part6 Part7"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

/-- Printed as deleted, repealed, omitted or spent. -/
noncomputable def deleted : Tree Nat := table% "
25 27 35"

theorem deleted_absent : ∀ k ∈ deleted, ¬ k ∈ provisions := absent sorted (by decide +kernel)

end Law.NationalCouncilOfSocialServiceAct
