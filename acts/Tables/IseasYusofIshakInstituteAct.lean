import Law
/-! ISEAS – Yusof Ishak Institute Act 1968. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.IseasYusofIshakInstituteAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (20 files). -/
def source : String := "26e154107fefce67c6a09b6ad8b2257733d2e86492273f2e054f439edcb53c05"

noncomputable def provisions : Table := table% "
1 2 3 4 4(1) 4(1)(a) 4(1)(b) 4(1)(c) 4(2) 4(3) 4(4) 4(5) 4(6) 4(7) 4(8) 4(9) 4(10) 4(11) 5 5(a) 5(b) 5(c) 5(d)
5A 6 6(1) 6(2) 6(3) 8 8(1) 8(2) 9 9(1) 9(2) 9(3) 9A 10 10(1) 10(2) 10(2)(a) 10(2)(b) 11 11(1) 11(2) 12 12(1)
12(2) 12(2)(a) 12(2)(b) 12(2)(c) 12(2)(d) 12(3) 12(3)(a) 12(3)(b) 12(4) 13 13(1) 13(2) 13(2)(a) 13(2)(b)
13(2)(c) 13(2)(d) 13(3) 13(4) 14 14(1) 14(2) 14(2)(a) 14(2)(b) 14(2)(c) 14(2)(d) 14(2)(d)(i) 14(2)(d)(ii)
14(2)(d)(iii) 14(2)(d)(iv) 14(2)(d)(v) 14(2)(d)(vi) 14(2)(d)(vii) 14(2)(e) 14(2)(e)(i) 14(2)(e)(ii)
14(2)(e)(iii) 14(2)(f) 14(2)(g) 14(2)(h) 14(3) 14(4) 14(5) 15 15(1) 15(2) 15(2)(a) 15(2)(b) 15(2)(c) 15(3) 16
16(1) 16(2) 16(3) 17 17(a) 17(b)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

/-- Printed as deleted, repealed, omitted or spent. -/
noncomputable def deleted : Tree Nat := table% "
11A 7"

theorem deleted_absent : ∀ k ∈ deleted, ¬ k ∈ provisions := absent sorted (by decide +kernel)

end Law.IseasYusofIshakInstituteAct
