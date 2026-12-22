import Law
import Tables.BuildingAndConstructionAuthorityAct
import Tables.PublicSectorGovernanceAct
import Tables.InterpretationAct
import Tables.ImmigrationAct
import Tables.LimitedLiabilityPartnershipsAct
/-! Building and Construction Authority Act 1999. 2020 Revised Edition. 127 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.BuildingAndConstructionAuthorityAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2 | 3 | 3
8(2) | (1) | 8(1)
15(3) | (2) | 15(2)
20(2) | (1) | 20(1)
20(3) | (1) | 20(1)
21(2) | (1) | 21(1)
22(1) | 21 | 21
22(4) | 21 | 21
23 | 21 | 21
24 | 21 | 21
27 | 39 | 39
27(b) | 34 | 34
27(b) | 36 | 36
27(b) | 31 | 31
27(c) | 35 | 35
27(d) | (a) | 27(a)
27(d) | (b) | 27(b)
27(d) | (c) | 27(c)
28(2) | (1) | 28(1)
29(2) | (1) | 29(1)
29(3) | (2) | 29(2)
29(4) | (3) | 29(3)
30(3) | (1) | 30(1)
30(3) | (2) | 30(2)
30(3) | 2 | Part7Div2
31(3) | (1) | 31(1)
31(3) | 40(7)(c) | 40(7)(c)
33(3) | (2)(b) | 33(2)(b)
33(3)(b) | (a) | 33(3)(a)
34(3) | (2)(a) | 34(2)(a)
34(4) | (1) | 34(1)
34(4) | (2)(a) | 34(2)(a)
34(5) | (4) | 34(4)
34(5) | 40 | 40
35(3) | (1) | 35(1)
36(2) | (3) | 36(3)
36(2) | 38 | 38
36(3) | (2) | 36(2)
36(3) | (2) | 36(2)
36(5) | (4) | 36(4)
36(7) | (4) | 36(4)
36(7) | (6) | 36(6)
37(4) | (3) | 37(3)
38(3)(b) | (4) | 38(4)
38(3)(b) | (5) | 38(5)
38(4) | 36(4) | 36(4)
38(4) | (3)(b) | 38(3)(b)
38(5) | 36(6) | 36(6)
38(5) | (3)(b) | 38(3)(b)
38(5) | (4)(a) | 38(4)(a)
38(5) | (b) | 38(4)(b)
38(5)(b) | (a) | 38(5)(a)
38(6) | (4) | 38(4)
38(6) | (5) | 38(5)
38(7) | (4)(b) | 38(4)(b)
38(8) | (4)(b) | 38(4)(b)
39(2) | (1) | 39(1)
39(3) | (1) | 39(1)
39(4) | (3) | 39(3)
39(5) | (6) | 39(6)
39(5)(a) | (1) | 39(1)
39(6) | (5) | 39(5)
39(7) | (5) | 39(5)
40(1) | (3) | 40(3)
40(1)(a) | 33 | 33
40(1)(e) | 38(4) | 38(4)
40(1)(e) | (5) | 38(5)
40(1)(g) | (2)(b) | 40(2)(b)
40(1)(g) | (d) | 40(2)(d)
40(3) | (1) | 40(1)
40(3) | (2) | 40(2)
40(4) | (1) | 40(1)
40(4) | (2) | 40(2)
40(5) | (6) | 40(6)
40(5) | (1) | 40(1)
40(5) | (2) | 40(2)
40(6) | 42 | 42
40(6) | (2)(b) | 40(2)(b)
40(8) | (7)(b) | 40(7)(b)
41(1)(c) | 40 | 40
41(1)(d) | 37(1)(c) | 37(1)(c)
41(2) | (1) | 41(1)
42(3)(a) | 40 | 40
42(3)(b) | 41(1) | 41(1)
42(3)(b) | (3) | 41(3)
43(1) | (12) | 43(12)
43(1)(c) | (a) | 43(1)(a)
43(1)(c) | (b) | 43(1)(b)
43(2) | (1)(a) | 43(1)(a)
43(2) | (b) | 43(1)(b)
43(2)(b) | (a) | 43(2)(a)
43(3)(a) | (1)(c) | 43(1)(c)
43(3)(a) | (1)(g) | 43(1)(g)
43(4) | (1)(d) | 43(1)(d)
43(4)(c) | (b) | 43(4)(b)
43(5)(a) | (1)(d) | 43(1)(d)
43(5)(b) | (4)(d) | 43(4)(d)
43(5)(c) | (4)(d) | 43(4)(d)
43(6) | (1)(e) | 43(1)(e)
43(6)(a) | (1)(f) | 43(1)(f)
43(7) | (1)(f) | 43(1)(f)
43(8) | (1)(e) | 43(1)(e)
43(9) | (1)(e) | 43(1)(e)
43(10)(a) | (1)(g) | 43(1)(g)
43(10)(b) | (3) | 43(3)
43(11) | (1)(c) | 43(1)(c)
43(11) | (g) | 43(1)(g)
44(2) | (1) | 44(1)
44(3) | (1) | 44(1)
44(5) | 43(4)(b) | 43(4)(b)
44(8) | (7) | 44(7)
46(2) | (1) | 46(1)
47(1)(h) | 39 | 39
49(3) | (2) | 49(2)
50(1) | 7 | Part7
50(2) | 7 | Part7
50(3) | 7 | Part7
50(4)(b) | 7 | Part7
51(2) | (1) | 51(1)
54(1) | (3) | 54(3)
54(2)(a) | (1) | 54(1)
54(2)(b) | (1) | 54(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Public Sector (Governance) Act 2018. -/
noncomputable def toPublicSectorGovernanceAct : Tree Ref := refs% "
8(3) | 5 | 5"

theorem toPublicSectorGovernanceAct_checked : Checked provisions PublicSectorGovernanceAct.provisions toPublicSectorGovernanceAct .nil :=
  checked PublicSectorGovernanceAct.sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
19(3) | 33A | 33A"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

/-- To Immigration Act 1959. -/
noncomputable def toImmigrationAct : Tree Ref := refs% "
27(b) | 3 | 3"

theorem toImmigrationAct_checked : Checked provisions ImmigrationAct.provisions toImmigrationAct .nil :=
  checked ImmigrationAct.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
51(5) | 2(1) | 2(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
2 | 3 | notHeld"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨482, 126, 0, 1, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toPublicSectorGovernanceAct.size + toInterpretationAct.size + toImmigrationAct.size + toLimitedLiabilityPartnershipsAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toPublicSectorGovernanceAct_checked
#print axioms toInterpretationAct_checked
#print axioms toImmigrationAct_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked

end Law.BuildingAndConstructionAuthorityAct
