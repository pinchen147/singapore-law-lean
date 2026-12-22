import Law
/-! Inheritance (Family Provision) Act 1966. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.InheritanceFamilyProvisionAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (6 files). -/
def source : String := "1922ad9eceb1a2490076cb680856b5a90b6978d8729dbe25d1a117e839d13f31"

noncomputable def provisions : Table := table% "
1 1(1) 1(2) 2 3 3(1) 3(1)(a) 3(1)(b) 3(1)(c) 3(1)(d) 3(2) 3(2)(a) 3(2)(b) 3(2)(c) 3(2)(d) 3(3) 3(4) 3(5) 3(6)
3(7) 3(8) 4 4(1) 4(2) 4(2)(a) 4(2)(b) 4(2)(c) 4(3) 4(4) 4(5) 5 5(1) 5(2) 5(3) 6 6(1) 6(1)(a) 6(1)(b) 6(2)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.InheritanceFamilyProvisionAct
