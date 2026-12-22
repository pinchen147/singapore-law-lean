import Law
/-! People’s Association Act 1960. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.PeoplesAssociationAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (19 files). -/
def source : String := "60bd483ca80350ad6975ac3cb72186cc0a4c0bf122cded4cc4c561ef640746cb"

noncomputable def provisions : Table := table% "
Sch Sch:1 Sch:5 Sch:13 Sch:14 Sch:16 Sch:26 Sch:28 Sch:29 Sch:46 Sch:51 Sch:63 1 2 2(1) 2(2) 2(3) 3 4 4(1)
4(1)(a) 4(1)(b) 4(1)(c) 4(1)(d) 4(2) 4(3) 4(3)(a) 4(3)(b) 4(4) 4(5) 4(5)(a) 4(5)(b) 4(6) 4(6)(a) 4(6)(b) 4(7)
5 5(1) 5(1)(a) 5(1)(b) 5(2) 5(3) 5(4) 5A 6 6(1) 6(2) 6(3) 6(4) 6(5) 6(5)(a) 6(5)(b) 6(6) 6(7) 6(8) 6(9) 6(10)
7 7(1) 7(1)(a) 7(1)(b) 7(2) 8 8(a) 8(b) 8(c) 8(d) 8(e) 9 9(a) 9(b) 9(c) 9(d) 9(e) 9(f) 9(g) 9(h) 9(i) 9(j)
9(k) 10 10(a) 10(b) 10(c) 11 11(1) 11(2) 13 13(1) 13(1)(a) 13(1)(b) 13(2) 13(2)(a) 13(2)(b) 13(3) 13(4) 13A 14
15 15(1) 15(2) 15(3) 16 16(1) 16(1)(a) 16(1)(b) 16(2)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

/-- Printed as deleted, repealed, omitted or spent. -/
noncomputable def deleted : Tree Nat := table% "
12"

theorem deleted_absent : ∀ k ∈ deleted, ¬ k ∈ provisions := absent sorted (by decide +kernel)

end Law.PeoplesAssociationAct
