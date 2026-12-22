import Law
/-! Singapore Corporation of Rehabilitative Enterprises Act 1975. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.SingaporeCorporationOfRehabilitativeEnterprisesAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (33 files). -/
def source : String := "13abbf2860f92593bef10fcfe0623930b49269cb2298cc2be82dfc1fa28c8e1a"

noncomputable def provisions : Table := table% "
1 2 3 3(1) 3(2) 4 4(1) 4(1)(a) 4(1)(b) 4(1)(c) 4(1)(d) 4(2) 4(3) 4(4) 4(5) 5 6 6(1) 6(1)(a) 6(1)(b) 6(2) 6(3)
6(4) 6(5) 6(6) 6(7) 8 9 9(1) 9(2) 10 10(1) 10(2) 10(3) 10(4) 10(5) 11 11(1) 11(1)(a) 11(1)(b) 11(2) 11(3) 12
13 14 14(1) 14(2) 15 15(a) 15(b) 15(c) 15(d) 15(e) 15(f) 15(g) 16 16(a) 16(b) 16(c) 16(d) 16(e) 16(f) 16(g)
16(h) 16(i) 16(j) 16(k) 16(l) 16(m) 17 17(1) 17(2) 17(3) 17(4) 17(5) 18 18(1) 18(2) 18(2)(a) 18(2)(b) 19 20
20(1) 20(2) 21 22 24 25 26 26(1) 26(2) 26(3) 26(4) 27 28 28A 29 30 35 35(1) 35(2) 35(3) 35(4) 36 36(1) 36(2)
Part1 Part2 Part3 Part4 Part5 Part6 Part7"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

/-- Printed as deleted, repealed, omitted or spent. -/
noncomputable def deleted : Tree Nat := table% "
23 7"

theorem deleted_absent : ∀ k ∈ deleted, ¬ k ∈ provisions := absent sorted (by decide +kernel)

end Law.SingaporeCorporationOfRehabilitativeEnterprisesAct
