import Law
import Tables.ConsumerProtectionTradeDescriptionsAndSafetyRequirementsAct
import Tables.CriminalProcedureCode
/-! Consumer Protection (Trade Descriptions and Safety Requirements) Act 1975. 2020 Revised Edition. 23 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.ConsumerProtectionTradeDescriptionsAndSafetyRequirementsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 2(2) | 2(2)
Sch | 13 | 13
2(1) | 3 | 3
2(1)(f) | (a) | 2(1)(a)
2(1)(f) | (e) | 2(1)(e)
2(2) | the Schedule | Sch
2(3) | the Schedule | Sch
7(2)(a) | 4(a) | 4(a)
7(2)(b) | 4(b) | 4(b)
11(3) | (2) | 11(2)
12 | 9 | 9
12 | 11 | 11
13 | the Schedule | Sch
14(2) | (1) | 14(1)
19(1) | (2) | 19(2)
19(2) | (1) | 19(1)
22 | 11 | 11
24(1)(b) | 23 | 23
24(2) | (1) | 24(1)
25(a) | 23(2) | 23(2)
25(b) | 23(2) | 23(2)
26(3) | (4) | 26(4)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
31(1) | 360 | 360"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

def counts : Counts := ⟨135, 23, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toCriminalProcedureCode.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toCriminalProcedureCode_checked

end Law.ConsumerProtectionTradeDescriptionsAndSafetyRequirementsAct
