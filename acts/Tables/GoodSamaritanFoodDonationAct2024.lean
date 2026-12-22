import Law
/-! Good Samaritan Food Donation Act 2024. Act 26 of 2024. Every provision, in the order printed. -/
namespace Law.GoodSamaritanFoodDonationAct2024

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (5 files). -/
def source : String := "53147aa2721f81f100f60a24d496d95245e558533b1f03fb15f908f381c71526"

noncomputable def provisions : Table := table% "
1 2 2(a) 2(b) 2(c) 2(d) 2(e) 2(f) 3 3(a) 3(b) 4 4(1) 4(1)(a) 4(1)(b) 4(1)(c) 4(1)(d) 4(2) 5 5(1) 5(2) 5(2)(a)
5(2)(b)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.GoodSamaritanFoodDonationAct2024
