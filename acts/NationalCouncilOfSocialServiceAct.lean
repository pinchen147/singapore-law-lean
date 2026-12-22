import Law
import Tables.NationalCouncilOfSocialServiceAct
import Tables.RegistrationOfDeedsAct
import Tables.PublicSectorGovernanceAct
import Tables.InterpretationAct
/-! National Council of Social Service Act 1992. 2020 Revised Edition. 33 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.NationalCouncilOfSocialServiceAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2 | 5(1) | 5(1)
2 | 22(1) | 22(1)
2 | 13(1) | 13(1)
2 | 3 | 3
2 | 15 | 15
2 | 12(1) | 12(1)
2 | 24(1) | 24(1)
4(4) | (2) | 4(2)
5(1)(g) | 15(1)(a) | 15(1)(a)
5(1)(h) | 15(1)(b) | 15(1)(b)
5(2) | (1)(b)(ii) | 5(1)(b)(ii)
5(3) | (1)(b)(i) | 5(1)(b)(i)
5(3) | (1)(b)(i) | 5(1)(b)(i)
5(5) | (1)(f) | 5(1)(f)
5(6) | (1)(g) | 5(1)(g)
5(6) | (1)(g) | 5(1)(g)
5(6) | (h) | 5(1)(h)
5(7) | (1)(b)(ii) | 5(1)(b)(ii)
6(1) | 5(1)(b)(i) | 5(1)(b)(i)
6(1) | (g) | 5(1)(g)
6(1) | (h) | 5(1)(h)
9(2) | (1) | 9(1)
13(6) | (2) | 13(2)
17(2) | (1) | 17(1)
17(3) | (1) | 17(1)
19 | 5(1)(h) | 5(1)(h)
37(2) | (1) | 37(1)
37(2)(i) | 14 | 14
37(2)(i) | 11(1)(h) | 11(1)(h)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Registration of Deeds Act 1988. -/
noncomputable def toRegistrationOfDeedsAct : Tree Ref := refs% "
4(4) | 11 | 11"

theorem toRegistrationOfDeedsAct_checked : Checked provisions RegistrationOfDeedsAct.provisions toRegistrationOfDeedsAct .nil :=
  checked RegistrationOfDeedsAct.sorted (by decide +kernel)

/-- To Public Sector (Governance) Act 2018. -/
noncomputable def toPublicSectorGovernanceAct : Tree Ref := refs% "
7 | 1 | Part4Div1
7 | 4 | Part4"

theorem toPublicSectorGovernanceAct_checked : Checked provisions PublicSectorGovernanceAct.provisions toPublicSectorGovernanceAct .nil :=
  checked PublicSectorGovernanceAct.sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
11(1)(b) | 33A | 33A"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

def counts : Counts := ⟨153, 33, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toRegistrationOfDeedsAct.size + toPublicSectorGovernanceAct.size + toInterpretationAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toRegistrationOfDeedsAct_checked
#print axioms toPublicSectorGovernanceAct_checked
#print axioms toInterpretationAct_checked

end Law.NationalCouncilOfSocialServiceAct
