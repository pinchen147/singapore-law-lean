import Law
/-! Multi-Level Marketing and Pyramid Selling (Prohibition) Act 1973. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.MultiLevelMarketingAndPyramidSellingProhibitionAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (10 files). -/
def source : String := "4b9e994b5f338de7aa5caedc6bddfbf485279246c90d18ff8489f2e372fbd780"

noncomputable def provisions : Table := table% "
1 2 2(1) 2(1)(a) 2(1)(b) 2(1)(b)(i) 2(1)(b)(ii) 2(1)(c) 2(2) 2(3) 3 3(1) 3(2) 4 4(1) 4(2) 5 5(1) 5(2) 6 6(1)
6(2) 6(3) 6(3)(a) 6(3)(b) 6(4) 7 7(1) 7(1)(a) 7(1)(b) 7(2) 7(3) 7(4) 8 9 10"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.MultiLevelMarketingAndPyramidSellingProhibitionAct
