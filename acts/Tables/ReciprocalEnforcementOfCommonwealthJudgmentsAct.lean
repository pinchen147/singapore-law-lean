import Law
/-! Reciprocal Enforcement of Commonwealth Judgments Act 1921. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.ReciprocalEnforcementOfCommonwealthJudgmentsAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (8 files). -/
def source : String := "83a2e224666182491fe2428f0f457ff693cd8b62a04287b31f32e9a2f598d584"

noncomputable def provisions : Table := table% "
1 2 2(1) 2(2) 2A 3 3(1) 3(2) 3(2)(a) 3(2)(b) 3(2)(c) 3(2)(d) 3(2)(e) 3(2)(f) 3(3) 3(3)(a) 3(3)(b) 3(3)(c) 3(4)
3(4)(a) 3(4)(b) 3(4)(c) 3(5) 4 5 5(1) 5(2) 6 6(1) 6(2) 7 7(1) 7(2)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.ReciprocalEnforcementOfCommonwealthJudgmentsAct
