import Law
import Tables.PublicOrderAct
import Tables.PublicOrderAndSafetySpecialPowersAct
import Tables.SingaporeArmedForcesAct
import Tables.ImmigrationAct
import Tables.LiquorControlSupplyAndConsumptionAct
/-! Public Order Act 2009. 2020 Revised Edition. 266 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.PublicOrderAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(1)(c) | (a) | 2(1)(a)
2(1)(c) | (b) | 2(1)(b)
2(1)(c) | (c) | 2(1)(c)
2(1)(a) | 21 | 21
2(1)(b) | 21 | 21
2(1)(b) | 21A | 21A
2(1)(b) | 7 | 7
2(1)(b)(iii) | (b)(i) | 2(1)(b)(i)
2(1)(b)(iii) | (ii) | 2(1)(b)(ii)
2(1)(b)(iii) | (iii) | 2(1)(b)(iii)
2(1)(b)(iii) | 12 | 12
2(1)(b) | 4 | Part4
2(1)(b) | 14 | 14
2(2) | 2 | Part2
2(2)(a) | 7 | 7
2(2)(b)(i) | 6 | 6
2(2)(b)(ii) | 6 | 6
2(2)(c) | 8(1) | 8(1)
2(2)(c) | 8(2) | 8(2)
2(2)(d) | 12(1) | 12(1)
2(2)(e) | 13(1) | 13(1)
2(2)(e) | (2) | 13(2)
2(2)(f) | 14 | 14
3(2) | 2(1) | 2(1)
4(4) | (3) | 4(3)
5(1)(a) | 6 | 6
5(1)(a) | 7 | 7
5(1)(b) | 12 | 12
5(1)(b) | 13 | 13
5(2)(a) | 46 | 46
6(1) | (2) | 6(2)
6(1) | (3) | 6(3)
6(3)(c)(v) | 8(1)(a) | 8(1)(a)
6(4) | (2) | 6(2)
6(5) | (2) | 6(2)
6A(1) | 6 | 6
6A(2) | (3) | 6A(3)
6A(3) | (2) | 6A(2)
6A(4) | (1) | 6A(1)
6A(5) | (1) | 6A(1)
6A(5) | (2) | 6A(2)
7(1) | 6 | 6
7(2) | 6 | 6
7(2)(g) | 13 | 13
8(2) | 7(2)(a) | 7(2)(a)
8(2) | (h) | 7(2)(h)
8(3) | (2) | 8(2)
8(4) | 7(2)(a) | 7(2)(a)
8(4) | (h) | 7(2)(h)
8(4)(b) | (2) | 8(2)
8(4)(b) | (a) | 8(4)(a)
8(4)(b) | (2) | 8(2)
8(5) | (2) | 8(2)
8(5) | (4) | 8(4)
9 | 7 | 7
10(2) | (1) | 10(1)
10(4) | (1) | 10(1)
10(4) | (3) | 10(3)
11(3) | (1) | 11(1)
11(4) | 10(3) | 10(3)
12(1) | 13 | 13
12(2) | (1) | 12(1)
12(3) | (1) | 12(1)
12(3) | 7 | 7
13(2)(e) | (1) | 13(1)
13(3) | (1) | 13(1)
13(3) | 7 | 7
13(4) | (2) | 13(2)
13(4) | 7 | 7
14(1) | 6 | 6
14(1) | 7 | 7
14(2) | (1) | 14(1)
14(3) | (1) | 14(1)
14(4) | (1) | 14(1)
14(6) | 33 | 33
15(1) | 12(1) | 12(1)
15(1) | 13(1) | 13(1)
15(1) | 13(2) | 13(2)
15(2) | 12(1) | 12(1)
15(2) | 13(1) | 13(1)
15(2) | 13(2) | 13(2)
16(1)(a) | 7 | 7
16(1)(b)(i) | 6 | 6
16(1)(b)(ii) | 6 | 6
16(1)(c) | 8(2) | 8(2)
16(1)(c) | (3) | 16(3)
16(2)(a) | 7 | 7
16(2)(b)(i) | 6 | 6
16(2)(b)(ii) | 6 | 6
16(2)(c) | 8(1)(b) | 8(1)(b)
16(2)(c) | 8(2) | 8(2)
16(2)(c) | (3) | 16(3)
16(3) | (1) | 16(1)
16(3) | (2) | 16(2)
16(4) | 8(4) | 8(4)
16(5) | (3) | 16(3)
16(5) | (1) | 16(1)
16(5) | (2) | 16(2)
16(5) | (1) | 16(1)
16(5)(a) | (1) | 16(1)
16(5)(a) | (2) | 16(2)
16(6)(a) | 46 | 46
17(1) | 16(1)(a) | 16(1)(a)
17(1) | (2)(a) | 16(2)(a)
17(1) | 7 | 7
17(2) | 16(1)(b) | 16(1)(b)
17(2) | (2)(b) | 16(2)(b)
17(2)(b)(ii) | 8(2) | 8(2)
17(2)(b)(iii) | 8(4) | 8(4)
17(3) | 16(1)(c) | 16(1)(c)
17(3) | (2)(c) | 16(2)(c)
17(4) | 16(4) | 16(4)
17(4) | 8(4) | 8(4)
20 | 22 | 22
20 | 24 | 24
20 | 27 | 27
20 | 28 | 28
20 | 29 | 29
20(b) | 22 | 22
20(b) | 26(4) | 26(4)
20(b) | 22 | 22
21(1) | (2) | 21(2)
21(1) | (3) | 21(3)
21(1) | 21A | 21A
21(4) | (1) | 21(1)
21A(1)(a) | 24 | 24
21A(1)(a) | 29 | 29
21A(1)(a) | 32A | 32A
21A(1)(d) | 21 | 21
21A(2) | 21 | 21
21A(2) | (1) | 21A(1)
21A(2) | 21 | 21
21A(3) | 21 | 21
21A(5) | 21(7) | 21(7)
21A(6) | (4) | 21A(4)
21A(6) | (5) | 21A(5)
22(2)(a) | 24 | 24
22(2)(a) | 29 | 29
22(3) | (2) | 22(2)
22(4) | (2) | 22(2)
22(5) | (2) | 22(2)
24(1) | 22(2) | 22(2)
24(2) | (3) | 24(3)
24(3) | (2) | 24(2)
24(3) | (2) | 24(2)
24(4) | (2) | 24(2)
25(1) | 22(2) | 22(2)
25(3) | (2) | 25(2)
26(1) | 22(2) | 22(2)
26(4) | (5) | 26(5)
26(4) | (3) | 26(3)
26(4)(b) | (3)(b) | 26(3)(b)
26(5) | (2) | 26(2)
26(5) | (3) | 26(3)
27(3) | (2) | 27(2)
28(2) | (1) | 28(1)
29(1)(c) | 26(5) | 26(5)
29(1)(c) | 31 | 31
29(1)(c) | 32 | 32
29(3) | (2)(a) | 29(2)(a)
29(3) | (b) | 29(2)(b)
30(2) | (1) | 30(1)
30(2)(h) | (g) | 30(2)(g)
30(3) | (1) | 30(1)
30(4) | (1) | 30(1)
30(5) | (1) | 30(1)
30(5) | (8) | 30(8)
30(6) | (5) | 30(5)
30(6) | (2)(a) | 30(2)(a)
30(6) | (b) | 30(2)(b)
30(7) | (6) | 30(6)
30(7) | (6) | 30(6)
30(8) | (1) | 30(1)
30(8) | (7) | 30(7)
30(9) | (2)(g) | 30(2)(g)
30(9) | (7) | 30(7)
30(10) | (7) | 30(7)
30(10) | (8) | 30(8)
30(11) | (1) | 30(1)
30(11) | (7) | 30(7)
30(11) | (8) | 30(8)
30(12) | (11) | 30(11)
30(13) | (6) | 30(6)
30(13) | (7) | 30(7)
30(13) | (8) | 30(8)
30(13) | (11) | 30(11)
30(13) | (12) | 30(12)
30(13)(a) | (b) | 30(13)(b)
31(2)(a) | (1) | 31(1)
31(2)(b) | 29(2) | 29(2)
32(3) | (2) | 32(2)
32(3)(a) | (2)(a) | 32(2)(a)
32(3)(a) | (b) | 32(2)(b)
32A(1)(a) | 26(2) | 26(2)
32A(1)(a) | (3) | 26(3)
32A(1)(a) | 32(2) | 32(2)
32A(1)(b) | (3) | 32A(3)
32A(1)(b) | (2) | 32A(2)
32A(1)(c) | 26(2) | 26(2)
32A(1)(c) | (3) | 26(3)
32A(1)(c) | 32(2) | 32(2)
32A(2) | (1) | 32A(1)
32A(3) | (1) | 32A(1)
32A(3)(a) | (2) | 32A(2)
32A(3)(b) | (2) | 32A(2)
32A(3)(c) | (2) | 32A(2)
32A(3)(d) | (2) | 32A(2)
32A(3)(e) | (2) | 32A(2)
32A(4) | (2)(a) | 32A(2)(a)
32A(5) | (2)(c) | 32A(2)(c)
33 | 2 | Part2
33 | 5 | 5
33 | 46 | 46
33 | 12(2) | 12(2)
33(a) | 6 | 6
33(b) | 7 | 7
33(b) | 2 | Part2
34(2) | 2 | Part2
35(1) | 36 | 36
35(2) | (1) | 35(1)
35(2) | (1)(a) | 35(1)(a)
35(2) | (b) | 35(1)(b)
35(2) | (c) | 35(1)(c)
35(2) | (d) | 35(1)(d)
35(3) | (1)(a) | 35(1)(a)
35(4) | (1)(a) | 35(1)(a)
35(4) | (3) | 35(3)
35(4) | (1)(b) | 35(1)(b)
35(4) | (c) | 35(1)(c)
35(4) | (d) | 35(1)(d)
36(1) | 35 | 35
36(2) | (1) | 36(1)
36(3) | (2)(c) | 36(2)(c)
36(4) | (1) | 36(1)
37 | 36 | 36
38(1)(e) | (2) | 38(2)
38(2)(b) | (1) | 38(1)
38(2)(c) | (1) | 38(1)
38(2)(d) | (1) | 38(1)
38(4) | (2)(a) | 38(2)(a)
38(5)(c) | (a) | 38(5)(a)
38(5)(c) | (b) | 38(5)(b)
39(a) | 29(3) | 29(3)
39(a) | 38(2) | 38(2)
39(b) | 30(11) | 30(11)
42 | 2 | Part2
44(2) | (1) | 44(1)
45(2) | (1) | 45(1)
45(2) | 2 | Part2
45(2) | 11 | 11
45(2) | (4) | 45(4)
45(3)(a) | (1) | 45(1)
45(3)(b) | (1) | 45(1)
45(4) | (2) | 45(2)
47(2) | (1) | 47(1)
47(2)(c) | 11 | 11
47(2)(f) | 41 | 41
48(2) | (1) | 48(1)
48(3) | 3 | Part3"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Public Order and Safety (Special Powers) Act 2018. -/
noncomputable def toPublicOrderAndSafetySpecialPowersAct : Tree Ref := refs% "
10(3)(a) | 11 | 11
14(4)(a) | 11 | 11"

