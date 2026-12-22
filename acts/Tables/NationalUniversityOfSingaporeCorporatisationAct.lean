import Law
/-! National University of Singapore (Corporatisation) Act 2005. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.NationalUniversityOfSingaporeCorporatisationAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (22 files). -/
def source : String := "4dfa80c8395925de2380dd58d40ce49bf1718a7b1fa0c904f7036f229a7bc512"

noncomputable def provisions : Table := table% "
Sch1 Sch1:1 Sch1:1(1) Sch1:1(1)(a) Sch1:1(1)(b) Sch1:1(1)(c) Sch1:1(1)(d) Sch1:1(1)(e) Sch1:1(2) Sch1:1(2)(a)
Sch1:1(2)(b) Sch1:1(2)(b)(i) Sch1:1(2)(b)(ii) Sch1:1(2)(b)(iii) Sch1:1(2)(b)(iv) Sch1:2 Sch1:2(a) Sch1:2(b)
Sch1:3 Sch1:3(a) Sch1:3(a)(i) Sch1:3(a)(ii) Sch1:3(b) Sch1:3(c) Sch1:3(d) Sch1:4 Sch1:4(a) Sch1:4(b) Sch1:5
Sch1:5(a) Sch1:5(b) Sch1:5(b)(i) Sch1:5(b)(ii) Sch1:6 Sch1:PartV Sch1:7 Sch1:8 Sch1:9 Sch1:9(1) Sch1:9(2)
Sch1:10 Sch1:11 Sch1:11(1) Sch1:11(1)(a) Sch1:11(1)(b) Sch1:11(2) Sch1:12 Sch1:12(a) Sch1:12(b) Sch1:12(c)
Sch1:13 Sch1:13(a) Sch1:13(b) Sch1:13(c) Sch1:14 Sch1:15 Sch1:16 Sch1:17 Sch1:18 Sch1:19 Sch1:20 Sch1:21
Sch1:22 Sch1:23 Sch1:24 Sch1:25 Sch1:25(1) Sch1:25(2) Sch1:26 Sch1:27 Sch1:28 Sch1:29 Sch1:30 Sch1:30(a)
Sch1:30(b) Sch1:30(c) Sch1:30(d) Sch1:30(e) Sch1:30(f) Sch1:30(g) Sch1:30(h) Sch1:31 Sch1:31(a) Sch1:31(b)
Sch1:31(c) Sch1:31(d) Sch1:32 Sch1:32(1) Sch1:32(2) Sch1:33 Sch1:34 Sch1:35 Sch1:36 Sch1:37 Sch1:38 Sch1:39
Sch1:39(1) Sch1:39(2) Sch1:40 Sch1:41 Sch1:42 Sch1:43 Sch1:44 Sch1:45 Sch1:46 Sch1:47 Sch1:48 Sch1:48(a)
Sch1:48(b) Sch1:48(b)(i) Sch1:48(b)(ii) Sch1:49 Sch2 Sch2:1 Sch2:1(a) Sch2:1(b) Sch2:1(c) Sch2:2 Sch2:2(a)
Sch2:2(b) Sch2:2(c) Sch2:3 Sch2:4 1 2 2(1) 2(2) 2(2)(a) 2(2)(b) 3 4 4(1) 4(2) 4(3) 5 5(1) 5(2) 6 6(1) 6(2) 7
7(1) 7(1)(a) 7(1)(b) 7(1)(c) 7(1)(d) 7(1)(e) 7(2) 7(3) 8 8(1) 8(2) 9 9(1) 9(2) 9(2)(a) 9(2)(b) 9(3) 9(4) 10
10(1) 10(2) 11 11(1) 11(2) 12 12(1) 12(2) 12(3) 12(4) 12(5) 12(6) 12(7) 12(8) 12(9) 12(10) 12(11) 12(11)(a)
12(11)(b) 13 13(1) 13(2) 14 14(1) 14(2) 15 16 16(1) 16(1)(a) 16(1)(b) 16(2) 16(3) 17 18 18(1) 18(2) 18(3)
18(4) 18(4)(a) 18(4)(b) 18(5) 18(6) 18(7) 19 20 PartV Part1 Part2 Part3 Part4"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.NationalUniversityOfSingaporeCorporatisationAct
