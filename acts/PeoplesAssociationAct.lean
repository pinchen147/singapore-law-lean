import Law
import Tables.PeoplesAssociationAct
import Tables.PublicSectorGovernanceAct
import Tables.InterpretationAct
/-! People’s Association Act 1960. 2020 Revised Edition. 40 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.PeoplesAssociationAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 4(1) | 4(1)
Sch | (5) | 4(5)
4(1)(d) | the Schedule | Sch
4(2) | (1)(b) | 4(1)(b)
4(2) | (c) | 4(1)(c)
4(2) | (d) | 4(1)(d)
4(3) | (1)(b) | 4(1)(b)
4(3) | (c) | 4(1)(c)
4(3) | (d) | 4(1)(d)
4(4) | (1)(c) | 4(1)(c)
4(5)(b) | the Schedule | Sch
4(6) | (1)(b) | 4(1)(b)
4(6) | (c) | 4(1)(c)
4(6) | (d) | 4(1)(d)
4(6) | (2) | 4(2)
4(6)(a) | (1)(b) | 4(1)(b)
4(6)(a) | (c) | 4(1)(c)
4(6)(b) | (1)(d) | 4(1)(d)
4(7) | (6)(a) | 4(6)(a)
5(1)(a) | 4(1)(a) | 4(1)(a)
5(1)(a) | (b) | 4(1)(b)
5(1)(a) | (c) | 4(1)(c)
5(1)(b) | 4(1)(d) | 4(1)(d)
5(3) | (1)(b) | 5(1)(b)
5(4) | (1)(b) | 5(1)(b)
5(4) | 4(2) | 4(2)
5(4) | 4(3) | 4(3)
6(4) | (3) | 6(3)
7(2) | (1) | 7(1)
7(2) | 9(b) | 9(b)
8(e) | (a) | 8(a)
8(e) | (d) | 8(d)
9 | 8 | 8
9(j) | 8(b) | 8(b)
9(j) | 8 | 8
11(2) | (1) | 11(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Public Sector (Governance) Act 2018. -/
noncomputable def toPublicSectorGovernanceAct : Tree Ref := refs% "
5A | 5 | 5
7(1) | 1 | Part4Div1
7(1) | 4 | Part4"

theorem toPublicSectorGovernanceAct_checked : Checked provisions PublicSectorGovernanceAct.provisions toPublicSectorGovernanceAct .nil :=
  checked PublicSectorGovernanceAct.sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
13(4) | 33A | 33A"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

def counts : Counts := ⟨107, 40, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toPublicSectorGovernanceAct.size + toInterpretationAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toPublicSectorGovernanceAct_checked
#print axioms toInterpretationAct_checked

end Law.PeoplesAssociationAct
