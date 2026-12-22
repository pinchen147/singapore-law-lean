import Law
/-! Daughters of Charity of the Canossian Institute Incorporation Ordinance 1949. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.DaughtersOfCharityOfTheCanossianInstituteIncorporationOrdinance

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (8 files). -/
def source : String := "31a1db18453fc9b4c442be8456ccdd2c8ce21791441d68e20deeb188bdcb7827"

noncomputable def provisions : Table := table% "
Sch Sch:(1) Sch:(2) 1 2 2(1) 2(2) 2(3) 3 3(1) 3(2) 4 5 5(1) 5(2) 6 7"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.DaughtersOfCharityOfTheCanossianInstituteIncorporationOrdinance
