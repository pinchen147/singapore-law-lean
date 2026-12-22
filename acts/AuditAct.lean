import Law
import Tables.AuditAct
import Tables.PenalCode
import Tables.FinancialProcedureAct
/-! Audit Act 1966. 2020 Revised Edition. 44 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.AuditAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
3(2) | (1) | 3(1)
3(3) | (1) | 3(1)
4(2) | (1) | 4(1)
4(3) | (2) | 4(2)
4(5) | (4) | 4(4)
4A(1) | (2) | 4A(2)
4A(1) | (3) | 4A(3)
4A(2)(a) | (1)(a) | 4A(1)(a)
4A(2)(b) | (1)(b) | 4A(1)(b)
4A(2)(c) | (1)(c) | 4A(1)(c)
4A(4) | (1)(b) | 4A(1)(b)
5(2) | (1) | 5(1)
5(2) | 4A | 4A
5(2)(a) | 4A(1)(a) | 4A(1)(a)
5(2)(b) | 4A(1)(b) | 4A(1)(b)
5(2)(c) | 4A(1)(c) | 4A(1)(c)
6(1)(b)(ii) | 4A | 4A
6(1)(b)(iii) | (3)(b) | 6(3)(b)
6(1)(b)(iii) | (i) | 6(1)(b)(i)
6(1)(b)(iii) | (ii) | 6(1)(b)(ii)
6(1)(d) | (b) | 6(1)(b)
6(1)(d)(i) | (2)(a) | 6(2)(a)
6(2) | (1)(a) | 6(1)(a)
6(2)(b) | (a) | 6(2)(a)
6(3) | (2) | 6(2)
6(4) | (1)(b) | 6(1)(b)
6(4)(a) | (1)(b) | 6(1)(b)
6(5)(a) | (1)(b) | 6(1)(b)
6(5)(b) | (1) | 6(1)
6(5)(b) | (2) | 6(2)
6(5)(b) | (1)(d) | 6(1)(d)
6(7) | (6) | 6(6)
6A(1)(b) | 6 | 6
6A(3) | 6 | 6
7(1) | 6 | 6
7(2) | 6 | 6
7(3) | 6 | 6
7(4) | (3) | 7(3)
7(4) | 6 | 6
8(3) | (4) | 8(4)
8(3) | (1) | 8(1)
8(4) | (3) | 8(3)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
6A(2)(b) | 177 | 177"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Financial Procedure Act 1966. -/
noncomputable def toFinancialProcedureAct : Tree Ref := refs% "
8(1) | 18 | 18"

theorem toFinancialProcedureAct_checked : Checked provisions FinancialProcedureAct.provisions toFinancialProcedureAct .nil :=
  checked FinancialProcedureAct.sorted (by decide +kernel)

def counts : Counts := ⟨103, 44, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toPenalCode.size + toFinancialProcedureAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toPenalCode_checked
#print axioms toFinancialProcedureAct_checked

end Law.AuditAct
