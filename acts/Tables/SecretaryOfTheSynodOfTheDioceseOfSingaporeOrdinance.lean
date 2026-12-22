import Law
/-! Secretary of the Synod of the Diocese of Singapore Ordinance 1959. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.SecretaryOfTheSynodOfTheDioceseOfSingaporeOrdinance

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (7 files). -/
def source : String := "1af81b0e6179b1efdb87250f2ea15b42b79284ba93a37b564c9c6734ca362058"

noncomputable def provisions : Table := table% "
Sch 1 2 2(1) 2(2) 2(3) 2(4) 3 3(1) 3(2) 3(3) 4 4(1) 4(2) 5 5(1) 5(2) 6"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.SecretaryOfTheSynodOfTheDioceseOfSingaporeOrdinance
