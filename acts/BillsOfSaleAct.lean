import Law
import Tables.BillsOfSaleAct
import Tables.InternationalInterestsInAircraftEquipmentAct
import Tables.PenalCode
/-! Bills of Sale Act 1886. 2020 Revised Edition. 14 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.BillsOfSaleAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 6 | 6
Sch1 | 8 | 8
Sch2 | 12 | 12
Sch2 | 13(2) | 13(2)
Sch3 | 14(1) | 14(1)
2(3) | (2) | 2(2)
4(4) | (3) | 4(3)
6(b) | First | Sch1
12 | Second | Sch2
13(2) | Second | Sch2
14(1) | Third | Sch3"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To International Interests in Aircraft Equipment Act 2009. -/
noncomputable def toInternationalInterestsInAircraftEquipmentAct : Tree Ref := refs% "
2(3) | 2(1) | 2(1)"

theorem toInternationalInterestsInAircraftEquipmentAct_checked : Checked provisions InternationalInterestsInAircraftEquipmentAct.provisions toInternationalInterestsInAircraftEquipmentAct .nil :=
  checked InternationalInterestsInAircraftEquipmentAct.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
18(2) | 199 | 199
18(2) | 200 | 200"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

def counts : Counts := ⟨103, 14, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toInternationalInterestsInAircraftEquipmentAct.size + toPenalCode.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toInternationalInterestsInAircraftEquipmentAct_checked
#print axioms toPenalCode_checked

end Law.BillsOfSaleAct
