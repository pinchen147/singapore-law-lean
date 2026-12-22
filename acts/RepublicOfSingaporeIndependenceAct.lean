import Law
import Tables.RepublicOfSingaporeIndependenceAct
/-! Republic of Singapore Independence Act 1965. 2020 Revised Edition. 48 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.RepublicOfSingaporeIndependenceAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
6(1) | (3) | 6(3)
6(2) | (1) | 6(1)
6(3) | Third | Sch3
6(3) | Fourth | Sch4
6(3) | Fifth | Sch5
6(3) | Seventh | Sch7
6(3) | Eighth | Sch8
6(3) | Ninth | Sch9
6(3) | Tenth | Sch10
6(3) | Eleventh | Sch11
6(3) | Thirteenth | Sch13
6(4) | 3 | 3
6(4) | 4 | 4
6(4) | 5 | 5
6(4) | (1) | 6(1)
8(2) | (1) | 8(1)
10(3) | (2) | 10(2)
13(2) | (1) | 13(1)
13(4) | (3) | 13(3)
13(5) | (2)(d) | 13(2)(d)
13(5) | (2)(i) | 13(2)(i)
13(6) | (3) | 13(3)"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def ownMissing : Tree Ref := refs% "
6(3) | Third | Sch3 | misread by the checker
6(3) | Fourth | Sch4 | misread by the checker
6(3) | Fifth | Sch5 | misread by the checker
6(3) | Seventh | Sch7 | misread by the checker
6(3) | Eighth | Sch8 | misread by the checker
6(3) | Ninth | Sch9 | misread by the checker
6(3) | Tenth | Sch10 | misread by the checker
6(3) | Eleventh | Sch11 | misread by the checker
6(3) | Thirteenth | Sch13 | misread by the checker"

theorem own_checked : Checked provisions provisions own ownMissing :=
  checked sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
6(3) | 13 | foreignLaw
6(3) | 14 | foreignLaw
6(3) | 18 | foreignLaw
6(3) | 19A | foreignLaw
6(3) | 22 | foreignLaw
6(3) | 28 | treaty
6(3) | 28A | treaty
6(3) | 30 | treaty
6(3) | 30A | treaty
6(3) | 30B | treaty
6(3) | IV | otherDocument
6(3) | V | otherDocument
6(3) | VI | otherDocument
6(3) | VII | otherDocument
6(3) | VIII | otherDocument
6(3) | 133 | treaty
6(3) | 134 | treaty
6(3) | 139 | treaty
6(3) | 141 | treaty
6(3) | 143 | treaty
6(3) | 146A | treaty
6(3) | 148 | treaty
6(3) | XII | otherDocument
6(3) | XIII | otherDocument
6(3) | XIV | otherDocument"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

/-- Not settled by the words as printed, so not looked up. -/
noncomputable def unclear : Tree Aside := aside% "
6(3) | I | quotedText"

theorem unclear_placed : Placed provisions unclear := placed (by decide +kernel)

def counts : Counts := ⟨65, 22, 9, 25, 1⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, ownMissing.size, outside.size, unclear.size⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.RepublicOfSingaporeIndependenceAct
