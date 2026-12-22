import Law
import Tables.TerrorismSuppressionOfMisuseOfRadioactiveMaterialAct
import Tables.PenalCode
import Tables.MutualAssistanceInCriminalMattersAct
import Tables.ExtraditionAct
/-! Terrorism (Suppression of Misuse of Radioactive Material) Act 2017. 2020 Revised Edition. 45 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.TerrorismSuppressionOfMisuseOfRadioactiveMaterialAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(e) | (a) | 2(a)
2(e) | (d) | 2(d)
2(a) | 4 | 4
2(a) | 5 | 5
2(a) | 6 | 6
2(a) | 7 | 7
2(a) | 8 | 8
2(a) | 9 | 9
2(a) | 10 | 10
2(b) | 4 | 4
2(b) | 5 | 5
2(b) | 6 | 6
2(b) | 7 | 7
2(b) | 8 | 8
2(b) | 9 | 9
2(c) | (a) | 2(a)
6(2) | (1) | 6(1)
7(2) | (1) | 7(1)
8 | 6 | 6
8 | 7 | 7
10 | 4 | 4
10 | 5 | 5
10 | 6 | 6
10 | 7 | 7
13(3)(b) | (4) | 13(4)
13(3)(b) | (a) | 13(3)(a)
13(4) | (3) | 13(3)
13(5)(b) | (b) | 13(5)(b)
13(6) | (5) | 13(5)
13(6) | (5) | 13(5)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
2(c) | 34 | 34
2(c) | 35 | 35
6(2)(a) | 300(a) | 300(a)
7(2)(a) | 300(a) | 300(a)"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Mutual Assistance in Criminal Matters Act 2000. -/
noncomputable def toMutualAssistanceInCriminalMattersAct : Tree Ref := refs% "
12(1) | 3 | Part3
12(2) | 2(1) | 2(1)"

theorem toMutualAssistanceInCriminalMattersAct_checked : Checked provisions MutualAssistanceInCriminalMattersAct.provisions toMutualAssistanceInCriminalMattersAct .nil :=
  checked MutualAssistanceInCriminalMattersAct.sorted (by decide +kernel)

/-- To Extradition Act 1968. -/
noncomputable def toExtraditionAct : Tree Ref := refs% "
13(1) | 3 | Part3
13(1) | 4 | Part4
13(3)(a) | 4 | 4
13(4) | 4 | 4
13(5)(b) | 4 | 4
13(6) | 4 | 4
13(6) | 3 | 3
13(7)(b) | 4 | 4
13(8) | 2(1) | 2(1)"

theorem toExtraditionAct_checked : Checked provisions ExtraditionAct.provisions toExtraditionAct .nil :=
  checked ExtraditionAct.sorted (by decide +kernel)

def counts : Counts := ⟨77, 45, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toPenalCode.size + toMutualAssistanceInCriminalMattersAct.size + toExtraditionAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toPenalCode_checked
#print axioms toMutualAssistanceInCriminalMattersAct_checked
#print axioms toExtraditionAct_checked

end Law.TerrorismSuppressionOfMisuseOfRadioactiveMaterialAct
