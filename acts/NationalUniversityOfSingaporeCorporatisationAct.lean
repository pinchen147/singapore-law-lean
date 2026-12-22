import Law
import Tables.NationalUniversityOfSingaporeCorporatisationAct
import Tables.CentralProvidentFundAct
import Tables.LandTitlesAct
import Tables.RegistrationOfDeedsAct
/-! National University of Singapore (Corporatisation) Act 2005. 2020 Revised Edition. 140 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.NationalUniversityOfSingaporeCorporatisationAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 18(3) | 18(3)
Sch1 | (5) | 18(5)
Sch1 | (6) | 18(6)
Sch1 | (7) | 18(7)
Sch1:1(1)(a) | 5(b) | Sch1:5(b)
Sch1:1(1)(b) | 18 | Sch1:18
Sch1:1(1)(b) | 19 | Sch1:19
Sch1:1(1)(c) | 33 | Sch1:33
Sch1:1(1)(c) | 40 | Sch1:40
Sch1:1(1)(d) | 25(1) | Sch1:25(1)
Sch1:1(1)(e) | 37 | Sch1:37
Sch1:1(1)(e) | 44 | Sch1:44
Sch1:1(1)(e) | 2 | Sch1:2
Sch1:1(1)(e) | V | Sch1:PartV
Sch1:1(1)(e) | V | Sch1:PartV
Sch1:3(d) | 2(b) | Sch1:2(b)
Sch1:4 | 3 | Sch1:3
Sch1:4(a) | 3(a) | Sch1:3(a)
Sch1:4(b) | 3(c) | Sch1:3(c)
Sch1:5(a) | V | Sch1:PartV
Sch1:5(a) | 15 | Sch1:15
Sch1:5(b) | V | Sch1:PartV
Sch1:5(b)(ii) | 15 | Sch1:15
Sch1:6 | 5 | Sch1:5
Sch1:6 | 5 | Sch1:5
Sch1:6 | 13(b) | Sch1:13(b)
Sch1:6 | 22 | Sch1:22
Sch1 | V | Sch1:PartV
Sch1:7 | V | Sch1:PartV
Sch1:9(1) | V | Sch1:PartV
Sch1:9(2) | V | Sch1:PartV
Sch1:12 | 11(2) | Sch1:11(2)
Sch1:12(b) | 13(b) | Sch1:13(b)
Sch1:12(c) | 11(1)(b) | Sch1:11(1)(b)
Sch1:12(c) | 20 | Sch1:20
Sch1:13(b) | 18 | Sch1:18
Sch1:13(b) | 5(b) | Sch1:5(b)
Sch1:14 | 13 | Sch1:13
Sch1:14 | 32(2) | Sch1:32(2)
Sch1:16 | 15 | Sch1:15
Sch1:17 | 13(b) | Sch1:13(b)
Sch1:17 | 22 | Sch1:22
Sch1:18 | 13(b) | Sch1:13(b)
Sch1:19 | V | Sch1:PartV
Sch1:19 | 5(b) | Sch1:5(b)
Sch1:19 | V | Sch1:PartV
Sch1:19 | 22 | Sch1:22
Sch1:20 | 11(1)(b) | Sch1:11(1)(b)
Sch1 | V | Sch1:PartV
Sch1:22 | 5(b) | Sch1:5(b)
Sch1:25(2) | (1) | Sch1:25(1)
Sch1:26 | 25(1) | Sch1:25(1)
Sch1:27 | 25(1) | Sch1:25(1)
Sch1:28 | 25(1) | Sch1:25(1)
Sch1:30(c) | V | Sch1:PartV
Sch1:30(e) | V | Sch1:PartV
Sch1:30(f) | (e) | Sch1:30(e)
Sch1:30(g) | (e) | Sch1:30(e)
Sch1:30(h) | (e) | Sch1:30(e)
Sch1:31(d) | 30 | Sch1:30
Sch1:32(2) | (1) | Sch1:32(1)
Sch1:32(2) | V | Sch1:PartV
Sch1:33 | V | Sch1:PartV
Sch1:34 | 33 | Sch1:33
Sch1:35 | 11(1)(b) | Sch1:11(1)(b)
Sch1:35 | 34 | Sch1:34
Sch1:36 | V | Sch1:PartV
Sch1:36 | 33 | Sch1:33
Sch1:38 | 34 | Sch1:34
Sch1:38 | 35 | Sch1:35
Sch1:38 | 36 | Sch1:36
Sch1:39(1) | 34 | Sch1:34
Sch1:39(1) | 35 | Sch1:35
Sch1:39(1) | V | Sch1:PartV
Sch1:39(1) | 36 | Sch1:36
Sch1:39(2) | 37 | Sch1:37
Sch1:39(2) | V | Sch1:PartV
Sch1:40 | V | Sch1:PartV
Sch1:41 | 40 | Sch1:40
Sch1:42 | 11(1)(b) | Sch1:11(1)(b)
Sch1:42 | 41 | Sch1:41
Sch1:43 | 40 | Sch1:40
Sch1:45 | 41 | Sch1:41
Sch1:45 | 42 | Sch1:42
Sch1:45 | 43 | Sch1:43
Sch1:46 | 41 | Sch1:41
Sch1:46 | 43 | Sch1:43
Sch1:47 | 46 | Sch1:46
Sch1:48 | 47 | Sch1:47
Sch1:48(a) | V | Sch1:PartV
Sch1:48(b)(i) | V | Sch1:PartV
Sch1:48(b)(ii) | V | Sch1:PartV
Sch2 | 20 | 20
Sch2:2(a) | 1(a) | Sch2:1(a)
Sch2:2(b) | 1(b) | Sch2:1(b)
5(2) | (1) | 5(1)
7(2) | (1) | 7(1)
7(2) | (1)(a) | 7(1)(a)
7(2) | (e) | 7(1)(e)
7(3) | (1) | 7(1)
8(2) | (1) | 8(1)
9(2)(a) | 8 | 8
9(4) | (2) | 9(2)
10(2) | (1) | 10(1)
12(2) | (1) | 12(1)
12(3) | (1) | 12(1)
12(4) | (1) | 12(1)
12(5) | (1) | 12(1)
13(2) | (1) | 13(1)
14(1) | 13 | 13
16(1)(a) | 13 | 13
16(3) | (2) | 16(2)
18(3) | First | Sch1
18(5) | First | Sch1
18(6) | First | Sch1
18(7) | First | Sch1
18(7) | (4)(b) | 18(4)(b)
20 | Second | Sch2"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Central Provident Fund Act 1953. -/
noncomputable def toCentralProvidentFundAct : Tree Ref := refs% "
Sch1:1(1)(e) | 2(1) | 2(1)
Sch1:5(b)(i) | 15(6) | 15(6)
Sch1:5(b)(ii) | 15(6) | 15(6)
Sch1:48(b)(ii) | 15(6) | 15(6)"

