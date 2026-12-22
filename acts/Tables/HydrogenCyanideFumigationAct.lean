import Law
/-! Hydrogen Cyanide (Fumigation) Act 1947. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.HydrogenCyanideFumigationAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (6 files). -/
def source : String := "10b702235076bf2c34a75f38257a9a6b714c74f78677e1a6a70552afa406f735"

noncomputable def provisions : Table := table% "
1 2 2(1) 2(2) 2(2)(a) 2(2)(b) 2(2)(c) 2(2)(d) 2(2)(e) 2(2)(f) 2(3) 2(4) 2(5) 3 3(1) 3(2) 4 4(a) 4(b) 4(c)
4(c)(i) 4(c)(ii) 4(c)(iii) 4(c)(iv) 4(d) 4(e) 4(f) 5 5(1) 5(2) 5(3) 5(4) 5(5) 6"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.HydrogenCyanideFumigationAct
