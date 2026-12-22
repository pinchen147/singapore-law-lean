import Law
import Tables.NationalSymbolsAct2022
import Tables.EvidenceAct
import Tables.NationalEmblemsControlOfDisplayAct
/-! National Symbols Act 2022. Act 29 of 2022. 46 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.NationalSymbolsAct2022

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 3(1) | 3(1)
Sch1 | 4(1) | 4(1)
Sch1 | 5(1) | 5(1)
Sch1 | 6(1) | 6(1)
Sch1 | 7(1) | 7(1)
Sch1 | 8 | 8
Sch1 | 9(1) | 9(1)
Sch2 | 10(1) | 10(1)
Sch2 | 11(1) | 11(1)
Sch2 | 12(1) | 12(1)
2 | 2 | Part2
2 | 3 | Part3
3(1) | 1 | Sch1:Part1
3(1) | First | Sch1
4(1) | 2 | Sch1:Part2
4(1) | First | Sch1
5(1) | 3 | Sch1:Part3
5(1) | First | Sch1
6(1) | 4 | Sch1:Part4
6(1) | First | Sch1
7(1) | 5 | Sch1:Part5
7(1) | First | Sch1
8 | 6 | Sch1:Part6
8 | First | Sch1
9(1) | 7 | Sch1:Part7
9(1) | First | Sch1
10(1) | 1 | Sch2:Part1
10(1) | Second | Sch2
11(1) | 2 | Sch2:Part2
11(1) | Second | Sch2
12(1) | 3 | Sch2:Part3
12(1) | Second | Sch2
14(2) | (1) | 14(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Evidence Act 1893. -/
noncomputable def toEvidenceAct : Tree Ref := refs% "
17 | 59(1) | 59(1)
17 | (f) | 59(1)(f)"

theorem toEvidenceAct_checked : Checked provisions EvidenceAct.provisions toEvidenceAct .nil :=
  checked EvidenceAct.sorted (by decide +kernel)

/-- To National Emblems (Control of Display) Act 1949. -/
noncomputable def toNationalEmblemsControlOfDisplayAct : Tree Ref := refs% "
19(a) | 3 | 3
19(b) | 1 | 1
19(c) | 2 | 2
19(d) | 3(1) | 3(1)
19(d) | 4(a) | 4(a)
19(d) | 5 | 5
19(d) | 7 | 7
19(d) | 8(1)(a) | 8(1)(a)
19(d) | (b) | 8(1)(b)"

theorem toNationalEmblemsControlOfDisplayAct_checked : Checked provisions NationalEmblemsControlOfDisplayAct.provisions toNationalEmblemsControlOfDisplayAct .nil :=
  checked NationalEmblemsControlOfDisplayAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
18 | 117(1) | notHeld"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

/-- Not settled by the words as printed, so not looked up. -/
noncomputable def unclear : Tree Aside := aside% "
18 | (b)(iv) | quotedText"

theorem unclear_placed : Placed provisions unclear := placed (by decide +kernel)

def counts : Counts := ⟨73, 44, 0, 1, 1⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toEvidenceAct.size + toNationalEmblemsControlOfDisplayAct.size, 0, outside.size, unclear.size⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toEvidenceAct_checked
#print axioms toNationalEmblemsControlOfDisplayAct_checked

end Law.NationalSymbolsAct2022
