import Law
import Tables.HostageTakingAct
import Tables.BankingAct
import Tables.MutualAssistanceInCriminalMattersAct
import Tables.ExtraditionAct
/-! Hostage-Taking Act 2010. 2020 Revised Edition. 32 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.HostageTakingAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(a) | 3 | 3
2(b) | 3 | 3
3(2) | (1) | 3(1)
6(2) | (1) | 6(1)
6(3) | (1) | 6(1)
7(1)(b) | 4 | 4
8(1) | 4 | 4
8(2) | (3) | 8(3)
8(2) | (1) | 8(1)
8(3) | (2) | 8(2)
8(3) | (1)(e) | 8(1)(e)
8(4) | (3) | 8(3)
8(5) | (2) | 8(2)
8(6) | (1) | 8(1)
10(1) | (3) | 10(3)
11(2) | (1) | 11(1)
14(2) | (3) | 14(3)
14(3) | (2) | 14(2)
14(4) | (3) | 14(3)
14(5)(b) | (b) | 14(5)(b)
14(6) | (5) | 14(5)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Banking Act 1970. -/
noncomputable def toBankingAct : Tree Ref := refs% "
7(5) | 40A | 40A"

theorem toBankingAct_checked : Checked provisions BankingAct.provisions toBankingAct .nil :=
  checked BankingAct.sorted (by decide +kernel)

/-- To Mutual Assistance in Criminal Matters Act 2000. -/
noncomputable def toMutualAssistanceInCriminalMattersAct : Tree Ref := refs% "
13(1) | 3 | Part3
13(2) | 2(1) | 2(1)"

theorem toMutualAssistanceInCriminalMattersAct_checked : Checked provisions MutualAssistanceInCriminalMattersAct.provisions toMutualAssistanceInCriminalMattersAct .nil :=
  checked MutualAssistanceInCriminalMattersAct.sorted (by decide +kernel)

/-- To Extradition Act 1968. -/
noncomputable def toExtraditionAct : Tree Ref := refs% "
14(1) | First | Sch1
14(2) | 4 | 4
14(4) | 4 | 4
14(5)(b) | 4 | 4
14(6)(a) | 4 | 4
14(6)(b) | 3 | 3
14(7)(a) | 4 | 4"

theorem toExtraditionAct_checked : Checked provisions ExtraditionAct.provisions toExtraditionAct .nil :=
  checked ExtraditionAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
3(2) | 3 | treaty"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨89, 31, 0, 1, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toBankingAct.size + toMutualAssistanceInCriminalMattersAct.size + toExtraditionAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toBankingAct_checked
#print axioms toMutualAssistanceInCriminalMattersAct_checked
#print axioms toExtraditionAct_checked

end Law.HostageTakingAct
