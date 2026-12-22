import Law
import Tables.SocietiesAct
import Tables.MisuseOfDrugsAct
import Tables.InsuranceAct
import Tables.AccountingStandardsAct
/-! Societies Act 1966. 2020 Revised Edition. 45 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.SocietiesAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 4(1) | 4(1)
Sch | 33A | 33A
Sch:10(a) | 24 | 24
2 | 3 | 3
2 | 3 | 3
4(1) | the Schedule | Sch
4(3)(a) | 24 | 24
4A(3) | (2) | 4A(2)
4A(5) | (3)(a) | 4A(3)(a)
4A(5)(a) | 4 | 4
4A(5)(b) | 4 | 4
4A(6) | (5) | 4A(5)
4A(6) | 24 | 24
8(1) | (3) | 8(3)
10(2) | (1) | 10(1)
10(3) | (2) | 10(2)
11(2) | (1) | 11(1)
11A(1) | 4A | 4A
11A(2) | 4A | 4A
11A(3) | 4A | 4A
11A(4) | 4A | 4A
11A(5) | 4A | 4A
11A(5) | (4) | 11A(4)
11A(6) | 11(3) | 11(3)
12(1)(b) | (a) | 12(1)(a)
13(3) | (1) | 13(1)
14(4) | (3) | 14(3)
15(2) | (1) | 15(1)
19(2) | (1) | 19(1)
19(3) | (1) | 19(1)
19(4) | (1) | 19(1)
23(3) | (2) | 23(2)
24(5) | (4) | 24(4)
25(1) | 24 | 24
30(1) | 28 | 28
31(1) | 14(2) | 14(2)
33A | the Schedule | Sch
34(1)(i) | (g) | 34(1)(g)
35(1)(d) | 36 | 36
35(1)(g) | (2) | 35(2)
35(1)(h) | (g) | 35(1)(g)
36(2) | (1) | 36(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Misuse of Drugs Act 1973. -/
noncomputable def toMisuseOfDrugsAct : Tree Ref := refs% "
Sch:12(a) | 2 | 2"

theorem toMisuseOfDrugsAct_checked : Checked provisions MisuseOfDrugsAct.provisions toMisuseOfDrugsAct .nil :=
  checked MisuseOfDrugsAct.sorted (by decide +kernel)

/-- To Insurance Act 1966. -/
noncomputable def toInsuranceAct : Tree Ref := refs% "
2(h) | 2A | Part2A"

theorem toInsuranceAct_checked : Checked provisions InsuranceAct.provisions toInsuranceAct .nil :=
  checked InsuranceAct.sorted (by decide +kernel)

/-- To Accounting Standards Act 2007. -/
noncomputable def toAccountingStandardsAct : Tree Ref := refs% "
34(1)(g)(i) | 3 | Part3"

theorem toAccountingStandardsAct_checked : Checked provisions AccountingStandardsAct.provisions toAccountingStandardsAct .nil :=
  checked AccountingStandardsAct.sorted (by decide +kernel)

def counts : Counts := ⟨241, 45, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toMisuseOfDrugsAct.size + toInsuranceAct.size + toAccountingStandardsAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toMisuseOfDrugsAct_checked
#print axioms toInsuranceAct_checked
#print axioms toAccountingStandardsAct_checked

end Law.SocietiesAct
