import Law
import Tables.EvidenceCivilProceedingsInOtherJurisdictionsAct
import Tables.SupremeCourtOfJudicatureAct
/-! Evidence (Civil Proceedings in Other Jurisdictions) Act 1979. 2020 Revised Edition. 16 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.EvidenceCivilProceedingsInOtherJurisdictionsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2 | 3 | 3
4(1) | 3 | 3
4(2) | (1) | 4(1)
4(2)(f) | (e) | 4(2)(e)
5(1) | 4 | 4
5(1)(b) | (2) | 5(2)
5(2) | (1)(b) | 5(1)(b)
5(2)(b) | (a) | 5(2)(a)
5(2)(b) | (b) | 5(2)(b)
5(3) | (1) | 5(1)
5(3) | 4 | 4
5(4) | (2) | 5(2)
6(a) | 3 | 3
6(b) | 4 | 4
6(c) | 5(2) | 5(2)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Supreme Court of Judicature Act 1969. -/
noncomputable def toSupremeCourtOfJudicatureAct : Tree Ref := refs% "
6 | 80 | 80"

theorem toSupremeCourtOfJudicatureAct_checked : Checked provisions SupremeCourtOfJudicatureAct.provisions toSupremeCourtOfJudicatureAct .nil :=
  checked SupremeCourtOfJudicatureAct.sorted (by decide +kernel)

def counts : Counts := ⟨32, 16, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toSupremeCourtOfJudicatureAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toSupremeCourtOfJudicatureAct_checked

end Law.EvidenceCivilProceedingsInOtherJurisdictionsAct
