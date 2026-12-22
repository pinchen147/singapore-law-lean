import Law
/-! Portuguese Missions Ordinance 1910. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.PortugueseMissionsOrdinance

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (13 files). -/
def source : String := "f20758bc7aede7aa22a74111e0b83556ccebc8fe06287e7e2bf70c8b8d67ac47"

noncomputable def provisions : Table := table% "
Sch1 Sch1:1 Sch1:2 Sch1:3 Sch2 Sch2:4 Sch3 Sch3:5 Sch3:6 Sch3:7 Sch4 Sch4:8 Sch4:9 Sch5 Sch5:10 1 2 2(1) 2(2)
3 4 5 5(1) 5(2) 6 6(1) 6(2) 7 7(1) 7(2) 8"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.PortugueseMissionsOrdinance
