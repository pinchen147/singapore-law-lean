import Law
/-! Minister for Finance (Incorporation) Act 1959. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.MinisterForFinanceIncorporationAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (8 files). -/
def source : String := "ca1394a20d9ad1e5e42b4f701ba75e84b6baff01e9245ddf4301210ff733aecb"

noncomputable def provisions : Table := table% "
1 2 2(1) 2(2) 3 4 4(1) 4(2) 5 5(1) 5(2) 5(3) 6 7 8"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.MinisterForFinanceIncorporationAct
