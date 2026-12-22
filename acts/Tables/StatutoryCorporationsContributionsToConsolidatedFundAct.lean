import Law
/-! Statutory Corporations (Contributions to Consolidated Fund) Act 1989. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.StatutoryCorporationsContributionsToConsolidatedFundAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (5 files). -/
def source : String := "a3a0ec2c667d3dda20d5fb9786541ab6defb6118cdf168c114b5a07124642ddc"

noncomputable def provisions : Table := table% "
Sch Sch:1 Sch:2 Sch:3 Sch:4 Sch:5 Sch:6 Sch:7 Sch:8 Sch:9 Sch:10 Sch:11 Sch:12 Sch:13 Sch:14 Sch:15 Sch:16
Sch:17 Sch:18 Sch:19 Sch:20 Sch:21 Sch:22 Sch:23 Sch:24 Sch:25 Sch:26 Sch:27 Sch:28 Sch:29 Sch:30 Sch:31
Sch:32 Sch:33 Sch:34 Sch:35 Sch:36 Sch:37 Sch:38 Sch:39 Sch:40 Sch:41 Sch:42 Sch:43 Sch:44 Sch:45 Sch:46
Sch:47 Sch:48 Sch:49 1 2 3 3(a) 3(b) 4"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.StatutoryCorporationsContributionsToConsolidatedFundAct
