import Law
import Tables.MisrepresentationAct
import Tables.UnfairContractTermsAct
/-! Misrepresentation Act 1967. 2020 Revised Edition. 8 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.MisrepresentationAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
1(b) | (a) | 1(a)
1(b) | (b) | 1(b)
2(3) | (2) | 2(2)
2(3) | (1) | 2(1)
2(3) | (2) | 2(2)
2(3) | (1) | 2(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Unfair Contract Terms Act 1977. -/
noncomputable def toUnfairContractTermsAct : Tree Ref := refs% "
3(b) | 11(1) | 11(1)"

theorem toUnfairContractTermsAct_checked : Checked provisions UnfairContractTermsAct.provisions toUnfairContractTermsAct .nil :=
  checked UnfairContractTermsAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
4 | 5 | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨12, 7, 0, 1, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toUnfairContractTermsAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toUnfairContractTermsAct_checked

end Law.MisrepresentationAct
