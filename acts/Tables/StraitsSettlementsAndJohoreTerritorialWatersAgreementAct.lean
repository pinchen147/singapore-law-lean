import Law
/-! Straits Settlements and Johore Territorial Waters (Agreement) Act 1928. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.StraitsSettlementsAndJohoreTerritorialWatersAgreementAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (3 files). -/
def source : String := "ac263b181e8c25bcc796d9ae337ff5db82fc80402ef992bd424d25ce57710400"

noncomputable def provisions : Table := table% "
Sch Sch:ArtI Sch:ArtII Sch:ArtIII Sch:ArtIV 1 2"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.StraitsSettlementsAndJohoreTerritorialWatersAgreementAct
