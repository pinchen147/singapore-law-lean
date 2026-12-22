import Law
import Tables.PlantVarietiesProtectionAct
import Tables.SupremeCourtOfJudicatureAct
/-! Plant Varieties Protection Act 2004. 2020 Revised Edition. 120 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.PlantVarietiesProtectionAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(a) | (b) | 2(b)
2(c) | (a) | 2(a)
2(c) | 21 | 21
2(c) | 28(1) | 28(1)
2(c) | 28(7) | 28(7)
2(c) | 29(1) | 29(1)
2(c) | 39 | 39
2(c) | 5 | 5
2(c) | 7 | 7
2(c) | 24 | 24
5(2) | 6 | 6
6(3) | (1) | 6(1)
10(3) | (1) | 10(1)
10(3) | (2) | 10(2)
11(2) | (1) | 11(1)
13(2)(b) | 36 | 36
13(2)(d) | 14 | 14
13(4) | (1) | 13(1)
13(4) | (2) | 13(2)
13(4) | (3) | 13(3)
13(5) | (1) | 13(1)
13(5) | (2) | 13(2)
13(5) | (3) | 13(3)
13(6) | (1) | 13(1)
13(6) | (2) | 13(2)
13(6) | (3) | 13(3)
14(1)(b)(ii) | 22 | 22
14(1)(b)(ii) | 23 | 23
14(2) | (1) | 14(1)
14(3) | (1)(b) | 14(1)(b)
14(3) | 17 | 17
14(3) | 18 | 18
16(2) | 22 | 22
17(1) | 18 | 18
17(1)(a) | (2) | 17(2)
17(2)(c) | (a) | 17(2)(a)
17(2)(c) | (b) | 17(2)(b)
17(3) | (1)(a)(iii) | 17(1)(a)(iii)
17(4) | (3) | 17(3)
18(1) | (2) | 18(2)
18(1) | 17 | 17
18(2) | (1) | 18(1)
18(2) | 17 | 17
20 | 21 | 21
20 | 15 | 15
21(1)(a) | 19 | 19
21(2)(a) | 13 | 13
21(2)(a) | 17 | 17
21(2)(a) | 18 | 18
21(2)(b)(i) | 36 | 36
21(2)(b)(iii) | 22 | 22
22(1) | 16(2) | 16(2)
22(1) | 21(2)(b)(iii) | 21(2)(b)(iii)
22(1) | 25(2)(a) | 25(2)(a)
22(2) | (1)(a) | 22(1)(a)
22(3) | (1)(a) | 22(1)(a)
22(4) | (1)(a) | 22(1)(a)
22(5) | (1)(b) | 22(1)(b)
24(2) | 25 | 25
24(2) | 26 | 26
25(1) | (2) | 25(2)
25(2)(a) | 22 | 22
25(2)(b) | 18 | 18
25(2)(b) | 22(1)(c) | 22(1)(c)
25(2)(b) | (d) | 22(1)(d)
26(1)(a) | (2) | 26(2)
26(1)(b) | (3) | 26(3)
26(2)(b) | 24(3) | 24(3)
26(2)(c) | 38 | 38
26(3) | 22(1)(c) | 22(1)(c)
26(3) | (d) | 22(1)(d)
27(2) | (1) | 27(1)
28(1) | 31 | 31
28(1) | 32 | 32
28(1)(g) | (a) | 28(1)(a)
28(1)(g) | (f) | 28(1)(f)
28(4) | (3) | 28(3)
28(5) | (6) | 28(6)
28(6) | 42 | 42
28(7) | 31 | 31
28(7) | 32 | 32
28(7) | (1) | 28(1)
29(1) | 21 | 21
29(1)(b) | 22(1)(b) | 22(1)(b)
30(1)(a) | 28(1) | 28(1)
30(5) | (4) | 30(4)
31(1)(c) | 29(1) | 29(1)
31(1)(c) | 28(1) | 28(1)
31(2)(b)(ii) | (i) | 31(2)(b)(i)
33 | 28(1) | 28(1)
34(2) | (1) | 34(1)
34(3) | (2) | 34(2)
35(2)(a) | 21 | 21
35(3) | 30(4) | 30(4)
35(3) | (1) | 35(1)
36(1) | (2) | 36(2)
36(1) | (3) | 36(3)
36(5) | (4) | 36(4)
36(6) | (2) | 36(2)
36(6) | (3) | 36(3)
36(6) | (5) | 36(5)
37(5) | (4) | 37(4)
38(1) | 36(3) | 36(3)
38(2)(a) | (1) | 38(1)
40(2) | (1) | 40(1)
40(4) | (3) | 40(3)
41(3) | (4) | 41(4)
42(1)(c) | 24(3) | 24(3)
42(2) | 34 | 34
44(c) | (b) | 44(b)
46 | 37(1) | 37(1)
46 | (2) | 37(2)
46 | (3) | 37(3)
47(2) | 17(1) | 17(1)
48(1) | (2) | 48(2)
48(4) | (3) | 48(3)
51(3) | (1) | 51(1)
51(3) | (2) | 51(2)
54(2) | (1) | 54(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Supreme Court of Judicature Act 1969. -/
noncomputable def toSupremeCourtOfJudicatureAct : Tree Ref := refs% "
48(4) | 29C | 29C"

theorem toSupremeCourtOfJudicatureAct_checked : Checked provisions SupremeCourtOfJudicatureAct.provisions toSupremeCourtOfJudicatureAct .nil :=
  checked SupremeCourtOfJudicatureAct.sorted (by decide +kernel)

def counts : Counts := ⟨370, 120, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toSupremeCourtOfJudicatureAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toSupremeCourtOfJudicatureAct_checked

end Law.PlantVarietiesProtectionAct
