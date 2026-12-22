import Law
import Tables.NationalRegistryOfDiseasesAct
import Tables.LimitedLiabilityPartnershipsAct
/-! National Registry of Diseases Act 2007. 2020 Revised Edition. 57 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.NationalRegistryOfDiseasesAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 2 | 2
Sch | 22 | 22
2 | 3(3) | 3(3)
2(b) | 13 | 13
2(b) | 5 | 5
2(b) | 3 | 3
2(b) | 4 | 4
2(b) | 3 | 3
2(b) | 23 | 23
2(b) | the Schedule | Sch
2(b) | 11 | 11
2(b) | 12 | 12
2(b) | (a) | 2(a)
5(2) | (1) | 5(1)
6(2)(a) | (1) | 6(1)
6(2)(b) | (1) | 6(1)
6(3) | (1) | 6(1)
7(1) | 6 | 6
7(2) | (1) | 7(1)
7(4) | (1) | 7(1)
8(3) | (2) | 8(2)
9(2) | (1) | 9(1)
10(2) | (1) | 10(1)
10(2) | (3) | 10(3)
10(3) | (1) | 10(1)
10(4) | (1) | 10(1)
10(5) | (4) | 10(4)
10(6) | (1) | 10(1)
10(7) | (4) | 10(4)
10(7) | (5) | 10(5)
12(3) | (2) | 12(2)
12(4) | (2) | 12(2)
12(5) | (1) | 12(1)
12(6) | (2) | 12(2)
12(6) | (3) | 12(3)
12(6) | (4) | 12(4)
12(6) | (2) | 12(2)
14(1)(b) | (a) | 14(1)(a)
14(2) | (1)(a) | 14(1)(a)
15(2) | (1)(a) | 15(1)(a)
15(4) | (1)(b) | 15(1)(b)
16(2) | (1) | 16(1)
17(2) | 6 | 6
20(2) | (1) | 20(1)
21(2) | (1) | 21(1)
22 | the Schedule | Sch
23(2) | (1) | 23(1)
23(2)(a) | 9 | 9
23(2)(b) | 10 | 10
23(2)(c) | 12 | 12
23(2)(g) | 20 | 20
24(1)(b) | 17(2) | 17(2)
24(1)(b) | 6 | 6
24(2) | (1) | 24(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
16(5) | 2(1) | 2(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
Sch:4 | Regulations 2011 | subsidiary
Sch:5 | Regulations 2012 | subsidiary"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨175, 55, 0, 2, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toLimitedLiabilityPartnershipsAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked

end Law.NationalRegistryOfDiseasesAct
