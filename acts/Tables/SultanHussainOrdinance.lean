import Law
/-! Sultan Hussain Ordinance 1904. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.SultanHussainOrdinance

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (4 files). -/
def source : String := "057e6d3bec19f535439109a6d36784b21234ac5a06408a02ae8bf0179e7db93f"

noncomputable def provisions : Table := table% "
1 2 3 3(1) 3(2) 3(3) 3(3)(a) 3(3)(b) 3(3)(c) 3(3)(d) 4"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.SultanHussainOrdinance
