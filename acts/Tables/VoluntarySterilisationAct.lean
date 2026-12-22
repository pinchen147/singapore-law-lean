import Law
/-! Voluntary Sterilisation Act 1974. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.VoluntarySterilisationAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (13 files). -/
def source : String := "4f13f70be157d4c01c4e44d0a506df36d4cd32480fe710d7cd21377b0c30d457"

noncomputable def provisions : Table := table% "
1 2 2(a) 2(b) 2(c) 3 3(1) 3(2) 3(2)(a) 3(2)(b) 3(2)(c) 3(2)(d) 3(2)(e) 3(3) 3(4) 3(4)(a) 3(4)(b) 3(5) 4 4(1)
4(1)(a) 4(1)(b) 4(2) 5 5(1) 5(1)(a) 5(1)(b) 5(2) 6 6(a) 6(b) 7 8 8(a) 8(b) 9 10 13 13(1) 13(2) 13(2)(a)
13(2)(b) 13(2)(b)(i) 13(2)(b)(ii) 13(2)(b)(iii) 13(2)(c) 13(2)(d)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

/-- Printed as deleted, repealed, omitted or spent. -/
noncomputable def deleted : Tree Nat := table% "
11 12"

theorem deleted_absent : ∀ k ∈ deleted, ¬ k ∈ provisions := absent sorted (by decide +kernel)

end Law.VoluntarySterilisationAct
