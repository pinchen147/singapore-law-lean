import Law
/-! Apportionment of Rents Act 1909. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.ApportionmentOfRentsAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (9 files). -/
def source : String := "2e5d41f78cd429fba7a47c987b9fd967d214a16ca6d5458086de162c5f4988ba"

noncomputable def provisions : Table := table% "
1 2 3 3(1) 3(2) 3(3) 3(4) 3(5) 4 5 6 7 7(1) 7(2) 7(3) 7(4) 7(5) 8 8(a) 8(a)(i) 8(a)(ii) 8(a)(iii) 8(b) 8(b)(i)
8(b)(ii) 8(c) 9 9(1) 9(2)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.ApportionmentOfRentsAct
