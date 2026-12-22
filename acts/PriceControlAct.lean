import Law
import Tables.PriceControlAct
import Tables.CriminalProcedureCode
/-! Price Control Act 1950. 2020 Revised Edition. 21 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.PriceControlAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2 | 5(a) | 5(a)
2 | 5 | 5
2 | 18 | 18
2 | 3 | 3
2 | 3(2) | 3(2)
2 | 4 | 4
3(3) | 4 | 4
3(3) | 5 | 5
3(3) | 8 | 8
5(g) | (a) | 5(a)
5(g) | (f) | 5(f)
5(h) | 16 | 16
6 | 4 | 4
6 | 5 | 5
6 | 8 | 8
10(b) | (b) | 10(b)
15(2) | (1) | 15(1)
16(5) | (4) | 16(4)
18(2) | (1) | 18(1)
18(2)(f) | 16 | 16"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
12(1)(a) | 64 | 64"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

def counts : Counts := ⟨70, 21, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toCriminalProcedureCode.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toCriminalProcedureCode_checked

end Law.PriceControlAct
