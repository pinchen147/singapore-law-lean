import Law
/-! Third Parties (Rights against Insurers) Act 1930. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.ThirdPartiesRightsAgainstInsurersAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (5 files). -/
def source : String := "6a41a3b4e6404dffe8f3d0fcd4cd816e2665a0871fa6ad617b6e10e0c639b62a"

noncomputable def provisions : Table := table% "
1 1(1) 1(1)(a) 1(1)(b) 1(2) 1(3) 1(4) 1(4)(a) 1(4)(b) 1(5) 1(6) 1(6)(a) 1(6)(b) 2 2(1) 2(2) 2(3) 3 3A 4"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.ThirdPartiesRightsAgainstInsurersAct
