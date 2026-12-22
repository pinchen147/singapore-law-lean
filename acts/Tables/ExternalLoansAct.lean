import Law
/-! External Loans Act 1968. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.ExternalLoansAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (6 files). -/
def source : String := "b9c1d178e27d5f7f3d4188756df6a69431578f4f37434a294ba70ff0e0e42df5"

noncomputable def provisions : Table := table% "
1 2 2(1) 2(1)(a) 2(1)(b) 2(1)(c) 2(2) 2(3) 2(4) 2(5) 3 3(1) 3(2) 3(3) 3(4) 3(5) 3(5)(a) 3(5)(b) 3(6) 3(7) 4
4(a) 4(b) 4(c) 4(d) 4(e) 4(f) 5 5(1) 5(2) 5(3) 6"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.ExternalLoansAct
