import Law
import Tables.StrategicGoodsControlAct
import Tables.CustomsAct
import Tables.ComputerMisuseAct
import Tables.ArmsAndExplosivesAct
/-! Strategic Goods (Control) Act 2002. 2020 Revised Edition. 110 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.StrategicGoodsControlAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(1)(a) | 4 | 4
2(1)(b) | 7 | 7
2(1)(b) | 8 | 8
2(1)(a) | 4 | 4
2(1)(b) | 4A | 4A
2(1)(b) | 4A | 4A
4A(2) | (1) | 4A(1)
5(3) | (1) | 5(1)
5(3) | (2) | 5(2)
5(4) | (1) | 5(1)
5(4) | (2) | 5(2)
5(5) | (1) | 5(1)
5(5) | (2) | 5(2)
5(6) | (2)(a) | 5(2)(a)
5(7) | (1) | 5(1)
5(7) | (2) | 5(2)
5(8) | (1)(c) | 5(1)(c)
5(8) | (2)(c) | 5(2)(c)
5(9) | (2)(f) | 5(2)(f)
6(1)(a) | (2) | 6(2)
6(1)(b)(i) | (3) | 6(3)
6(2) | (1) | 6(1)
6(3) | (1) | 6(1)
6(4) | (1) | 6(1)
6(5) | (1) | 6(1)
6(5) | (2)(a) | 6(2)(a)
6(6) | (1) | 6(1)
6(6)(a) | (2)(b) | 6(2)(b)
6(6)(b) | (3) | 6(3)
6(7) | (1) | 6(1)
6(8) | (1) | 6(1)
6(9) | (1) | 6(1)
6(10) | (2)(b)(iii) | 6(2)(b)(iii)
6(10) | (3)(b)(iii) | 6(3)(b)(iii)
7(1)(a) | 5(1) | 5(1)
7(1)(a) | (2) | 5(2)
7(1)(b) | 6(1) | 6(1)
7(1)(b)(i) | 6(2)(b) | 6(2)(b)
7(1)(b)(ii) | 6(3) | 6(3)
7(3) | (7) | 7(7)
7(4) | (7) | 7(7)
8(1) | 6(1) | 6(1)
8(1) | 6(2)(a) | 6(2)(a)
8(2) | (6) | 8(6)
8(3) | (6) | 8(6)
9 | 7(7) | 7(7)
9 | 8(6) | 8(6)
10(2) | (1) | 10(1)
10(3) | (1)(b) | 10(1)(b)
10(4) | (1)(c) | 10(1)(c)
11(1) | 5 | 5
11(1) | 6 | 6
11(1) | 9 | 9
11(2) | (1) | 11(1)
11(3) | (1) | 11(1)
11(5) | 10 | 10
12(1)(d) | (2) | 12(2)
12(2) | (1)(d) | 12(1)(d)
12(3) | (1) | 12(1)
14(1) | 5 | 5
14(1) | 6 | 6
14(1) | 9 | 9
15(a) | 5 | 5
15(a) | 6 | 6
15(b) | 14 | 14
15(b) | 14 | 14
16(1) | 5 | 5
16(1) | 6 | 6
16(2) | (1) | 16(1)
16(2)(c) | 5 | 5
16(2)(c) | 6 | 6
16(3) | 5 | 5
16(3) | 6 | 6
17(1) | 14 | 14
17(1) | 15 | 15
17(1) | 16 | 16
18(1) | 14 | 14
18(1) | 15 | 15
18(1) | 16 | 16
18(1)(a) | 14 | 14
18(1)(a) | 15 | 15
18(1)(a) | 16 | 16
18(1)(b)(ii) | (a) | 18(1)(a)
18(2) | (1) | 18(1)
19 | 14 | 14
19 | 15 | 15
19 | 16 | 16
21(1)(a) | 5 | 5
21(1)(a) | 6 | 6
25(1) | 14 | 14
25(1) | 15 | 15
25(1) | 16 | 16
26(1) | 5 | 5
26(1) | 6 | 6
27(1) | 5 | 5
27(1) | 6 | 6
27(4) | 5 | 5
27(4) | 6 | 6
28 | 5 | 5
28 | 6 | 6
29 | 4 | Part4
30(1) | 3 | Part3
30(2) | (1) | 30(1)
32(2) | (1) | 32(1)
35(2) | (1) | 35(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Customs Act 1960. -/
noncomputable def toCustomsAct : Tree Ref := refs% "
2(1)(b) | 3(1) | 3(1)
2(1)(b) | 4(1) | 4(1)
2(1)(b) | 3(1) | 3(1)"

theorem toCustomsAct_checked : Checked provisions CustomsAct.provisions toCustomsAct .nil :=
  checked CustomsAct.sorted (by decide +kernel)

/-- To Computer Misuse Act 1993. -/
noncomputable def toComputerMisuseAct : Tree Ref := refs% "
2(1)(b) | 2(1) | 2(1)"

theorem toComputerMisuseAct_checked : Checked provisions ComputerMisuseAct.provisions toComputerMisuseAct .nil :=
  checked ComputerMisuseAct.sorted (by decide +kernel)

/-- To Arms and Explosives Act 1913. -/
noncomputable def toArmsAndExplosivesAct : Tree Ref := refs% "
3 | 9 | 9"

theorem toArmsAndExplosivesAct_checked : Checked provisions ArmsAndExplosivesAct.provisions toArmsAndExplosivesAct .nil :=
  checked ArmsAndExplosivesAct.sorted (by decide +kernel)

def counts : Counts := ⟨241, 110, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toCustomsAct.size + toComputerMisuseAct.size + toArmsAndExplosivesAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toCustomsAct_checked
#print axioms toComputerMisuseAct_checked
#print axioms toArmsAndExplosivesAct_checked

end Law.StrategicGoodsControlAct
