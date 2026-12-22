import Law
/-! Singapore Tourism (Cess Collection) Act 1972. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.SingaporeTourismCessCollectionAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (27 files). -/
def source : String := "0cd42743ba79516e6c39b7afda0b0a13f0591b1a5118c163c2081b407bd2c045"

noncomputable def provisions : Table := table% "
1 2 2(a) 2(b) 2(c) 2(d) 2(e) 2A 3 3(1) 3(2) 3(3) 4 5 5(1) 5(2) 5(2)(a) 5(2)(b) 5(3) 5(3)(a) 5(3)(b) 5(3)(c)
5(3)(d) 5(4) 5(4)(a) 5(4)(b) 5(4)(c) 5(4)(d) 5(4)(e) 5(5) 5(5)(a) 5(5)(b) 5(5)(b)(i) 5(5)(b)(ii) 5(6) 5(6)(a)
5(6)(b) 5(6)(c) 5(6)(d) 5(7) 5(8) 6 6(1) 6(2) 6(3) 8 8(1) 8(1)(a) 8(1)(b) 8(1)(c) 8(1)(c)(i) 8(1)(c)(ii)
8(1)(c)(iii) 8(2) 8(2)(a) 8(2)(b) 9 9(1) 9(1)(a) 9(1)(b) 9(1)(c) 9(2) 9(2)(a) 9(2)(b) 9(2)(c) 9(3) 9(3)(a)
9(3)(b) 9(4) 9(5) 9(5)(a) 9(5)(b) 9(6) 10 10(1) 10(2) 10(3) 10(4) 10(4)(a) 10(4)(b) 10(4)(c) 10(5) 11 12 12(1)
12(2) 12(3) 12(4) 13 13(1) 13(1)(a) 13(1)(b) 13(2) 13(3) 14 14(1) 14(2) 15 15(1) 15(2) 15(3) 15(3)(a) 15(3)(b)
15(3)(c) 16 16(1) 16(2) 17 18 18(1) 18(1)(a) 18(1)(b) 18(1)(c) 18(1)(d) 18(1)(e) 18(2) 19 20 20(1) 20(2) 20(3)
22 23 24 24(1) 24(2) 25 26"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

/-- Printed as deleted, repealed, omitted or spent. -/
noncomputable def deleted : Tree Nat := table% "
21 7"

theorem deleted_absent : ∀ k ∈ deleted, ¬ k ∈ provisions := absent sorted (by decide +kernel)

end Law.SingaporeTourismCessCollectionAct
