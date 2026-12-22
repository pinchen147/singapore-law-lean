import Law
import Tables.LandRevenueCollectionAct
import Tables.PenalCode
/-! Land Revenue Collection Act 1940. 2020 Revised Edition. 38 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.LandRevenueCollectionAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 4(1) | 4(1)
Sch2 | 5(1) | 5(1)
Sch2 | 6 | 6
Sch3 | 6(1) | 6(1)
Sch4 | 14(2) | 14(2)
Sch4 | the Schedule | Sch4
Sch4 | 6 | 6
Sch4 | 7 | 7
Sch5 | 14(3) | 14(3)
4(1) | (2) | 4(2)
4(1) | First | Sch1
5(1) | (2) | 5(2)
5(1) | Second | Sch2
5(2) | 3 | Part3
5(3) | 19 | 19
6(1) | Third | Sch3
7(2) | 6 | 6
12(a) | 11 | 11
12(c) | 19 | 19
13(2) | 6 | 6
13(2) | 6 | 6
13(2) | 13 | 13
14(2) | Fourth | Sch4
14(3) | Fifth | Sch5
16(1) | 7 | 7
16(2) | 14(3) | 14(3)
17 | 8 | 8
18(1) | 6 | 6
19(2) | (1) | 19(1)
20 | 21 | 21
21(1) | 20 | 20
22(1) | 21 | 21
26(1)(b) | 25(3) | 25(3)
26(2) | (1) | 26(1)
27A(1) | (2) | 27A(2)
27A(2) | (1) | 27A(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
Sch5:3 | 415 | 415
14(5) | 415 | 415"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

def counts : Counts := ⟨105, 38, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toPenalCode.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toPenalCode_checked

end Law.LandRevenueCollectionAct
