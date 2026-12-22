import Law
import Tables.MedicinesAct
import Tables.PoisonsAct
import Tables.HealthSciencesAuthorityAct
import Tables.AnimalsAndBirdsAct
import Tables.NationalParksBoardAct
import Tables.MedicinesAdvertisementAndSaleAct
/-! Medicines Act 1975. 2020 Revised Edition. 226 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.MedicinesAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 51(1)(a) | 51(1)(a)
Sch1 | 51(4)(a) | 51(4)(a)
Sch2 | 76(2) | 76(2)
1(2) | 76 | 76
2(1)(b) | 4(1) | 4(1)
2(1)(b) | (a) | 2(1)(a)
2(1)(a) | (b) | 2(1)(b)
2(1)(b) | 5 | 5
2(1)(b) | 6 | 6
2(1)(b) | (2) | 2(2)
2(1)(b) | (2) | 2(2)
2(2)(b) | (a) | 2(2)(a)
3(3) | (1) | 3(1)
3(3)(c) | (a) | 3(3)(a)
3(3)(c) | (b) | 3(3)(b)
3(3)(c) | (c) | 3(3)(c)
3(5) | (1) | 3(1)
3(5) | (4) | 3(4)
3(5) | (1) | 3(1)
3(5) | (1) | 3(1)
4(1)(a) | (b) | 4(1)(b)
5(5) | (4) | 5(4)
5(5)(b) | (a) | 5(5)(a)
6(1) | 5 | 5
7(1) | 5 | 5
7(1) | 6 | 6
7(2) | (1) | 7(1)
7(2) | 5 | 5
7(2) | 6 | 6
7(2)(b) | (1)(a) | 7(1)(a)
7(2)(b) | (a) | 7(2)(a)
7(3) | 5 | 5
7(3) | 6 | 6
7(4) | (1) | 7(1)
7(4) | (2) | 7(2)
7(4) | (3) | 7(3)
7(5) | (4) | 7(4)
8(1) | 5 | 5
8(1) | 6 | 6
9(a) | 5 | 5
9(a) | 6 | 6
9(b) | 5 | 5
9(b) | 6 | 6
10(3) | (1) | 10(1)
12A(4) | (2) | 12A(2)
12A(4) | (3) | 12A(3)
12A(5) | (3)(a) | 12A(3)(a)
12A(6)(a) | (5)(a) | 12A(5)(a)
12A(7) | (1) | 12A(1)
12A(7) | (2) | 12A(2)
14(3)(a) | (2) | 14(2)
14(4) | (1) | 14(1)
14(4) | (2) | 14(2)
14(4) | (3) | 14(3)
15(2) | 12 | 12
16(1) | (5) | 16(5)
16(2) | (1) | 16(1)
16(3) | (1) | 16(1)
16(3)(b) | 12A(2) | 12A(2)
16(3)(b) | 20 | 20
16(6) | (3) | 16(3)
17 | 16 | 16
18(a) | 5 | 5
18(a) | 6 | 6
18(b) | 5 | 5
18(b) | 6 | 6
19A(2) | 19B | 19B
19A(2)(b)(ii) | 4(2) | 4(2)
19B(1) | 19A | 19A
19B(1)(c)(iv) | 73 | 73
19B(2) | (1)(a)(i) | 19B(1)(a)(i)
19C(2) | (1) | 19C(1)
20(1) | 21 | 21
20(1) | 5 | 5
20(1) | 6 | 6
20(2) | 5 | 5
20(3) | 11 | 11
20(3) | 12A(2) | 12A(2)
20(3) | 19 | 19
20(4) | 12A(3) | 12A(3)
20(5) | 19(2) | 19(2)
20(6) | (1) | 20(1)
20(6) | (2) | 20(2)
20(6) | (3) | 20(3)
20(6) | (4) | 20(4)
20(7) | (5) | 20(5)
21(1) | 20 | 20
21(2) | 20 | 20
27(1) | 24 | 24
28(1) | 24 | 24
28(1) | 27 | 27
28(2) | (1) | 28(1)
28(3) | 27 | 27
29(3)(a) | (2)(a) | 29(2)(a)
29(3)(a) | (b) | 29(2)(b)
29(3)(a) | (2)(a) | 29(2)(a)
29(3)(a) | (b) | 29(2)(b)
29(3)(b) | (2)(a) | 29(2)(a)
29(4) | (3)(a) | 29(3)(a)
32(3) | (1) | 32(1)
32(4) | (1) | 32(1)
32(5) | (1) | 32(1)
32(5) | (4) | 32(4)
32(5)(a) | (b) | 32(5)(b)
32(5)(b) | (1) | 32(1)
33(3) | (1) | 33(1)
33(3) | (2) | 33(2)
33(6)(a) | (4) | 33(4)
33(7) | (4) | 33(4)
33(7) | (5) | 33(5)
33(7) | (6) | 33(6)
34(2) | (1) | 34(1)
35(1) | 24 | 24
35(1) | 26 | 26
35(1) | 29 | 29
35(1) | 31 | 31
35(1) | 32 | 32
35(1) | 33 | 33
35(1) | 30 | 30
35(2) | 30 | 30
35(3) | (1) | 35(1)
35(3) | (2) | 35(2)
35(4) | 25 | 25
44(2) | (1) | 44(1)
44(4) | (1) | 44(1)
44(4) | (2) | 44(2)
44(4) | (3) | 44(3)
45(2) | (1) | 45(1)
45(3) | (1) | 45(1)
45(3) | (2) | 45(2)
46(2) | (1) | 46(1)
47(2) | (1) | 47(1)
47(3) | (1) | 47(1)
48 | 44(2) | 44(2)
48 | (3) | 44(3)
48 | (4) | 44(4)
48 | 45(2) | 45(2)
48 | (3) | 45(3)
48 | 46(2) | 46(2)
48 | 47(3) | 47(3)
49(2) | (1) | 49(1)
49(3) | 52 | 52
49(4) | (2)(a) | 49(2)(a)
49(4) | (b) | 49(2)(b)
50(2) | 2 | Part2
50(4) | (2) | 50(2)
50(4)(b) | (3)(a) | 50(3)(a)
50(4)(b) | (b) | 50(3)(b)
50(4)(b) | (c) | 50(3)(c)
50(5)(a) | (1) | 50(1)
50(5)(a) | (3) | 50(3)
50(5)(b) | (2) | 50(2)
50(5)(b) | (4) | 50(4)
50(8) | (2) | 50(2)
51(1)(a) | First | Sch1
51(2) | (1) | 51(1)
51(3) | (1) | 51(1)
51(4)(a) | First | Sch1
51(4)(b) | (1) | 51(1)
52(1)(c) | (b) | 52(1)(b)
52(2) | (1) | 52(1)
54(2) | (1) | 54(1)
56(2) | (1) | 56(1)
56(2) | 2 | Part2
57(2) | (1) | 57(1)
57(3) | (1) | 57(1)
57(3)(b) | (a) | 57(3)(a)
57(6) | (4) | 57(4)
58(1) | 56 | 56
58(2)(b) | 57 | 57
58(3) | (2)(c) | 58(2)(c)
62(1)(a) | 56 | 56
64(3) | 31 | 31
64(3) | 33 | 33
64(3) | 44 | 44
64(3) | 47 | 47
64(3) | 50 | 50
64(3) | 52 | 52
65(2) | 31(b) | 31(b)
65(2) | 32 | 32
65(2) | 33 | 33
65(2) | 44 | 44
65(2) | 47 | 47
66(1) | 65(1) | 65(1)
66(2) | 65 | 65
69(1)(a) | 24 | 24
69(1)(a) | 25 | 25
69(1)(b) | 31(b) | 31(b)
69(1)(b) | (a) | 69(1)(a)
69(3) | (2) | 69(2)
69(3) | 31(b) | 31(b)
69(3) | 44(2) | 44(2)
69(3) | (4) | 44(4)
69(3) | 46(2) | 46(2)
69(3) | 47(3) | 47(3)
69(4) | 45(2) | 45(2)
69(4) | (3) | 45(3)
72A | 72 | 72
74(2) | (1) | 74(1)
77(2) | (1) | 77(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Poisons Act 1938. -/
noncomputable def toPoisonsAct : Tree Ref := refs% "
Sch2 | 6 | 6
Sch2:(a) | (1)(a)(iv) | 6(1)(a)(iv)
Sch2:(b) | (1)(a)(v) | 6(1)(a)(v)
Sch2:(c) | (3)(a) | 6(3)(a)
Sch2:2 | 7 | 7
Sch2:3 | 9(3) | 9(3)
Sch2:4 | 11(1) | 11(1)
Sch2:5 | 17(1) | 17(1)
Sch2:5 | 7 | 7
Sch2:6 | 21(1) | 21(1)
Sch2:7 | 21 | 21
76(2) | Second | Sch2"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def toPoisonsActMissing : Tree Ref := refs% "
Sch2:5 | 17(1) | 17(1) | text being amended
Sch2:6 | 21(1) | 21(1) | text being amended
Sch2:7 | 21 | 21 | text being amended
76(2) | Second | Sch2 | text being amended"

theorem toPoisonsAct_checked : Checked provisions PoisonsAct.provisions toPoisonsAct toPoisonsActMissing :=
  checked PoisonsAct.sorted (by decide +kernel)

/-- To Health Sciences Authority Act 2001. -/
noncomputable def toHealthSciencesAuthorityAct : Tree Ref := refs% "
2(1) | 15 | 15"

theorem toHealthSciencesAuthorityAct_checked : Checked provisions HealthSciencesAuthorityAct.provisions toHealthSciencesAuthorityAct .nil :=
  checked HealthSciencesAuthorityAct.sorted (by decide +kernel)

/-- To Animals and Birds Act 1965. -/
noncomputable def toAnimalsAndBirdsAct : Tree Ref := refs% "
2(1)(b) | 53(1) | 53(1)
4(1)(b) | 3(1) | 3(1)
7(5) | 54 | 54"

theorem toAnimalsAndBirdsAct_checked : Checked provisions AnimalsAndBirdsAct.provisions toAnimalsAndBirdsAct .nil :=
  checked AnimalsAndBirdsAct.sorted (by decide +kernel)

/-- To National Parks Board Act 1996. -/
noncomputable def toNationalParksBoardAct : Tree Ref := refs% "
72A(b) | 3 | 3"

theorem toNationalParksBoardAct_checked : Checked provisions NationalParksBoardAct.provisions toNationalParksBoardAct .nil :=
  checked NationalParksBoardAct.sorted (by decide +kernel)

/-- To Medicines (Advertisement and Sale) Act 1955. -/
noncomputable def toMedicinesAdvertisementAndSaleAct : Tree Ref := refs% "
76(1) | Second | Sch2"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def toMedicinesAdvertisementAndSaleActMissing : Tree Ref := refs% "
76(1) | Second | Sch2 | text being amended"

theorem toMedicinesAdvertisementAndSaleAct_checked : Checked provisions MedicinesAdvertisementAndSaleAct.provisions toMedicinesAdvertisementAndSaleAct toMedicinesAdvertisementAndSaleActMissing :=
  checked MedicinesAdvertisementAndSaleAct.sorted (by decide +kernel)

/-- Not settled by the words as printed, so not looked up. -/
noncomputable def unclear : Tree Aside := aside% "
Sch2:4(a) | (c) | quotedText
Sch2:4(b) | (d) | quotedText
Sch2:6(a) | (i) | quotedText
Sch2:6(a) | (c) | quotedText
Sch2:6(b) | (ii) | quotedText
Sch2:6(b) | (c) | quotedText
Sch2:6(c) | (g) | quotedText
Sch2:6(c) | (i) | quotedText"

theorem unclear_placed : Placed provisions unclear := placed (by decide +kernel)

def counts : Counts := ⟨545, 218, 5, 0, 8⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toPoisonsAct.size + toHealthSciencesAuthorityAct.size + toAnimalsAndBirdsAct.size + toNationalParksBoardAct.size + toMedicinesAdvertisementAndSaleAct.size, toPoisonsActMissing.size + toMedicinesAdvertisementAndSaleActMissing.size, 0, unclear.size⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toPoisonsAct_checked
#print axioms toHealthSciencesAuthorityAct_checked
#print axioms toAnimalsAndBirdsAct_checked
#print axioms toNationalParksBoardAct_checked
#print axioms toMedicinesAdvertisementAndSaleAct_checked

end Law.MedicinesAct
