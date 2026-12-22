import Law
import Tables.TerrorismSuppressionOfBombingsAct
import Tables.MutualAssistanceInCriminalMattersAct
import Tables.ExtraditionAct
/-! Terrorism (Suppression of Bombings) Act 2007. 2020 Revised Edition. 15 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.TerrorismSuppressionOfBombingsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(a) | 3 | 3
3(2) | (1) | 3(1)
6(2) | (3) | 6(3)
6(3) | (2) | 6(2)
6(4) | (3) | 6(3)
6(5)(b) | (b) | 6(5)(b)
6(6) | (5) | 6(5)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Mutual Assistance in Criminal Matters Act 2000. -/
noncomputable def toMutualAssistanceInCriminalMattersAct : Tree Ref := refs% "
5(1) | 3 | Part3
5(2) | 2(1) | 2(1)"

theorem toMutualAssistanceInCriminalMattersAct_checked : Checked provisions MutualAssistanceInCriminalMattersAct.provisions toMutualAssistanceInCriminalMattersAct .nil :=
  checked MutualAssistanceInCriminalMattersAct.sorted (by decide +kernel)

/-- To Extradition Act 1968. -/
noncomputable def toExtraditionAct : Tree Ref := refs% "
6(1) | First | Sch1
6(2) | 4 | 4
6(4) | 4 | 4
6(5)(b) | 4 | 4
6(6) | 4 | 4
6(7)(a) | 4 | 4"

theorem toExtraditionAct_checked : Checked provisions ExtraditionAct.provisions toExtraditionAct .nil :=
  checked ExtraditionAct.sorted (by decide +kernel)

def counts : Counts := ⟨46, 15, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toMutualAssistanceInCriminalMattersAct.size + toExtraditionAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toMutualAssistanceInCriminalMattersAct_checked
#print axioms toExtraditionAct_checked

end Law.TerrorismSuppressionOfBombingsAct
