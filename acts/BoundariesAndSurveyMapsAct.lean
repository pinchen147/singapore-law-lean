import Law
import Tables.BoundariesAndSurveyMapsAct
import Tables.LandSurveyorsAct
import Tables.LimitedLiabilityPartnershipsAct
import Tables.PlanningAct
/-! Boundaries and Survey Maps Act 1998. 2020 Revised Edition. 42 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.BoundariesAndSurveyMapsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(1) | 7(c) | 7(c)
2(1) | 4(1)(e) | 4(1)(e)
2(1) | 3(1) | 3(1)
2(1) | 3(2) | 3(2)
4(3) | (1)(e) | 4(1)(e)
5(2) | (1) | 5(1)
5(3) | (1) | 5(1)
5(3) | (2) | 5(2)
6(2) | (1) | 6(1)
7(f) | (d) | 7(d)
9(2) | (1) | 9(1)
11(2) | (1) | 11(1)
12(2) | (1) | 12(1)
12(3) | (1) | 12(1)
12(4) | (1) | 12(1)
13(2) | (1) | 13(1)
14(2) | (1) | 14(1)
14(3) | (1) | 14(1)
15(6) | (3)(c) | 15(3)(c)
16(3) | (2) | 16(2)
16(4) | (3) | 16(3)
16(5) | (2) | 16(2)
16(5) | (3) | 16(3)
17(1) | 7(f) | 7(f)
17(2)(a) | 7 | 7
17(2)(b) | (c) | 17(2)(c)
17(3) | (2)(a) | 17(2)(a)
17(4) | (2)(a) | 17(2)(a)
17(5) | (2)(b) | 17(2)(b)
18(1) | 7(f) | 7(f)
18(1) | 17 | 17
18(2) | 7(f) | 7(f)
18(2) | 17 | 17
21(2) | (1) | 21(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Land Surveyors Act 1991. -/
noncomputable def toLandSurveyorsAct : Tree Ref := refs% "
2(1) | 12 | 12
2(1)(e) | 17 | 17
2(1)(b) | 15 | 15
15(7) | 39 | 39"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def toLandSurveyorsActMissing : Tree Ref := refs% "
15(7) | 39 | 39 | old law on purpose"

theorem toLandSurveyorsAct_checked : Checked provisions LandSurveyorsAct.provisions toLandSurveyorsAct toLandSurveyorsActMissing :=
  checked LandSurveyorsAct.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
2(1)(e) | 4(1) | 4(1)
2(1)(b) | 2(1) | 2(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

/-- To Planning Act 1998. -/
noncomputable def toPlanningAct : Tree Ref := refs% "
15(3)(a) | 12 | 12
15(4) | 21(6) | 21(6)"

theorem toPlanningAct_checked : Checked provisions PlanningAct.provisions toPlanningAct .nil :=
  checked PlanningAct.sorted (by decide +kernel)

def counts : Counts := ⟨166, 42, 1, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toLandSurveyorsAct.size + toLimitedLiabilityPartnershipsAct.size + toPlanningAct.size, toLandSurveyorsActMissing.size, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toLandSurveyorsAct_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked
#print axioms toPlanningAct_checked

end Law.BoundariesAndSurveyMapsAct
