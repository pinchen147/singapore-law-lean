import Law
/-! Contributory Negligence and Personal Injuries Act 1953. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.ContributoryNegligenceAndPersonalInjuriesAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (5 files). -/
def source : String := "bd616dab12d58b304a74347513e965b95d92576e3b8d33c748cd8bf5ebc19ae8"

noncomputable def provisions : Table := table% "
1 2 3 3(1) 3(2) 3(3) 3(4) 3(5) 3(5)(a) 3(5)(b) 3(6) 4 5 5(1) 5(2) 5(3)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.ContributoryNegligenceAndPersonalInjuriesAct
