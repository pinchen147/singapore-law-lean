import Law
/-! Arms Offences Act 1973. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.ArmsOffencesAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (14 files). -/
def source : String := "78ff4a42ace0a2f348e5544fe8d5db8dc44144d721ff5ea124ecf3bce960c96d"

noncomputable def provisions : Table := table% "
Sch Sch:1 Sch:2 Sch:3 Sch:4 Sch:5 Sch:6 Sch:7 Sch:8 Sch:9 Sch:10 1 2 2(a) 2(b) 3 3(1) 3(2) 3(3) 3(4) 4 4(1)
4(2) 4A 5 6 6(1) 6(1)(a) 6(1)(b) 6(2) 7 8 9 10 10(a) 10(b) 10(c) 10(d) 11 12"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.ArmsOffencesAct
