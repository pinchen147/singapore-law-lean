import Law
import Tables.ArbitrationAct
import Tables.SupremeCourtOfJudicatureAct
import Tables.InternationalArbitrationAct
import Tables.PrisonsAct
import Tables.LegalProfessionAct
import Tables.PatentsAct
/-! Arbitration Act 2001. 2020 Revised Edition. 119 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.ArbitrationAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(1) | 13(8) | 13(8)
2(1) | (9) | 13(9)
2(1) | 4 | 4
2(1) | 28 | 28
2(1) | 6 | 6
2(1) | 7 | 7
2(1) | 8 | 8
2(1) | 11(1) | 11(1)
2(1) | 55 | 55
2(1) | 56 | 56
2(1) | 57 | 57
6(2) | (1) | 6(1)
6(3) | (2) | 6(2)
7(1) | 6 | 6
10(2) | (1) | 10(1)
10(2)(c) | 9 | 9
10(2)(c) | 11 | 11
11(2)(b) | (a) | 11(2)(a)
11(2)(b) | (b) | 11(2)(b)
13(4) | (3)(a) | 13(3)(a)
13(6) | (3) | 13(3)
13(6) | (4) | 13(4)
13(6) | (5) | 13(5)
14(2) | (1) | 14(1)
14(3) | (4) | 14(4)
14(4) | (3) | 14(3)
15(1) | (3) | 15(3)
15(2)(b) | 14(3) | 14(3)
15(5) | (4) | 15(4)
15(6) | (4) | 15(4)
16(6) | (4) | 16(4)
17(2)(a) | 15(3) | 15(3)
17(2)(b) | 15(4) | 15(4)
17(2)(c) | 16 | 16
17(2)(c) | 16(2) | 16(2)
17(3) | 14(3) | 14(3)
17(3) | 16(1) | 16(1)
18(3) | 13 | 13
21(2) | (1) | 21(1)
21(7) | (4) | 21(4)
21(7) | (6) | 21(6)
21A(1) | 21 | 21
21A(3)(b) | 18 | 18
21A(4) | 21 | 21
21A(5) | (4) | 21A(4)
21A(5) | 39(1) | 39(1)
21A(6) | 21 | 21
21A(7) | (1) | 21A(1)
23(3) | (2) | 23(2)
28(2) | (1) | 28(1)
28(3) | (2)(a) | 28(2)(a)
29(2)(a) | 24 | 24
29(2)(b) | 24 | 24
31(1)(a) | 28 | 28
35(1) | (3) | 35(3)
35(2) | (1) | 35(1)
37(2)(a) | 38 | 38
38(2) | 37 | 37
38(5) | (1) | 38(1)
39(2) | (3) | 39(3)
39(3) | (2) | 39(2)
41(2) | (1) | 41(1)
41(5) | 40 | 40
43(2) | (1) | 43(1)
43(3) | (1)(a) | 43(1)(a)
43(3) | (1)(b) | 43(1)(b)
43(5) | (4) | 43(4)
43(7) | 38 | 38
44(2) | 43 | 43
44(2) | 33 | 33
44(3) | (2) | 44(2)
44(3) | 38 | 38
45(5) | (2) | 45(2)
45(7) | (6) | 45(6)
46(3) | 3 | 3
46(3) | (1) | 46(1)
48(2) | 43 | 43
49(2) | (1) | 49(1)
49(4) | 50 | 50
49(11) | (10) | 49(10)
50(1) | 49 | 49
50(2)(b) | 43 | 43
50(5) | (4) | 50(4)
50(9) | (6) | 50(6)
50(9) | (8) | 50(8)
51(1) | 49 | 49
51(1) | (2) | 51(2)
51(1) | (3) | 51(3)
51(1) | (4) | 51(4)
52(1) | 21A(1) | 21A(1)
52(1) | 36(6) | 36(6)
52(1) | 49(3)(b) | 49(3)(b)
52(1) | (7) | 49(7)
52B(2) | (1) | 52B(1)
52B(4) | (3) | 52B(3)
52C(2) | 44(1) | 44(1)
52C(3) | (2) | 52C(2)
52D(1) | 48(1)(b)(i) | 48(1)(b)(i)
52D(2) | 48(1)(b)(ii) | 48(1)(b)(ii)
52E(1)(b) | 46 | 46
52E(2) | 44(1) | 44(1)
57(3) | (2) | 57(2)
57(4) | (3) | 57(3)
57(4)(b) | (a) | 57(4)(a)
59A(2) | (1) | 59A(1)
59A(3) | (1) | 59A(1)
60(2) | (1) | 60(1)
60(2) | (3) | 60(3)
60(2) | (4) | 60(4)
62(2) | (1) | 62(1)
63(2)(b) | (3) | 63(3)
63(5) | 62 | 62"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Supreme Court of Judicature Act 1969. -/
noncomputable def toSupremeCourtOfJudicatureAct : Tree Ref := refs% "
2(1) | 29C | 29C
55 | 80 | 80"

theorem toSupremeCourtOfJudicatureAct_checked : Checked provisions SupremeCourtOfJudicatureAct.provisions toSupremeCourtOfJudicatureAct .nil :=
  checked SupremeCourtOfJudicatureAct.sorted (by decide +kernel)

/-- To International Arbitration Act 1994. -/
noncomputable def toInternationalArbitrationAct : Tree Ref := refs% "
3 | 2 | Part2
59A(5) | 27(1) | 27(1)"

theorem toInternationalArbitrationAct_checked : Checked provisions InternationalArbitrationAct.provisions toInternationalArbitrationAct .nil :=
  checked InternationalArbitrationAct.sorted (by decide +kernel)

/-- To Prisons Act 1933. -/
noncomputable def toPrisonsAct : Tree Ref := refs% "
30(3) | 38 | 38"

theorem toPrisonsAct_checked : Checked provisions PrisonsAct.provisions toPrisonsAct .nil :=
  checked PrisonsAct.sorted (by decide +kernel)

/-- To Legal Profession Act 1966. -/
noncomputable def toLegalProfessionAct : Tree Ref := refs% "
42 | 117 | 117"

theorem toLegalProfessionAct_checked : Checked provisions LegalProfessionAct.provisions toLegalProfessionAct .nil :=
  checked LegalProfessionAct.sorted (by decide +kernel)

/-- To Patents Act 1994. -/
noncomputable def toPatentsAct : Tree Ref := refs% "
52F | 82(2) | 82(2)"

theorem toPatentsAct_checked : Checked provisions PatentsAct.provisions toPatentsAct .nil :=
  checked PatentsAct.sorted (by decide +kernel)

def counts : Counts := ⟨528, 119, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toSupremeCourtOfJudicatureAct.size + toInternationalArbitrationAct.size + toPrisonsAct.size + toLegalProfessionAct.size + toPatentsAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toSupremeCourtOfJudicatureAct_checked
#print axioms toInternationalArbitrationAct_checked
#print axioms toPrisonsAct_checked
#print axioms toLegalProfessionAct_checked
#print axioms toPatentsAct_checked

end Law.ArbitrationAct
