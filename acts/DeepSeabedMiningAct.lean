import Law
import Tables.DeepSeabedMiningAct
import Tables.InternationalArbitrationAct
import Tables.LimitedLiabilityPartnershipsAct
import Tables.SupremeCourtOfJudicatureAct
/-! Deep Seabed Mining Act 2015. 2020 Revised Edition. 45 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.DeepSeabedMiningAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2 | 6 | 6
4(1) | 5 | 5
4(2) | (1) | 4(1)
5(2)(a)(i) | (1) | 5(1)
5(2)(b)(i) | (a)(i) | 5(2)(a)(i)
5(2)(b)(ii) | (a)(ii) | 5(2)(a)(ii)
10(2) | (1) | 10(1)
11(2) | (1) | 11(1)
11(3) | (1) | 11(1)
11(4) | (1) | 11(1)
12(2)(a) | 7 | 7
15(2) | (1) | 15(1)
15(3) | (2) | 15(2)
15(4) | (2) | 15(2)
15(5) | (4) | 15(4)
16(1)(b) | 12 | 12
16(1)(c) | 13 | 13
16(1)(d) | 15(4) | 15(4)
16(3)(c) | (1) | 16(1)
16(4) | (3) | 16(3)
16(5) | (3) | 16(3)
16(6) | (7) | 16(7)
16(6) | (3) | 16(3)
16(7) | (6) | 16(6)
16(7) | (3) | 16(3)
18(2)(a) | (1) | 18(1)
18(2)(b) | 19 | 19
21(2) | (1) | 21(1)
23 | 17 | 17
23 | 3 | Part3
24(1) | (3) | 24(3)
24(2) | (1) | 24(1)
24(3) | 23 | 23
25 | 7(3)(b) | 7(3)(b)
25 | 6 | 6"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To International Arbitration Act 1994. -/
noncomputable def toInternationalArbitrationAct : Tree Ref := refs% "
20 | 3 | Part3"

theorem toInternationalArbitrationAct_checked : Checked provisions InternationalArbitrationAct.provisions toInternationalArbitrationAct .nil :=
  checked InternationalArbitrationAct.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
21(5) | 2(1) | 2(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

/-- To Supreme Court of Judicature Act 1969. -/
noncomputable def toSupremeCourtOfJudicatureAct : Tree Ref := refs% "
23 | 80(3) | 80(3)
23 | 80 | 80"

theorem toSupremeCourtOfJudicatureAct_checked : Checked provisions SupremeCourtOfJudicatureAct.provisions toSupremeCourtOfJudicatureAct .nil :=
  checked SupremeCourtOfJudicatureAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
2 | XI | treaty
2 | 153 | treaty
2 | 3 | treaty
7(3)(a) | 4 | treaty
17(1) | 22 | treaty
20 | 188(2)(a) | treaty"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨179, 39, 0, 6, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toInternationalArbitrationAct.size + toLimitedLiabilityPartnershipsAct.size + toSupremeCourtOfJudicatureAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toInternationalArbitrationAct_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked
#print axioms toSupremeCourtOfJudicatureAct_checked

end Law.DeepSeabedMiningAct
