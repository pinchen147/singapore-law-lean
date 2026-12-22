import Law
import Tables.PensionsAct
import Tables.ConstitutionOfTheRepublicOfSingapore
/-! Pensions Act 1956. 2020 Revised Edition. 209 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.PensionsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 6(2) | 6(2)
Sch1:4(1) | 14 | 14
Sch1:4(2) | (1) | Sch1:4(1)
Sch1:4(2) | 14 | 14
Sch1:6(2) | (1) | Sch1:6(1)
Sch1:6(3) | (2) | Sch1:6(2)
Sch1:8(2) | (1) | Sch1:8(1)
Sch1:8(2)(b) | (a) | Sch1:8(2)(a)
Sch1:12(3) | (1) | Sch1:12(1)
Sch1:12(3) | (2) | Sch1:12(2)
Sch1:12(3)(a) | 20 | 20
Sch1:12(3)(b) | 11(2)(c) | 11(2)(c)
Sch1:13(1) | (2) | Sch1:13(2)
Sch1:14(2) | (1)(b) | Sch1:14(1)(b)
Sch1:14(3) | (1) | Sch1:14(1)
Sch1:14(6) | (5) | Sch1:14(5)
Sch1:14(6) | (4) | Sch1:14(4)
Sch1:14(7) | (4) | Sch1:14(4)
Sch1:15(3) | (5) | Sch1:15(5)
Sch1:15(6)(a) | (7) | Sch1:15(7)
Sch1:15(7) | (6)(a) | Sch1:15(6)(a)
Sch1:15(8) | (6)(a) | Sch1:15(6)(a)
Sch1:16(1)(a) | (b) | Sch1:16(1)(b)
Sch1:16(2)(b) | 11(2)(e) | 11(2)(e)
Sch1:16(2)(b) | (i) | 11(2)(i)
Sch1:16(2)(b) | (a) | Sch1:16(2)(a)
Sch1:16(2)(b) | 11(4) | 11(4)
Sch1:16(3) | 11(6) | 11(6)
Sch1:17(2) | (3) | Sch1:17(3)
Sch1:17(3) | (2) | Sch1:17(2)
Sch1:18(2) | 14 | 14
Sch1:18(4) | (3) | Sch1:18(3)
Sch1:20(2) | (1) | Sch1:20(1)
Sch1:20(2) | 14 | 14
Sch1:20(7) | (6) | Sch1:20(6)
Sch1:20(9)(b) | (1) | Sch1:20(1)
Sch1:20(11) | (1) | Sch1:20(1)
Sch1:20(11) | (10) | Sch1:20(10)
Sch1:20(11) | (10) | Sch1:20(10)
Sch1:20(11) | (1) | Sch1:20(1)
Sch1:20(13) | (10) | Sch1:20(10)
Sch1:20(13) | (11) | Sch1:20(11)
Sch1:20(13) | (12) | Sch1:20(12)
Sch1:21(1)(c) | 20 | 20
Sch1:21(1)(e) | (d) | Sch1:21(1)(d)
Sch1:21(1)(f) | (e) | Sch1:21(1)(e)
Sch1:21(1)(g) | (d) | Sch1:21(1)(d)
Sch1:21(1)(g) | (e) | Sch1:21(1)(e)
Sch1:21(2) | (1) | Sch1:21(1)
Sch1:21(2)(a) | (1)(h) | Sch1:21(1)(h)
Sch1:21(2)(b) | (1) | Sch1:21(1)
Sch1:21(2)(d) | (1) | Sch1:21(1)
Sch1:21(4)(b) | (1) | Sch1:21(1)
Sch1:21(6) | (5) | Sch1:21(5)
Sch1:21(6) | (1) | Sch1:21(1)
Sch1:21(6)(a) | (d) | Sch1:21(1)(d)
Sch1:21(6)(b) | (e) | Sch1:21(1)(e)
Sch1:21(7) | (5) | Sch1:21(5)
Sch1:21(7) | (6) | Sch1:21(6)
Sch1:22(3)(c) | (a) | Sch1:22(3)(a)
Sch1:22(3)(c) | (b) | Sch1:22(3)(b)
Sch1:22(5) | 20 | 20
Sch1:22(5)(b) | (a) | Sch1:22(5)(a)
Sch1:22(5)(d) | (a) | Sch1:22(5)(a)
Sch1:22(5)(e) | (a) | Sch1:22(5)(a)
Sch1:22(6) | (5) | Sch1:22(5)
Sch1:22(6)(a) | (5)(e) | Sch1:22(5)(e)
Sch1:22(6)(a) | (f) | Sch1:22(5)(f)
Sch1:23(1) | 20 | 20
Sch1:23(1)(b) | 20 | 20
Sch1:23(2)(b) | 20 | 20
Sch1:23(3) | (4) | Sch1:23(4)
Sch1:23(3)(b)(ii) | 20 | 20
Sch1:23(4) | (3)(b) | Sch1:23(3)(b)
Sch1:23(5) | (4) | Sch1:23(4)
Sch1:23(5) | (3)(b) | Sch1:23(3)(b)
Sch1:23(5) | (6) | Sch1:23(6)
Sch1:23(6) | (5) | Sch1:23(5)
Sch1:23(7)(b) | 20 | 20
Sch1:23(8) | (7) | Sch1:23(7)
Sch1:23(9)(b) | 20 | 20
Sch1:23(11) | 20 | 20
Sch1:23(12) | (11) | Sch1:23(11)
Sch1:24(2) | (1) | Sch1:24(1)
Sch1:24(3) | (2) | Sch1:24(2)
Sch1:24(3)(b) | (4) | Sch1:24(4)
Sch1:24(4) | (1) | Sch1:24(1)
Sch1:27(3) | (1) | Sch1:27(1)
Sch1:27(3) | (2) | Sch1:27(2)
Sch2 | 9 | 9
Sch3 | 21(1) | 21(1)
2 | 4 | 4
2(b) | 21 | 21
3(1) | (2) | 3(2)
3(1) | (4) | 3(4)
3(2) | 20 | 20
3(3)(b)(i) | (a) | 3(3)(a)
4(2) | (1) | 4(1)
4(4) | (3) | 4(3)
5(1) | (2) | 5(2)
5(2) | (1) | 5(1)
5(2)(b) | 2 | 2
5(2)(d) | 20 | 20
5(2)(e) | 3(4)(a) | 3(4)(a)
5(3) | (1) | 5(1)
5(4) | (3) | 5(3)
5(5) | (1) | 5(1)
6(2) | First | Sch1
6(2) | (1) | 6(1)
6(7)(b) | (a) | 6(7)(a)
6(7)(c) | (a) | 6(7)(a)
9(d)(i) | Second | Sch2
10 | 9(d)(i) | 9(d)(i)
11(2)(e) | 12 | 12
11(3) | (2) | 11(2)
11(3)(a) | (2)(a) | 11(2)(a)
11(3)(a) | (b) | 11(2)(b)
11(3)(a) | (h) | 11(2)(h)
11(3)(a)(ii) | 20(3) | 20(3)
11(3)(b) | (a) | 11(3)(a)
11(4) | (2)(e) | 11(2)(e)
11(4) | (i) | 11(2)(i)
11(5) | (4) | 11(4)
11(5)(b) | 20(3) | 20(3)
11(6) | (4) | 11(4)
11(6) | (5) | 11(5)
11(6)(b) | (a) | 11(6)(a)
11(6)(c) | (a) | 11(6)(a)
11(7) | (4) | 11(4)
11(7) | (2)(c) | 11(2)(c)
11(7) | (2)(e) | 11(2)(e)
11(7) | 8(2) | 8(2)
12(1) | 11(2)(c) | 11(2)(c)
12(2) | (1) | 12(1)
14(4) | (3) | 14(3)
14(4) | (2) | 14(2)
14(4) | (3) | 14(3)
14(5) | (3) | 14(3)
16(3) | 11(2)(d) | 11(2)(d)
16(3) | (f) | 11(2)(f)
17(4) | (3) | 17(3)
18(2) | (1) | 18(1)
18(3) | (1) | 18(1)
18(3) | 17 | 17
19(2) | (1) | 19(1)
20(1)(a) | 6(3) | 6(3)
20(1)(a)(i) | 11(2)(c) | 11(2)(c)
20(1)(a)(ii) | (i) | 20(1)(a)(i)
20(1)(c) | 6(3) | 6(3)
20(1)(c) | 11(2)(c) | 11(2)(c)
20(2)(b) | 11(4) | 11(4)
20(2)(c) | 6(3) | 6(3)
20(3) | (2) | 20(2)
20(3) | 11(4) | 11(4)
20(4) | 11(2)(c) | 11(2)(c)
20(4) | 11(6) | 11(6)
20(4) | 6(3) | 6(3)
20(4) | 11(2)(c) | 11(2)(c)
20(4) | 6(3) | 6(3)
21(1) | Third | Sch3
21(2) | (1) | 21(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Constitution of the Republic of Singapore. -/
noncomputable def toConstitutionOfTheRepublicOfSingapore : Tree Ref := refs% "
8(2) | 113 | 113"

theorem toConstitutionOfTheRepublicOfSingapore_checked : Checked provisions ConstitutionOfTheRepublicOfSingapore.provisions toConstitutionOfTheRepublicOfSingapore .nil :=
  checked ConstitutionOfTheRepublicOfSingapore.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
Sch1:19 | regulations 20 | subsidiary
Sch1:5 | regulation 8 | subsidiary
Sch1:5(g) | regulation 25 | subsidiary
Sch1:6(2)(a) | regulation 17 | subsidiary
Sch1:8(2)(b) | regulation 6(2) | subsidiary
Sch1:10(1) | 12 | earlierVersion
Sch1:10(2) | 12 | earlierVersion
Sch1:12(3)(b) | regulation 20 | subsidiary
Sch1:15(1)(a)(ii) | regulation 16 | subsidiary
Sch1:15(1)(a)(iii) | regulation 16 | subsidiary
Sch1:15(1)(b)(ii) | regulation 16 | subsidiary
Sch1:15(4) | regulation 16 | subsidiary
Sch1:15(6) | regulation 16 | subsidiary
Sch1:15(7) | regulation 16 | subsidiary
Sch1:16(1) | regulation 15(1)(a)(ii) | subsidiary
Sch1:16(2) | regulation 15(1)(a)(iii) | subsidiary
Sch1:18(2) | regulation 4 | subsidiary
Sch1:18(4) | regulations 20 | subsidiary
Sch1:19 | regulations 20 | subsidiary
Sch1:20(4) | regulation 4 | subsidiary
Sch1:20(4) | regulation 26 | subsidiary
Sch1:20(5) | regulation 4 | subsidiary
Sch1:20(5) | regulation 26 | subsidiary
Sch1:21(5) | regulation 20(12) | subsidiary
Sch1:21(8)(b) | regulations 22 | subsidiary
Sch1:23(1) | regulation 22(5) | subsidiary
Sch1:23(2) | regulation 22(3) | subsidiary
Sch1:23(3) | regulation 22 | subsidiary
Sch1:23(3)(a) | regulation 22(5) | subsidiary
Sch1:23(4) | regulation 4 | subsidiary
Sch1:23(5) | regulation 22(5) | subsidiary
Sch1:23(7) | regulation 22 | subsidiary
Sch1:23(8) | regulation 26 | subsidiary
Sch1:23(9) | regulation 22(3) | subsidiary
Sch1:23(10) | regulation 22(4) | subsidiary
Sch1:24(4) | Regulation 14 | subsidiary
Sch1:27(1) | regulation 24 | subsidiary
Sch1:29 | Regulation 22 | subsidiary
Sch1:29 | Regulation 27 | subsidiary
Sch1:5(a) | regulation 24 | subsidiary
Sch3 | 78 | treaty
Sch3 | 57 | treaty
3(3) | 2 | notHeld
3(4)(b) | 3 | otherDocument
3(4)(b) | 4 | otherDocument
6(7)(a) | 12 | earlierVersion
9(d)(ii) | Rules 1954 | subsidiary"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨434, 162, 0, 47, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toConstitutionOfTheRepublicOfSingapore.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toConstitutionOfTheRepublicOfSingapore_checked

end Law.PensionsAct
