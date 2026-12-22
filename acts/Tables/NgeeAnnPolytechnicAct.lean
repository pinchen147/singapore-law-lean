import Law
/-! Ngee Ann Polytechnic Act 1967. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.NgeeAnnPolytechnicAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (27 files). -/
def source : String := "480c7f2127810f5b188082cd0851ceeaa4029e4c6eb9819b0ae7939f0a255bdc"

noncomputable def provisions : Table := table% "
1 2 3 4 4(a) 4(b) 4(c) 5 6 7 7(1) 7(1)(a) 7(1)(b) 7(1)(c) 7(1)(d) 7(1)(e) 7(2) 8 8(1) 8(1)(a) 8(1)(b) 8(2)
8(3) 9 9(1) 9(2) 10 10(1) 10(2) 10(2)(a) 10(2)(b) 10(2)(c) 10(2)(d) 10(2)(e) 10(2)(f) 10(2)(g) 11 11(a) 11(b)
11(c) 11(d) 11(e) 11(f) 12 12(1) 12(2) 12(3) 12(4) 12(5) 12(6) 12(7) 12(8) 13 13(1) 13(2) 13(2)(a) 13(2)(b)
13(2)(c) 13(2)(d) 13(3) 13(4) 13(5) 14 14(1) 14(2) 15 15(1) 15(1)(a) 15(1)(b) 15(1)(c) 15(2) 16 16(a) 16(b)
16(c) 16(d) 16(e) 16(f) 17 17(1) 17(2) 17(3) 19 19(1) 19(2) 19(3) 19(3)(a) 19(3)(b) 19(3)(b)(i) 19(3)(b)(ii)
19(3)(b)(iii) 19(3)(b)(iv) 19(4) 19(5) 19A 20 20(1) 20(1)(a) 20(1)(b) 20(1)(c) 20(2) 20A 22 22(1) 22(2) 22(3)
23 23(1) 23(2) 24 24(1) 24(2) 24(2)(a) 24(2)(a)(i) 24(2)(a)(ii) 24(2)(b) 24(2)(c) 24(2)(d) 24(2)(e) 24(2)(f)
24(2)(g) 24(2)(h) 24(2)(i) 24(3) 25"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

/-- Printed as deleted, repealed, omitted or spent. -/
noncomputable def deleted : Tree Nat := table% "
18 21"

theorem deleted_absent : ∀ k ∈ deleted, ¬ k ∈ provisions := absent sorted (by decide +kernel)

end Law.NgeeAnnPolytechnicAct
