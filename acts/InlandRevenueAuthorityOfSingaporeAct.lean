import Law
import Tables.InlandRevenueAuthorityOfSingaporeAct
import Tables.CasinoControlAct
import Tables.PublicSectorGovernanceAct
import Tables.InterpretationAct
/-! Inland Revenue Authority of Singapore Act 1992. 2020 Revised Edition. 26 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.InlandRevenueAuthorityOfSingaporeAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 5(2) | 5(2)
Sch1:1(3) | (2) | Sch1:1(2)
Sch3 | 26(1) | 26(1)
Sch3 | 30 | 30
Sch4 | 26(2) | 26(2)
Sch4 | 30 | 30
2 | 3 | 3
5(2) | First | Sch1
7(2) | (1) | 7(1)
18(2) | (1) | 18(1)
19(2) | (1) | 19(1)
20(1) | 19 | 19
20(3) | 19 | 19
20(5) | 19 | 19
21 | 19 | 19
22 | 19 | 19
26(1) | Third | Sch3
26(2) | Fourth | Sch4
27(2) | (1) | 27(1)
30 | Third | Sch3
30 | Fourth | Sch4
31(2) | (1) | 31(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Casino Control Act 2006. -/
noncomputable def toCasinoControlAct : Tree Ref := refs% "
Sch3:3 | 9 | Part9
Sch4:1 | 9 | Part9"

theorem toCasinoControlAct_checked : Checked provisions CasinoControlAct.provisions toCasinoControlAct .nil :=
  checked CasinoControlAct.sorted (by decide +kernel)

/-- To Public Sector (Governance) Act 2018. -/
noncomputable def toPublicSectorGovernanceAct : Tree Ref := refs% "
7A | 5 | 5"

theorem toPublicSectorGovernanceAct_checked : Checked provisions PublicSectorGovernanceAct.provisions toPublicSectorGovernanceAct .nil :=
  checked PublicSectorGovernanceAct.sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
16 | 33A | 33A"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

def counts : Counts := ⟨161, 26, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toCasinoControlAct.size + toPublicSectorGovernanceAct.size + toInterpretationAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toCasinoControlAct_checked
#print axioms toPublicSectorGovernanceAct_checked
#print axioms toInterpretationAct_checked

end Law.InlandRevenueAuthorityOfSingaporeAct
