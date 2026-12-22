import Law
/-! Service Lands Act 1963. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.ServiceLandsAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (2 files). -/
def source : String := "ac8f731a54159e87678432a7f41bd7bbe3d66778a9b88245bf503ef6cbda2860"

noncomputable def provisions : Table := table% "
1 2 2(1) 2(2) 2(3)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.ServiceLandsAct
