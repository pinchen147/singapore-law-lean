import Law
/-! Kidnapping Act 1961. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.KidnappingAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (14 files). -/
def source : String := "5a6439ed62d845bc2b9b945944f31e7448e843e080d112248bd0ec937f06eb4f"

noncomputable def provisions : Table := table% "
1 2 3 4 5 5(1) 5(2) 6 6(1) 6(2) 6(3) 7 7(1) 7(2) 7(3) 7(4) 8 8(1) 8(1)(a) 8(1)(b) 8(1)(c) 8(1)(d) 8(1)(e)
8(1)(f) 8(2) 8(3) 9 9(1) 9(2) 10 10(1) 10(1)(a) 10(1)(b) 10(1)(c) 10(2) 11 12 13 13(1) 13(2) 14 14(1) 14(2)
14(3)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.KidnappingAct
