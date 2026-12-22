import Law
import Tables.RailwaysAct
import Tables.LandAcquisitionAct
import Tables.PenalCode
/-! Railways Act 1905. 2020 Revised Edition. 63 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.RailwaysAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 40 | 40
4(1) | 3 | 3
4(4) | (1) | 4(1)
9(b) | (a) | 9(a)
10(3) | (2) | 10(2)
11(1) | 7 | 7
11(1) | 9 | 9
11(1) | 10 | 10
13(2) | (1)(a) | 13(1)(a)
13(2) | (b) | 13(1)(b)
13(3) | (1) | 13(1)
13(3) | (2) | 13(2)
13(4) | (1) | 13(1)
14 | 13 | 13
16(2) | (1) | 16(1)
17(6)(a) | (1) | 17(1)
17(6)(a) | (2) | 17(2)
19(2) | (1) | 19(1)
19(3) | (1) | 19(1)
19(3) | (2) | 19(2)
19(5) | (3) | 19(3)
22(1) | (2) | 22(2)
22(2) | (1) | 22(1)
23(4) | (3) | 23(3)
26(3) | (2) | 26(2)
27(1) | 26 | 26
27(2) | 26 | 26
33(2) | (1) | 33(1)
35(2) | (1) | 35(1)
35(3) | (1) | 35(1)
38(2) | (1) | 38(1)
38(3) | (2) | 38(2)
40(1) | the Schedule | Sch
40(2) | (1) | 40(1)
40(3) | the Schedule | Sch
41(2) | (1) | 41(1)
41(5) | (1) | 41(1)
49 | 46 | 46
49 | 47 | 47
49 | 48 | 48
50(a) | 46 | 46
52(1) | 46 | 46
52(1) | 50 | 50
52(2) | 46 | 46
52(2) | 50 | 50
53 | 51 | 51
56 | 55 | 55
61(1) | (2) | 61(2)
61(7) | (5) | 61(5)
61(7) | (6) | 61(6)
67(2) | (1) | 67(1)
81(7) | (3) | 81(3)
99 | 98 | 98"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Land Acquisition Act 1966. -/
noncomputable def toLandAcquisitionAct : Tree Ref := refs% "
3(2) | 3 | 3
3(2) | 4 | 4
11(2) | 10 | 10
11(2) | 15 | 15
11(2) | 19 | 19
11(2) | 40 | 40
11(2) | 53 | 53"

theorem toLandAcquisitionAct_checked : Checked provisions LandAcquisitionAct.provisions toLandAcquisitionAct .nil :=
  checked LandAcquisitionAct.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
35(1) | 9 | Chap9
35(2) | 161 | 161
35(3) | 21 | 21"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

def counts : Counts := ⟨398, 63, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toLandAcquisitionAct.size + toPenalCode.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toLandAcquisitionAct_checked
#print axioms toPenalCode_checked

end Law.RailwaysAct
