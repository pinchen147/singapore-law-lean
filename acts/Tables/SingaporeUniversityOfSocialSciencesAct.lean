import Law
/-! Singapore University of Social Sciences Act 2017. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.SingaporeUniversityOfSocialSciencesAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (11 files). -/
def source : String := "7c23dbeec6e30e5578d1007a0a174d122c6ee89c1bec87f574b44daee0be6104"

noncomputable def provisions : Table := table% "
1 2 3 4 4(1) 4(2) 4(3) 5 5(1) 5(2) 6 6(1) 6(2) 7 7(1) 7(1)(a) 7(1)(b) 7(1)(c) 7(1)(d) 7(1)(e) 7(2) 7(3) 8 8(1)
8(2) 9 9(1) 9(2) 9(2)(a) 9(2)(b) 9(3) 9(3)(a) 9(3)(b) 9(4) 9(5) 10 10(1) 10(2) 11 11(1) 11(2)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.SingaporeUniversityOfSocialSciencesAct
