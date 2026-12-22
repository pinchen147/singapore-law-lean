import Law
/-! Evidence (Civil Proceedings in Other Jurisdictions) Act 1979. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.EvidenceCivilProceedingsInOtherJurisdictionsAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (6 files). -/
def source : String := "c7e3f360f7cb60184f6361ac089d63ea5a9f387729a8971d61e619eb808164ba"

noncomputable def provisions : Table := table% "
1 2 3 3(a) 3(b) 4 4(1) 4(2) 4(2)(a) 4(2)(b) 4(2)(c) 4(2)(d) 4(2)(e) 4(2)(f) 4(3) 4(4) 4(4)(a) 4(4)(b) 4(5) 5
5(1) 5(1)(a) 5(1)(b) 5(2) 5(2)(a) 5(2)(b) 5(3) 5(4) 6 6(a) 6(b) 6(c)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.EvidenceCivilProceedingsInOtherJurisdictionsAct
