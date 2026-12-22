import Law
import Tables.InquiriesAct
import Tables.CriminalProcedureCode
/-! Inquiries Act 2007. 2020 Revised Edition. 62 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.InquiriesAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 14 | 14
Sch | 15 | 15
Sch | 16 | 16
Sch:1(4) | (3) | Sch:1(3)
Sch:1(7) | 3 | Sch:3
Sch:1(7) | 15(2)(b) | 15(2)(b)
Sch:1(7) | 16(2)(b) | 16(2)(b)
Sch:1(8) | (7) | Sch:1(7)
Sch:2(2) | (1) | Sch:2(1)
Sch:2(3) | (1) | Sch:2(1)
Sch:5(2) | (1)(c) | Sch:5(1)(c)
Sch:5(2) | (d) | Sch:5(1)(d)
Sch:7(1)(e) | 1(2)(d) | Sch:1(2)(d)
Sch:8(1) | 7(1) | Sch:7(1)
Sch:8(1) | 7(2) | Sch:7(2)
Sch:8(2) | 7(2) | Sch:7(2)
Sch:8(3) | (2) | Sch:8(2)
Sch:9(2)(a) | 1 | Part4Div1
Sch:9(2)(a) | 4 | Part4
Sch:11(2) | (1) | Sch:11(1)
Sch:14(2) | (1) | Sch:14(1)
Sch:15(3) | (1) | Sch:15(1)
Sch:15(6) | (4) | Sch:15(4)
Sch:15(6) | (5) | Sch:15(5)
Sch:15(6) | (3) | Sch:15(3)
2 | 9 | 9
2 | 3 | 3
2 | 9 | 9
2 | 9 | 9
2 | 3(2) | 3(2)
2 | 9(2) | 9(2)
2 | 3(3) | 3(3)
2 | 9(3) | 9(3)
3(3) | (2) | 3(2)
4(6) | (4) | 4(4)
4(6) | (5) | 4(5)
9(3) | (2) | 9(2)
10(6) | (4) | 10(4)
10(6) | (5) | 10(5)
14 | the Schedule | Sch
15(2) | (1) | 15(1)
15(2)(b) | 1(7) | Sch:1(7)
15(2)(b) | the Schedule | Sch
15(3) | (2)(b) | 15(2)(b)
15(3)(a) | 1(7) | Sch:1(7)
15(3)(a) | the Schedule | Sch
16(2) | (1) | 16(1)
16(2)(b) | 1(7) | Sch:1(7)
16(2)(b) | the Schedule | Sch
16(3) | (2)(b) | 16(2)(b)
16(3)(a) | 1(7) | Sch:1(7)
16(3)(a) | the Schedule | Sch"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def ownMissing : Tree Ref := refs% "
Sch:9(2)(a) | 1 | Part4Div1 | misread by the checker"

theorem own_checked : Checked provisions provisions own ownMissing :=
  checked sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
Sch:9(2)(a) | 20 | 20
Sch:9(2)(a) | 34 | 34
Sch:9(2)(a) | 39 | 39
Sch:9(2)(a) | 40 | 40
Sch:9(2)(a) | 111 | 111
Sch:9(2)(a) | 258 | 258
Sch:9(2)(a) | 260 | 260
Sch:9(2)(a) | 261 | 261
Sch:9(2)(a) | 280 | 280"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
17 | 2 | notHeld"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨201, 61, 1, 1, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toCriminalProcedureCode.size, ownMissing.size, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toCriminalProcedureCode_checked

end Law.InquiriesAct
