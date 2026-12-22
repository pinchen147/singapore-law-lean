import Law
/-! Exchanges (Demutualisation and Merger) Act 1999. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.ExchangesDemutualisationAndMergerAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (13 files). -/
def source : String := "5488e42b0423c2d3e52a9a0a73784e3c2d066ada2272d707f40d9e9723111e1e"

noncomputable def provisions : Table := table% "
1 2 3 3(1) 3(2) 3(2)(a) 3(2)(b) 4 4(1) 4(2) 4(3) 4(4) 4(4)(a) 4(4)(b) 4(5) 5 5(1) 5(2) 5(3) 5(4) 5(5) 5(5)(a)
5(5)(b) 6 6(1) 6(2) 6(3) 6(3)(a) 6(3)(b) 6(4) 6(5) 6(5)(a) 6(5)(b) 7 7(1) 7(2) 7(3) 8 8(1) 8(2) 8(3) 8(4) 9 10
10(1) 10(2) 11 11(1) 11(1)(a) 11(1)(b) 11(1)(c) 11(2) 11(2)(a) 11(2)(b) 11(2)(c) 11(2)(d) 12 12(1) 12(1)(a)
12(1)(b) 12(1)(c) 12(2) 13"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.ExchangesDemutualisationAndMergerAct
