import Law
import Tables.ReciprocalEnforcementOfForeignJudgmentsAct
import Tables.FamilyJusticeAct
import Tables.SupremeCourtOfJudicatureAct
/-! Reciprocal Enforcement of Foreign Judgments Act 1959. 2020 Revised Edition. 41 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.ReciprocalEnforcementOfForeignJudgmentsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(1)(b) | 1 | Part1
2(3) | (a) | 2(1)(a)
2(3) | (1) | 2(1)
3(1)(c) | (2) | 3(2)
3(3)(a) | (1) | 3(1)
3(3)(b) | (2) | 3(2)
4(2) | (1) | 4(1)
4(6) | (5) | 4(5)
4(11) | (4)(b) | 4(4)(b)
5(1)(a)(i) | 3 | 3
5(1)(a)(i) | 4 | 4
5(2) | (1)(c) | 5(1)(c)
5(3) | (4) | 5(4)
5(3)(c) | (a) | 5(3)(a)
5(3)(c) | (b) | 5(3)(b)
5(4) | (3) | 5(3)
5(4)(b) | (3)(a)(i) | 5(3)(a)(i)
5(4)(b) | (ii) | 5(3)(a)(ii)
5(4)(b) | (iii) | 5(3)(a)(iii)
5(4)(b) | (c) | 5(3)(c)
5(5) | 8(1)(c) | 8(1)(c)
6(2) | (1) | 6(1)
7(2) | (1) | 7(1)
7(3) | (2) | 7(2)
7(3) | 3 | 3
8(2) | 3 | 3
9 | 3 | 3
9 | 1 | Part1
10 | 3 | 3
10 | 1 | Part1
10 | 1 | Part1
10(b) | 1 | Part1
10(c) | 1 | Part1
10(c) | 1 | Part1
11(1) | 1 | Part1
11(2)(b) | (a) | 11(2)(a)
13(1)(b) | 1 | Part1
13(2) | (1) | 13(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Family Justice Act 2014. -/
noncomputable def toFamilyJusticeAct : Tree Ref := refs% "
2(1) | 46 | 46
8(1) | 46 | 46"

theorem toFamilyJusticeAct_checked : Checked provisions FamilyJusticeAct.provisions toFamilyJusticeAct .nil :=
  checked FamilyJusticeAct.sorted (by decide +kernel)

/-- To Supreme Court of Judicature Act 1969. -/
noncomputable def toSupremeCourtOfJudicatureAct : Tree Ref := refs% "
8(1) | 80 | 80"

theorem toSupremeCourtOfJudicatureAct_checked : Checked provisions SupremeCourtOfJudicatureAct.provisions toSupremeCourtOfJudicatureAct .nil :=
  checked SupremeCourtOfJudicatureAct.sorted (by decide +kernel)

def counts : Counts := ⟨138, 41, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toFamilyJusticeAct.size + toSupremeCourtOfJudicatureAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toFamilyJusticeAct_checked
#print axioms toSupremeCourtOfJudicatureAct_checked

end Law.ReciprocalEnforcementOfForeignJudgmentsAct
