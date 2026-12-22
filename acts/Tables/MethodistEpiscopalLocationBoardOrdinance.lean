import Law
/-! Methodist Episcopal Location Board Ordinance 1908. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.MethodistEpiscopalLocationBoardOrdinance

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (7 files). -/
def source : String := "1acc8c752ba74d5ee580a8000c1064ed4cb433c4062ea371e829a565f2c991eb"

noncomputable def provisions : Table := table% "
Sch Sch:1 Sch:1(i) Sch:11760 Sch:11760(ii) Sch:11760(iii) Sch:11760(iv) Sch:6988 Sch:6988(v) Sch:2 Sch:3
Sch:3(i) Sch:3(ii) Sch:3(iii) Sch:4 Sch:67 Sch:5 Sch:6 Sch:7 Sch:8 Sch:8(i) Sch:280 Sch:277 Sch:277(ii)
Sch:281 Sch:277(iii) Sch:9 Sch:9(i) Sch:9(ii) Sch:9(iii) Sch:10 Sch:11 Sch:12 Sch:13 Sch:14 Sch:15 Sch:16
Sch:17 Sch:18 Sch:19 Sch:20 Sch:21 Sch:22 Sch:23 Sch:24 Sch:25 1 2 2(1) 2(2) 2(3) 3 3(1) 3(2) 4 4(1) 4(2) 5
5(1) 5(2) 6 PartIII"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.MethodistEpiscopalLocationBoardOrdinance
