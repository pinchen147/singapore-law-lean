import Law
import Tables.MediationAct
import Tables.ArbitrationAct
import Tables.InternationalArbitrationAct
import Tables.SupremeCourtOfJudicatureAct
import Tables.FamilyJusticeAct
/-! Mediation Act 2017. 2020 Revised Edition. 49 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.MediationAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(1) | 7 | 7
2(1) | 7 | 7
2(1) | 4 | 4
3(2) | (1) | 3(1)
3(3) | (2) | 3(2)
6(1) | (2) | 6(2)
6(1) | (3) | 6(3)
6(1) | (4) | 6(4)
6(1) | (5) | 6(5)
6(2)(b) | (4) | 6(4)
6(2)(c) | (5) | 6(5)
6(2)(c) | (a) | 6(2)(a)
6(2)(c) | (b) | 6(2)(b)
6(3) | (2)(a) | 6(2)(a)
6(3)(a) | (2)(a) | 6(2)(a)
6(4) | (2)(b) | 6(2)(b)
6(5)(a) | (2)(c) | 6(2)(c)
6(5)(b) | (2)(c) | 6(2)(c)
6(6) | (4) | 6(4)
6(6) | (5) | 6(5)
8(3) | (2) | 8(2)
9(1) | (2) | 9(2)
9(1) | (3) | 9(3)
9(3) | (2) | 9(2)
9(3) | 11 | 11
10 | 11 | 11
11(1) | 9(3) | 9(3)
11(1) | 10 | 10
11(2) | (1) | 11(1)
11(2)(a) | 9(2) | 9(2)
12(3) | (4) | 12(4)
12(6)(a) | 14 | 14
14(1)(a) | 12 | 12
15(2) | (1) | 15(1)
15(2) | 13 | 13
15(2) | 14 | 14
16(1) | (2) | 16(2)
16(3) | (1) | 16(1)
16(3) | (2) | 16(2)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Arbitration Act 2001. -/
noncomputable def toArbitrationAct : Tree Ref := refs% "
9(2)(f) | 63(1) | 63(1)
9(2)(f) | 63(2) | 63(2)
9(2)(f) | (3) | 63(3)"

theorem toArbitrationAct_checked : Checked provisions ArbitrationAct.provisions toArbitrationAct .nil :=
  checked ArbitrationAct.sorted (by decide +kernel)

/-- To International Arbitration Act 1994. -/
noncomputable def toInternationalArbitrationAct : Tree Ref := refs% "
9(2)(f) | 17(1) | 17(1)
9(2)(f) | 17(2) | 17(2)
9(2)(f) | (3) | 17(3)"

theorem toInternationalArbitrationAct_checked : Checked provisions InternationalArbitrationAct.provisions toInternationalArbitrationAct .nil :=
  checked InternationalArbitrationAct.sorted (by decide +kernel)

/-- To Supreme Court of Judicature Act 1969. -/
noncomputable def toSupremeCourtOfJudicatureAct : Tree Ref := refs% "
13(1) | 80(3) | 80(3)"

theorem toSupremeCourtOfJudicatureAct_checked : Checked provisions SupremeCourtOfJudicatureAct.provisions toSupremeCourtOfJudicatureAct .nil :=
  checked SupremeCourtOfJudicatureAct.sorted (by decide +kernel)

/-- To Family Justice Act 2014. -/
noncomputable def toFamilyJusticeAct : Tree Ref := refs% "
14(1) | 46(1) | 46(1)"

theorem toFamilyJusticeAct_checked : Checked provisions FamilyJusticeAct.provisions toFamilyJusticeAct .nil :=
  checked FamilyJusticeAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
6(3)(a) | 2(1) | treaty
6(3)(b) | 5 | treaty"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨122, 47, 0, 2, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toArbitrationAct.size + toInternationalArbitrationAct.size + toSupremeCourtOfJudicatureAct.size + toFamilyJusticeAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toArbitrationAct_checked
#print axioms toInternationalArbitrationAct_checked
#print axioms toSupremeCourtOfJudicatureAct_checked
#print axioms toFamilyJusticeAct_checked

end Law.MediationAct
