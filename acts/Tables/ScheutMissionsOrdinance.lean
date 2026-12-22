import Law
/-! Scheut Missions Ordinance 1938. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.ScheutMissionsOrdinance

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (9 files). -/
def source : String := "395369f750baefdd5b4d754f83ab20f602a67ec2df7c26a01209acae34ac631d"

noncomputable def provisions : Table := table% "
Sch1 Sch1:1 Sch1:2 Sch1:3 Sch1:4 Sch1:5 Sch1:6 Sch1:7 Sch2 Sch2:8 1 2 2(1) 2(2) 3 4 5 5(1) 5(2) 6 6(1) 6(2) 7
SubXX SubXXI"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.ScheutMissionsOrdinance
