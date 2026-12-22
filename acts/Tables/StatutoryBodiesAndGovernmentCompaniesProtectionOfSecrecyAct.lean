import Law
/-! Statutory Bodies and Government Companies (Protection of Secrecy) Act 1983. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.StatutoryBodiesAndGovernmentCompaniesProtectionOfSecrecyAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (6 files). -/
def source : String := "a97174db7a4716e6c260f218c0a81a72aa256071447fdb652807de8cedf82a54"

noncomputable def provisions : Table := table% "
Sch Sch:Part1 Sch:Part2 Sch:1 Sch:2 Sch:3 Sch:4 Sch:5 Sch:6 Sch:7 Sch:8 Sch:9 Sch:10 Sch:11 Sch:12 Sch:13
Sch:14 Sch:15 Sch:16 Sch:17 Sch:18 Sch:19 Sch:20 Sch:21 Sch:22 Sch:23 Sch:24 Sch:25 Sch:26 Sch:27 Sch:28
Sch:29 Sch:30 Sch:31 Sch:32 Sch:33 1 2 3 3(1) 3(2) 3(2)(a) 3(2)(b) 3(3) 4 5 Part1 Part2"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.StatutoryBodiesAndGovernmentCompaniesProtectionOfSecrecyAct
