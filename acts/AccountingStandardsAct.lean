import Law
import Tables.AccountingStandardsAct
import Tables.CompaniesAct
/-! Accounting Standards Act 2007. 2020 Revised Edition. 31 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.AccountingStandardsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 12 | 12
Sch | 13(1) | 13(1)
2(a) | 3 | Part3
2(b) | 4 | Part4
2(b) | 4(1)(a) | 4(1)(a)
2(b) | 3 | 3
3(1)(b) | 8(1) | 8(1)
3(2) | (1) | 3(1)
3(2) | (1) | 3(1)
4(7) | (1) | 4(1)
4(7) | (2) | 4(2)
6(2) | (1) | 6(1)
6(3)(b) | (1) | 6(1)
6(4) | (3) | 6(3)
9(1)(a)(i) | 8(1) | 8(1)
9(2)(a) | 8(1) | 8(1)
10(1)(b) | (a) | 10(1)(a)
10(1)(b)(ii) | 8(1) | 8(1)
10(2) | (1) | 10(1)
10(3)(a) | (1)(a) | 10(1)(a)
10(3)(b) | (1)(a) | 10(1)(a)
11(2) | (1) | 11(1)
11(3)(a) | 3 | Part3
11(3)(b) | (a) | 11(3)(a)
11(4) | (1) | 11(1)
12 | the Schedule | Sch
13(1) | the Schedule | Sch
13(2) | (1) | 13(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
2(b) | 2 | Part11Div2
2(b) | 11 | Part11
8(4) | 200A | 200A"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def toCompaniesActMissing : Tree Ref := refs% "
8(4) | 200A | 200A | old law on purpose"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct toCompaniesActMissing :=
  checked CompaniesAct.sorted (by decide +kernel)

def counts : Counts := ⟨162, 31, 1, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toCompaniesAct.size, toCompaniesActMissing.size, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toCompaniesAct_checked

end Law.AccountingStandardsAct
