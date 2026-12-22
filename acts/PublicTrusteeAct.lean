import Law
import Tables.PublicTrusteeAct
import Tables.FinancialProcedureAct
/-! Public Trustee Act 1915. 2020 Revised Edition. 61 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.PublicTrusteeAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2 | 13 | 13
2 | 10 | 10
2 | 15A | 15A
4(2) | (1) | 4(1)
4(7) | (6) | 4(6)
4(8) | (6) | 4(6)
4(9) | 10 | 10
5(3)(a) | (1) | 5(1)
5(3)(b) | (2) | 5(2)
5(3)(c) | (2) | 5(2)
6(7) | (6) | 6(6)
6(8) | (6) | 6(6)
6(8) | (2) | 6(2)
7(1) | (4) | 7(4)
7(3) | (1) | 7(1)
7(4) | (1) | 7(1)
7(5) | (1) | 7(1)
7(5) | (4) | 7(4)
7(10) | (9) | 7(9)
7(11) | (9) | 7(9)
8(2) | (1) | 8(1)
8(4) | (3) | 8(3)
8(5) | (3) | 8(3)
8(6) | (3) | 8(3)
8(7) | (6) | 8(6)
8(9) | (8) | 8(8)
8(10) | (3) | 8(3)
8(10) | (8) | 8(8)
8(10) | (6) | 8(6)
10(5) | (4) | 10(4)
10(6) | 15A(4) | 15A(4)
10(7) | 11 | 11
10(8) | (7) | 10(7)
10(9) | (7) | 10(7)
10(12)(b) | (7) | 10(7)
11(1)(b) | 10(7) | 10(7)
11(2) | 16 | 16
11(2) | (1) | 11(1)
11(3) | 17 | 17
12(2) | (1) | 12(1)
12A(2) | (1) | 12A(1)
12A(3) | (1) | 12A(1)
12A(3) | (2) | 12A(2)
12A(4) | (1) | 12A(1)
12A(5) | (4) | 12A(4)
12A(6)(a) | 15A(3) | 15A(3)
12A(6)(b) | (5) | 12A(5)
12A(6)(b) | 15A(4) | 15A(4)
13(6) | (5) | 13(5)
15A(4)(a)(ii) | 12A | 12A
16(2) | 10(7) | 10(7)
16(2) | 10(8) | 10(8)
21(2) | (1) | 21(1)
22(2) | (1) | 22(1)
23(1)(j) | 10 | 10
23(1)(j) | 16 | 16
23(1)(k) | 4(9) | 4(9)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Financial Procedure Act 1966. -/
noncomputable def toFinancialProcedureAct : Tree Ref := refs% "
10(12) | 7(4) | 7(4)"

theorem toFinancialProcedureAct_checked : Checked provisions FinancialProcedureAct.provisions toFinancialProcedureAct .nil :=
  checked FinancialProcedureAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
5(6) | Order 80 | subsidiary
10(2) | 10(1) | earlierVersion
15A(2) | 14(4) | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨197, 58, 0, 3, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toFinancialProcedureAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toFinancialProcedureAct_checked

end Law.PublicTrusteeAct
