import Law
import Tables.ManufactureOfOpticalDiscsAct
import Tables.ComputerMisuseAct
/-! Manufacture of Optical Discs Act 2004. 2020 Revised Edition. 50 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.ManufactureOfOpticalDiscsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 2 | 2
Sch | 30(1) | 30(1)
2 | 3(1) | 3(1)
2 | 7(1) | 7(1)
2 | 7(3)(a) | 7(3)(a)
2 | the Schedule | Sch
2 | 12 | 12
2 | 3(1) | 3(1)
3(4) | (1) | 3(1)
4(2) | (1) | 4(1)
4(3) | (1) | 4(1)
6(2) | (1) | 6(1)
6(3) | (2) | 6(2)
7(1) | 6 | 6
7(2) | (1) | 7(1)
7(3) | (1) | 7(1)
9(2) | (1) | 9(1)
10(1)(a) | 7 | 7
10(2) | (1) | 10(1)
10(3) | (1) | 10(1)
10(3)(a) | 14 | 14
10(3)(b) | 14 | 14
11(2) | (1) | 11(1)
13(2) | (1) | 13(1)
13(4) | (1) | 13(1)
13(4) | (2) | 13(2)
13(4) | (3) | 13(3)
14(3) | (2) | 14(2)
15(1) | (2) | 15(2)
15(1) | 7(3)(a) | 7(3)(a)
15(1) | 16 | 16
15(2) | (1) | 15(1)
15(3) | (1) | 15(1)
16(2) | (1) | 16(1)
17(2) | (1) | 17(1)
19(3) | (2) | 19(2)
20(2)(b) | (1) | 20(1)
20(3) | (2) | 20(2)
21(2) | (1) | 21(1)
22 | 2 | Part2
22 | 3 | Part3
23(3) | (1) | 23(1)
23(3) | (2) | 23(2)
25(2) | (1) | 25(1)
25(6) | 31(1) | 31(1)
29(2) | (1) | 29(1)
30(1) | the Schedule | Sch
30(2) | (1) | 30(1)
31(2) | (1) | 31(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Computer Misuse Act 1993. -/
noncomputable def toComputerMisuseAct : Tree Ref := refs% "
20(4) | 2(1) | 2(1)"

theorem toComputerMisuseAct_checked : Checked provisions ComputerMisuseAct.provisions toComputerMisuseAct .nil :=
  checked ComputerMisuseAct.sorted (by decide +kernel)

def counts : Counts := ⟨169, 50, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toComputerMisuseAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toComputerMisuseAct_checked

end Law.ManufactureOfOpticalDiscsAct
