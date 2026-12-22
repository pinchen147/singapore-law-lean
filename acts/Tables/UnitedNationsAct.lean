import Law
/-! United Nations Act 2001. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.UnitedNationsAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (7 files). -/
def source : String := "770ca83c0224debaea55132471b3ee764b4dc63800e4f4e831a5f449e3f30052"

noncomputable def provisions : Table := table% "
1 2 2(1) 2(1)(a) 2(1)(b) 2(2) 2(3) 2(4) 2(5) 2(6) 2(7) 3 3(1) 3(1)(a) 3(1)(b) 3(2) 4 5 5(1) 5(1)(a) 5(1)(b)
5(2) 6 6(1) 6(2) 7"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.UnitedNationsAct