theorem toPublicOrderAndSafetySpecialPowersAct_checked : Checked provisions PublicOrderAndSafetySpecialPowersAct.provisions toPublicOrderAndSafetySpecialPowersAct .nil :=
  checked PublicOrderAndSafetySpecialPowersAct.sorted (by decide +kernel)

/-- To Singapore Armed Forces Act 1972. -/
noncomputable def toSingaporeArmedForcesAct : Tree Ref := refs% "
32A(8) | 201B | 201B"

theorem toSingaporeArmedForcesAct_checked : Checked provisions SingaporeArmedForcesAct.provisions toSingaporeArmedForcesAct .nil :=
  checked SingaporeArmedForcesAct.sorted (by decide +kernel)

/-- To Immigration Act 1959. -/
noncomputable def toImmigrationAct : Tree Ref := refs% "
38(5)(c) | 3 | 3"

theorem toImmigrationAct_checked : Checked provisions ImmigrationAct.provisions toImmigrationAct .nil :=
  checked ImmigrationAct.sorted (by decide +kernel)

/-- To Liquor Control (Supply and Consumption) Act 2015. -/
noncomputable def toLiquorControlSupplyAndConsumptionAct : Tree Ref := refs% "
48(3) | 15(1) | 15(1)"

theorem toLiquorControlSupplyAndConsumptionAct_checked : Checked provisions LiquorControlSupplyAndConsumptionAct.provisions toLiquorControlSupplyAndConsumptionAct .nil :=
  checked LiquorControlSupplyAndConsumptionAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
16(5)(b) | 5(4) | earlierVersion
16(5)(c) | 5(1) | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨547, 264, 0, 2, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toPublicOrderAndSafetySpecialPowersAct.size + toSingaporeArmedForcesAct.size + toImmigrationAct.size + toLiquorControlSupplyAndConsumptionAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toPublicOrderAndSafetySpecialPowersAct_checked
#print axioms toSingaporeArmedForcesAct_checked
#print axioms toImmigrationAct_checked
#print axioms toLiquorControlSupplyAndConsumptionAct_checked

end Law.PublicOrderAct
