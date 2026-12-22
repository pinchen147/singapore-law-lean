import Law
/-! Foreign Recruiting Act 1875. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.ForeignRecruitingAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (5 files). -/
def source : String := "203e49468ae3e0b97b5251e50bdb8ff7700950743738022c467e88a511096837"

noncomputable def provisions : Table := table% "
1 2 3 4 5 5(a) 5(b)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.ForeignRecruitingAct
