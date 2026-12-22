import Law
/-! Medical (Therapy, Education and Research) Act 1972. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.MedicalTherapyEducationAndResearchAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (20 files). -/
def source : String := "272e2f0d9c6b2b2bc3a9b89fbc8206acdbb8669041e019941c258cb2ffd68125"

noncomputable def provisions : Table := table% "
Sch Sch:1 1 2 2A 2B 3 4 4(1) 4(2) 5 6 7 7(a) 7(b) 7(c) 8 9 9(a) 9(b) 9(c) 10 10(1) 10(2) 11 11(1) 11(2) 11(3)
12 13 13(1) 13(2) 14 14(1) 14(2) 15 16 16(1) 16(2) 16(2)(a) 16(2)(b) 17 Part1 Part2 Part3 Part4"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.MedicalTherapyEducationAndResearchAct
