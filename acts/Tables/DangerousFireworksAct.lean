import Law
/-! Dangerous Fireworks Act 1972. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.DangerousFireworksAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (10 files). -/
def source : String := "fdbd235efd3a8044d3dfc6b8bb7aa32c315fba51b6db268647391a7f66c15289"

noncomputable def provisions : Table := table% "
1 2 3 3(1) 3(1)(a) 3(1)(b) 3(2) 3(2)(a) 3(2)(b) 4 4(1) 4(2) 4(3) 4(3)(a) 4(3)(b) 4(4) 4(5) 4(6) 5 6 6(1)
6(1)(a) 6(1)(b) 6(2) 6(2)(a) 6(2)(b) 7 7(1) 7(2) 8 8(a) 8(b) 9 10"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.DangerousFireworksAct
