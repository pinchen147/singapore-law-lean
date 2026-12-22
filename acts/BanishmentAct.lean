import Law
import Tables.BanishmentAct
import Tables.CriminalProcedureCode
/-! Banishment Act 1959. 2020 Revised Edition. 52 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.BanishmentAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 3(2) | 3(2)
Sch | 22(2) | 22(2)
Sch | 3 | 3
Sch | 4(2) | 4(2)
Sch | 5(2) | 5(2)
Sch | 22(2) | 22(2)
Sch | 5 | 5
Sch | 6(1) | 6(1)
Sch | 22(2) | 22(2)
Sch | 5 | 5
Sch | 8(2) | 8(2)
Sch | 22(2) | 22(2)
Sch | 8 | 8
Sch | 8(5) | 8(5)
Sch | 8 | 8
2 | 5 | 5
2 | 5 | 5
2 | 8 | 8
2 | 12 | 12
2 | 8 | 8
2 | 3 | 3
3(2) | the Schedule | Sch
5(2) | the Schedule | Sch
6(1) | 5(3) | 5(3)
6(1) | the Schedule | Sch
6(4) | (3) | 6(3)
7(2) | (1) | 7(1)
7(3) | (1) | 7(1)
8(1) | (4) | 8(4)
8(2) | the Schedule | Sch
8(6) | (5) | 8(5)
8(7) | (6) | 8(6)
8(7) | 5 | 5
8(8) | 3 | 3
8(8) | 4 | 4
8(8) | 5 | 5
8(9) | (5) | 8(5)
10 | 5(3) | 5(3)
10 | 8(4) | 8(4)
12 | 5 | 5
12 | 8 | 8
14(2) | (1) | 14(1)
14(4) | 6(3) | 6(3)
14(4) | (4) | 6(4)
14(4) | 5 | 5
16(1) | 15(a) | 15(a)
16(1) | (b) | 15(b)
16(1) | (c) | 15(c)
18(1) | 10 | 10
22(2) | (1) | 22(1)
22(2) | the Schedule | Sch"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
8(4) | 116 | 116"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

def counts : Counts := ⟨69, 52, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toCriminalProcedureCode.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toCriminalProcedureCode_checked

end Law.BanishmentAct
