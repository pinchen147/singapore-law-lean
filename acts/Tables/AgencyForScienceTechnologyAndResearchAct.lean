import Law
/-! Agency for Science, Technology and Research Act 1990. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.AgencyForScienceTechnologyAndResearchAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (26 files). -/
def source : String := "08f362cf64700d683073cef61b554a40fd93dff473540edff3d61b3471794f0f"

noncomputable def provisions : Table := table% "
Sch Sch:1 Sch:1(1) Sch:1(2) Sch:2 Sch:3 Sch:3(1) Sch:3(2) Sch:3(2)(a) Sch:3(2)(b) Sch:4 Sch:5 Sch:6 Sch:7
Sch:8 Sch:9 Sch:9(a) Sch:9(b) Sch:10 Sch:11 Sch:11(a) Sch:11(b) Sch:11(c) Sch:12 Sch:13 Sch:13(1) Sch:13(2)
Sch:13(2)(a) Sch:13(2)(b) Sch:13(3) Sch:13(4) Sch:13(5) Sch:13(6) Sch:13(7) Sch:13(8) Sch:14 1 2 3 3(1)
3(1)(a) 3(1)(b) 3(1)(c) 3(2) 4 4(1) 4(2) 4(2)(a) 4(2)(b) 4(3) 4(4) 4(5) 4(6) 5 5(1) 5(1)(a) 5(1)(b) 5(2) 6
6(1) 6(1)(a) 6(1)(a)(i) 6(1)(a)(ii) 6(1)(a)(iii) 6(1)(b) 6(1)(c) 6(1)(d) 6(1)(e) 6(1)(f) 6(1)(g) 6(1)(h)
6(1)(i) 6(1)(j) 6(1)(k) 6(1)(l) 6(2) 6(2)(a) 6(2)(b) 6(2)(c) 6(3) 6(3)(a) 6(3)(b) 6(4) 7 7(1) 7(1)(a) 7(1)(b)
7(1)(c) 7(1)(d) 7(1)(d)(i) 7(1)(d)(ii) 7(1)(e) 7(1)(f) 7(1)(g) 7(1)(h) 7(1)(i) 7(1)(j) 7(1)(k) 7(1)(l) 7(1)(m)
7(1)(n) 7(1)(o) 7(1)(p) 7(1)(q) 7(1)(r) 7(1)(s) 7(1)(t) 7(2) 7(3) 8 9 10 10(a) 10(b) 11 11(1) 11(2) 11(3) 12
14 15 15(1) 15(2) 16 16(1) 16(2) 16(2)(a) 16(2)(b) 16(3) 17 19 19(1) 19(2) 20 20(1) 20(2) 20(2)(a) 20(2)(b) 21
21(1) 21(1)(a) 21(1)(b) 21(1)(c) 21(1)(d) 21(2) 21(3) 22 22(1) 22(2) 22(3) 23 23(1) 23(2) 23(3) 23(4) 23(5) 24
24(a) 24(b) 24(c) 25"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

/-- Printed as deleted, repealed, omitted or spent. -/
noncomputable def deleted : Tree Nat := table% "
13 18"

theorem deleted_absent : ∀ k ∈ deleted, ¬ k ∈ provisions := absent sorted (by decide +kernel)

end Law.AgencyForScienceTechnologyAndResearchAct
