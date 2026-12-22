import Law
/-! Singapore Railway Transfer Ordinance 1918. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.SingaporeRailwayTransferOrdinance

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (10 files). -/
def source : String := "bd255deb76b961bb2ab79d134ff28270faed2e6e5e5f8815fd13ac89ad930d10"

noncomputable def provisions : Table := table% "
1 2 2(a) 2(b) 2(c) 2(d) 3 3(1) 3(2) 3(3) 3(4) 4 4(1) 4(1)(a) 4(1)(b) 4(2) 4(3) 4(3)(a) 4(3)(b) 4(4) 4(5) 4(6)
5 5(1) 5(2) 5(3) 5(4) 6 6(a) 6(b) 6(c) 7 8 9 9(a) 9(b) 9(c) 9(d) 10"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.SingaporeRailwayTransferOrdinance
