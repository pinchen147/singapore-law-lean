import Law
/-! International Finance Corporation Act 1968. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.InternationalFinanceCorporationAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (9 files). -/
def source : String := "ad5064318c2cf0c900da0d098e4d5971c72ed1345f5c65f6ecc70801d03dca14"

noncomputable def provisions : Table := table% "
Sch Sch:ArtVI Sch:ArtVI(i) Sch:ArtVI(ii) Sch:ArtVI(iii) Sch:ArtVI(a) Sch:ArtVI(b) Sch:ArtVI(c) Sch:ArtVI(c)(i)
Sch:ArtVI(c)(ii) Sch:ArtVI(d) Sch:ArtVI(d)(i) Sch:ArtVI(d)(ii) 1 2 3 3(a) 3(b) 4 4(a) 4(b) 5 6 7 7(1) 7(1)(a)
7(1)(b) 7(1)(c) 7(2) 8 8(1) 8(2)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.InternationalFinanceCorporationAct