theorem toCentralProvidentFundAct_checked : Checked provisions CentralProvidentFundAct.provisions toCentralProvidentFundAct .nil :=
  checked CentralProvidentFundAct.sorted (by decide +kernel)

/-- To Land Titles Act 1993. -/
noncomputable def toLandTitlesAct : Tree Ref := refs% "
Sch1:26 | 145 | 145
Sch1:27 | 56(1) | 56(1)
12(6) | 145 | 145
12(7) | 56(1) | 56(1)"

theorem toLandTitlesAct_checked : Checked provisions LandTitlesAct.provisions toLandTitlesAct .nil :=
  checked LandTitlesAct.sorted (by decide +kernel)

/-- To Registration of Deeds Act 1988. -/
noncomputable def toRegistrationOfDeedsAct : Tree Ref := refs% "
Sch1:28 | 4 | 4
12(8) | 4 | 4"

theorem toRegistrationOfDeedsAct_checked : Checked provisions RegistrationOfDeedsAct.provisions toRegistrationOfDeedsAct .nil :=
  checked RegistrationOfDeedsAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
Sch1:1(1) | 19E | otherDocument
Sch1:1(1)(e) | 8(a) | otherDocument
Sch1:1(1)(e) | 11(ii) | otherDocument
Sch1:1(1)(e) | 13(i) | otherDocument
Sch1:1(1)(e) | 5 | otherDocument
Sch1:11(1)(b) | 13 | otherDocument
Sch1:13(b) | 11(i) | otherDocument
Sch1:30(b) | 19E | otherDocument
Sch1:32(2) | 7 | otherDocument
18(4)(a) | 15 | notHeld
18(4)(a) | Second | notHeld"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

/-- Not settled by the words as printed, so not looked up. -/
noncomputable def unclear : Tree Aside := aside% "
Sch1:1(1)(e) | V | unclearAct"

theorem unclear_placed : Placed provisions unclear := placed (by decide +kernel)

def counts : Counts := ⟨210, 128, 0, 11, 1⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toCentralProvidentFundAct.size + toLandTitlesAct.size + toRegistrationOfDeedsAct.size, 0, outside.size, unclear.size⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toCentralProvidentFundAct_checked
#print axioms toLandTitlesAct_checked
#print axioms toRegistrationOfDeedsAct_checked

end Law.NationalUniversityOfSingaporeCorporatisationAct
