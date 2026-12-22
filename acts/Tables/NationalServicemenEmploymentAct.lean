import Law
/-! National Servicemen (Employment) Act 1970. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.NationalServicemenEmploymentAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (11 files). -/
def source : String := "348224d802facfd6abd27fbc41c90b6120c105e44d182ebe6b094e09b232a28a"

noncomputable def provisions : Table := table% "
1 2 3 3(1) 3(2) 3(3) 3(4) 4 4(1) 4(2) 5 5(1) 5(2) 5(2)(a) 5(2)(b) 5(3) 5(3)(a) 5(3)(b) 5(4) 5(5) 5(6) 6 6(1)
6(2) 6(3) 6(4) 7 7(1) 7(2) 8 8(1) 8(1)(a) 8(1)(b) 8(2) 8(2)(a) 8(2)(b) 8(2)(c) 9 9(1) 9(2) 10 11 11(a) 11(b)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.NationalServicemenEmploymentAct
