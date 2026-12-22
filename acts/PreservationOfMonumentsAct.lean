import Law
import Tables.PreservationOfMonumentsAct
import Tables.PropertyTaxAct
import Tables.NationalHeritageBoardAct
import Tables.LandTitlesAct
import Tables.RegistrationOfDeedsAct
import Tables.LimitedLiabilityPartnershipsAct
/-! Preservation of Monuments Act 2009. 2020 Revised Edition. 99 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.PreservationOfMonumentsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2 | 8 | 8
2 | 18 | 18
2 | 16 | 16
2(c) | (a) | 2(a)
2(c) | 9 | 9
2(c) | 11(3) | 11(3)
2(b) | 13 | 13
2(b) | 11 | 11
2(b) | 11(7)(a) | 11(7)(a)
2(c) | (b) | 2(b)
2(c) | (c) | 2(c)
11(1) | (7) | 11(7)
11(4)(c) | (6) | 11(6)
11(4)(c) | 12 | 12
11(6) | (7) | 11(7)
11(7)(c) | (b) | 11(7)(b)
11(7A)(b) | (7)(b) | 11(7)(b)
11(9) | (8) | 11(8)
11(9) | (1) | 11(1)
11(11) | (10) | 11(10)
13(4) | (3) | 13(3)
13(5) | (6) | 13(6)
13(5) | (3) | 13(3)
13(7) | (6) | 13(6)
14(b) | (a) | 14(a)
15(2) | (1) | 15(1)
15(2) | (1A) | 15(1A)
15(3) | (1) | 15(1)
15(3) | (1A) | 15(1A)
15(4)(a) | (1) | 15(1)
15(4)(a) | (1A) | 15(1A)
15(4)(b) | (2) | 15(2)
15(5) | (6) | 15(6)
15(5) | (4) | 15(4)
15(5) | (4) | 15(4)
15(6) | (4) | 15(4)
15(6) | 29(5) | 29(5)
15(6) | (5) | 15(5)
15(6) | 29 | 29
15(8) | (4) | 15(4)
15(9) | (5)(b) | 15(5)(b)
15(10)(a) | (2) | 15(2)
16(1) | 15(1) | 15(1)
16(1) | (1A) | 15(1A)
17(2) | (1) | 17(1)
18(a) | 15(1) | 15(1)
18(a) | (1A) | 15(1A)
19(2) | (1) | 19(1)
19(3) | (2) | 19(2)
19(4) | (5) | 19(5)
19(4) | (2) | 19(2)
20(1) | 19(5) | 19(5)
20(1)(c) | (b) | 20(1)(b)
20(2) | (1)(a) | 20(1)(a)
21(2) | (1) | 21(1)
22(2) | (1) | 22(1)
22(3) | (2)(b) | 22(2)(b)
22A | 4 | Part4
24(2) | (1) | 24(1)
26(2) | 24 | 24
27(1A) | (1)(a) | 27(1)(a)
27(1A) | (b) | 27(1)(b)
27(1A) | (c) | 27(1)(c)
27(1B) | (1)(a) | 27(1)(a)
27(1B) | (b) | 27(1)(b)
27(1B) | (c) | 27(1)(c)
27(1B) | (d) | 27(1)(d)
27(2A)(a) | 13(7) | 13(7)
27(2A)(a) | 15(4) | 15(4)
27(2A)(a) | 20(1)(a) | 20(1)(a)
27(2A)(a) | 22(1) | 22(1)
27(2A)(b) | (1) | 27(1)
27(2A)(b) | (1)(a) | 27(1)(a)
27(2A)(b) | (b) | 27(1)(b)
27(2A)(b) | (c) | 27(1)(c)
27(2A)(b) | (d) | 27(1)(d)
27(2B) | (1) | 27(1)
27(2B) | (2A) | 27(2A)
27(2C) | (1) | 27(1)
27(2C) | (2A) | 27(2A)
27(2C) | (1) | 27(1)
27(2C) | (2A) | 27(2A)
27(2D) | (2B) | 27(2B)
27(2D) | (2C) | 27(2C)
27(3)(b) | (2) | 27(2)
29(2) | (1) | 29(1)
34(2) | (1) | 34(1)
35(2) | (1) | 35(1)
35(3)(c) | 31 | 31
36(1)(a) | 11 | 11"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Property Tax Act 1960. -/
noncomputable def toPropertyTaxAct : Tree Ref := refs% "
2(a) | 10 | 10"

theorem toPropertyTaxAct_checked : Checked provisions PropertyTaxAct.provisions toPropertyTaxAct .nil :=
  checked PropertyTaxAct.sorted (by decide +kernel)

/-- To National Heritage Board Act 1993. -/
noncomputable def toNationalHeritageBoardAct : Tree Ref := refs% "
4 | 6 | 6
5 | 7 | 7
7 | 8 | 8"

theorem toNationalHeritageBoardAct_checked : Checked provisions NationalHeritageBoardAct.provisions toNationalHeritageBoardAct .nil :=
  checked NationalHeritageBoardAct.sorted (by decide +kernel)

/-- To Land Titles Act 1993. -/
noncomputable def toLandTitlesAct : Tree Ref := refs% "
11(8)(a) | 142 | 142
11(9)(a) | 142 | 142"

theorem toLandTitlesAct_checked : Checked provisions LandTitlesAct.provisions toLandTitlesAct .nil :=
  checked LandTitlesAct.sorted (by decide +kernel)

/-- To Registration of Deeds Act 1988. -/
noncomputable def toRegistrationOfDeedsAct : Tree Ref := refs% "
11(9)(b) | 5 | 5"

theorem toRegistrationOfDeedsAct_checked : Checked provisions RegistrationOfDeedsAct.provisions toRegistrationOfDeedsAct .nil :=
  checked RegistrationOfDeedsAct.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
29(5) | 4(1) | 4(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
36(1)(a) | 8 | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨308, 98, 0, 1, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toPropertyTaxAct.size + toNationalHeritageBoardAct.size + toLandTitlesAct.size + toRegistrationOfDeedsAct.size + toLimitedLiabilityPartnershipsAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toPropertyTaxAct_checked
#print axioms toNationalHeritageBoardAct_checked
#print axioms toLandTitlesAct_checked
#print axioms toRegistrationOfDeedsAct_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked

end Law.PreservationOfMonumentsAct
