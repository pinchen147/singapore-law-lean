import Law
import Tables.IntellectualPropertyOfficeOfSingaporeAct
import Tables.PatentsAct
import Tables.TradeMarksAct
import Tables.RegisteredDesignsAct
import Tables.GeographicalIndicationsAct
import Tables.CopyrightAct
import Tables.PublicSectorGovernanceAct
import Tables.InterpretationAct
/-! Intellectual Property Office of Singapore Act 2001. 2020 Revised Edition. 53 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.IntellectualPropertyOfficeOfSingaporeAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 5(2) | 5(2)
Sch3 | 30(1) | 30(1)
Sch3 | 34(1) | 34(1)
Sch3 | 35 | 35
2(d) | 3 | 3
5(2) | First | Sch1
13(a) | 18 | 18
16(3) | (2) | 16(2)
21(2) | (1) | 21(1)
21(3) | (1) | 21(1)
22(2) | (1) | 22(1)
22(3) | (1) | 22(1)
23(1) | 22 | 22
23(2) | 22 | 22
23(4) | 22 | 22
24 | 22 | 22
25 | 21 | 21
25 | 22 | 22
26(1) | 22 | 22
27 | 22 | 22
30(1) | Third | Sch3
30(2)(b) | (1) | 30(1)
31(2) | (1) | 31(1)
31(3) | (5) | 31(5)
34(1) | Third | Sch3
35 | Third | Sch3
36(2) | (1) | 36(1)
37(2) | (1) | 37(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Patents Act 1994. -/
noncomputable def toPatentsAct : Tree Ref := refs% "
Sch3:1 | 9 | 9
Sch3:1 | 10 | 10
Sch3:1 | 33 | 33
Sch3:1 | 34 | 34
Sch3:1 | 99 | 99
Sch3:1 | 100 | 100
Sch3:1 | 101 | 101
Sch3:1 | 104 | 104
34(3) | 4 | 4"

theorem toPatentsAct_checked : Checked provisions PatentsAct.provisions toPatentsAct .nil :=
  checked PatentsAct.sorted (by decide +kernel)

/-- To Trade Marks Act 1998. -/
noncomputable def toTradeMarksAct : Tree Ref := refs% "
Sch3:2 | 51 | 51
Sch3:2 | 72 | 72
Sch3:2 | 73 | 73
34(3) | 62 | 62"

theorem toTradeMarksAct_checked : Checked provisions TradeMarksAct.provisions toTradeMarksAct .nil :=
  checked TradeMarksAct.sorted (by decide +kernel)

/-- To Registered Designs Act 2000. -/
noncomputable def toRegisteredDesignsAct : Tree Ref := refs% "
Sch3:3 | 29 | 29
Sch3:3 | 59 | 59
Sch3:3 | 60 | 60
Sch3:3 | 66 | 66
34(3) | 49 | 49"

theorem toRegisteredDesignsAct_checked : Checked provisions RegisteredDesignsAct.provisions toRegisteredDesignsAct .nil :=
  checked RegisteredDesignsAct.sorted (by decide +kernel)

/-- To Geographical Indications Act 2014. -/
noncomputable def toGeographicalIndicationsAct : Tree Ref := refs% "
Sch3:4 | 25 | 25
Sch3:4 | 29 | 29
Sch3:4 | 30 | 30
34(3) | 17 | 17"

theorem toGeographicalIndicationsAct_checked : Checked provisions GeographicalIndicationsAct.provisions toGeographicalIndicationsAct .nil :=
  checked GeographicalIndicationsAct.sorted (by decide +kernel)

/-- To Copyright Act 2021. -/
noncomputable def toCopyrightAct : Tree Ref := refs% "
2 | 10 | Part10"

theorem toCopyrightAct_checked : Checked provisions CopyrightAct.provisions toCopyrightAct .nil :=
  checked CopyrightAct.sorted (by decide +kernel)

/-- To Public Sector (Governance) Act 2018. -/
noncomputable def toPublicSectorGovernanceAct : Tree Ref := refs% "
8(1) | 5 | 5"

theorem toPublicSectorGovernanceAct_checked : Checked provisions PublicSectorGovernanceAct.provisions toPublicSectorGovernanceAct .nil :=
  checked PublicSectorGovernanceAct.sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
17 | 33A | 33A"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

def counts : Counts := ⟨207, 53, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toPatentsAct.size + toTradeMarksAct.size + toRegisteredDesignsAct.size + toGeographicalIndicationsAct.size + toCopyrightAct.size + toPublicSectorGovernanceAct.size + toInterpretationAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toPatentsAct_checked
#print axioms toTradeMarksAct_checked
#print axioms toRegisteredDesignsAct_checked
#print axioms toGeographicalIndicationsAct_checked
#print axioms toCopyrightAct_checked
#print axioms toPublicSectorGovernanceAct_checked
#print axioms toInterpretationAct_checked

end Law.IntellectualPropertyOfficeOfSingaporeAct
