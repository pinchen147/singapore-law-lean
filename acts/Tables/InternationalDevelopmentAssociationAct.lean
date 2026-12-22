import Law
/-! International Development Association Act 2002. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.InternationalDevelopmentAssociationAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (11 files). -/
def source : String := "736f0c922d8b7b62ab1e0db4a37eaf511b7d34913f79de534d96de5a1c0bbdb2"

noncomputable def provisions : Table := table% "
Sch Sch:ArtVIII Sch:ArtVIII(i) Sch:ArtVIII(ii) Sch:ArtVIII(iii) Sch:ArtVIII(a) Sch:ArtVIII(b) Sch:ArtVIII(c)
Sch:ArtVIII(c)(i) Sch:ArtVIII(c)(ii) Sch:ArtVIII(d) Sch:ArtVIII(d)(i) Sch:ArtVIII(d)(ii) 1 2 3 3(a) 3(b)
3(b)(i) 3(b)(ii) 4 4(1) 4(2) 5 5(1) 5(2) 6 6(1) 6(2) 7 8 8(1) 8(2) 8(2)(a) 8(2)(b) 8(3) 9 10 10(1) 10(2)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.InternationalDevelopmentAssociationAct
