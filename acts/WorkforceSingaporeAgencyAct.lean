import Law
import Tables.WorkforceSingaporeAgencyAct
import Tables.PublicSectorGovernanceAct
import Tables.InterpretationAct
import Tables.PenalCode
import Tables.LimitedLiabilityPartnershipsAct
/-! Workforce Singapore Agency Act 2003. 2020 Revised Edition. 45 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.WorkforceSingaporeAgencyAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 2 | 2
Sch | 32(1) | 32(1)
2 | 3 | 3
2 | 7A | 7A
2 | 7A | 7A
2 | the Schedule | Sch
2 | the Schedule | Sch
3(3) | (2) | 3(2)
9(5) | (2) | 9(2)
20(3) | (2) | 20(2)
21 | 48 | 48
32(1)(a) | the Schedule | Sch
32(1)(b) | the Schedule | Sch
32(2) | (1) | 32(1)
32(3) | (1) | 32(1)
33(2) | (1) | 33(1)
33(3) | (1) | 33(1)
34(1) | 33 | 33
34(4) | 33 | 33
35 | 33 | 33
36 | 33 | 33
41(2)(c) | (1) | 41(1)
41(3) | (2)(c) | 41(2)(c)
43(1)(c) | 41 | 41
43(2) | (1)(a) | 43(1)(a)
44(2) | (1) | 44(1)
45(3) | (2) | 45(2)
45(5) | (2) | 45(2)
45A(3) | (2) | 45A(2)
45A(5) | (2) | 45A(2)
47(1) | (3) | 47(3)
47(2) | (1) | 47(1)
47(3) | (1) | 47(1)
47(4) | (1) | 47(1)
48(1) | (4) | 48(4)
49(2) | (1) | 49(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Public Sector (Governance) Act 2018. -/
noncomputable def toPublicSectorGovernanceAct : Tree Ref := refs% "
7A(3)(b) | 23 | 23
13 | 5 | 5"

theorem toPublicSectorGovernanceAct_checked : Checked provisions PublicSectorGovernanceAct.provisions toPublicSectorGovernanceAct .nil :=
  checked PublicSectorGovernanceAct.sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
27 | 33A | 33A"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
45(4)(a) | 5 | Chap5
45(4)(a) | 5A | Chap5A
45A(4)(a) | 5 | Chap5
45A(4)(a) | 5A | Chap5A"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
45(6) | 2(1) | 2(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
32(1)(b) | 3 | notHeld"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨272, 44, 0, 1, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toPublicSectorGovernanceAct.size + toInterpretationAct.size + toPenalCode.size + toLimitedLiabilityPartnershipsAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toPublicSectorGovernanceAct_checked
#print axioms toInterpretationAct_checked
#print axioms toPenalCode_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked

end Law.WorkforceSingaporeAgencyAct
