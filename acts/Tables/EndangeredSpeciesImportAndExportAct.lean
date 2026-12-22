import Law
/-! Endangered Species (Import and Export) Act 2006. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.EndangeredSpeciesImportAndExportAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (31 files). -/
def source : String := "78d4cdb865044a620de76dbe3f40ac59858f174392d0f5aad16cd15209d99a48"

noncomputable def provisions : Table := table% "
Sch Sch:Part1 Sch:Part2 Sch:1 Sch:2 Sch:2(a) Sch:2(b) Sch:3 Sch:4 Sch:5 Sch:5(a) Sch:5(b) Sch:6 Sch:7 Sch:8
Sch:8(a) Sch:8(b) Sch:9 Sch:10 Sch:11 Sch:12 Sch:12(a) Sch:12(b) Sch:12(c) Sch:12(d) Sch:12(e) Sch:12(f)
Sch:12(g) Sch:12(h) Sch:12(i) Sch:12(j) Sch:13 Sch:14 Sch:15 Sch:16 Sch:17 Sch:18 Sch:19 Sch:20 Sch:21 Sch:22
Sch:23 Sch:24 Sch:25 Sch:26 Sch:27 Sch:28 Sch:29 Sch:30 Sch:31 Sch:32 Sch:33 Sch:34 Sch:35 Sch:36 Sch:37
Sch:38 Sch:39 Sch:40 Sch:41 Sch:42 Sch:43 Sch:44 Sch:45 Sch:46 Sch:47 Sch:47A Sch:47B Sch:47C Sch:47D Sch:47E
Sch:47F Sch:47G Sch:47H Sch:47I Sch:48 Sch:49 Sch:50 Sch:51 Sch:52 Sch:53 Sch:54 Sch:55 Sch:5A Sch:6A Sch:11A
Sch:16A Sch:2A Sch:8A Sch:3(a) Sch:3(b) Sch:3(b)(i) Sch:3(b)(ii) Sch:3(c) Sch:3(d) Sch:3(e) Sch:3(f) Sch:3(g)
Sch:3(g)(i) Sch:3(g)(ii) Sch:3(g)(iii) Sch:3(g)(iv) Sch:3(g)(v) Sch:3(g)(vi) Sch:3(g)(vii) Sch:3(h) Sch:26A
Sch:1A Sch:1B Sch:1C Sch:1D Sch:1E Sch:1F Sch:1G Sch:2B Sch:7A Sch:10A Sch:10B Sch:10C Sch:10D Sch:10E Sch:10F
Sch:10G Sch:10H Sch:10I Sch:10J Sch:10K Sch:10L Sch:10M Sch:10N Sch:10O Sch:3A Sch:4A Sch:7B Sch:2(b)(i)
Sch:2(b)(ii) Sch:2(c) Sch:2(d) Sch:2(e) Sch:2(f) 1 2 2(1) 2(1)(a) 2(1)(b) 2(1)(c) 2(2) 2(2)(a) 2(2)(b) 2(2)(c)
3 3(1) 3(2) 3(2)(a) 3(2)(b) 3(2)(c) 3(2)(d) 3(3) 3(4) 3(5) 3(6) 4 4(1) 4(2) 4(3) 5 5(1) 5(1)(a) 5(1)(b) 5(2) 6
6(1) 6(1)(a) 6(1)(b) 6(2) 7 7(1) 7(2) 7(2)(a) 7(2)(b) 8 8(1) 8(1)(a) 8(1)(b) 8(2) 8(3) 8(4) 9 9(a) 9(b) 9(c)
9(d) 9(e) 9(f) 10 10(1) 10(1)(a) 10(1)(b) 10(1)(c) 10(1)(d) 10(1)(e) 10(2) 10(2)(a) 10(2)(b) 10(3) 10(4) 10(5)
10(5)(a) 10(5)(b) 10(5)(c) 10(5)(d) 10(6) 11 11(1) 11(1)(a) 11(1)(b) 11(1)(c) 11(2) 11(3) 11(3)(a) 11(3)(b)
11(3)(c) 11(3)(d) 11(4) 11(4)(a) 11(4)(b) 11(4)(c) 11(4)(d) 12 12(1) 12(2) 12(3) 12(4) 12(5) 12(6) 12(6)(a)
12(6)(b) 12(6)(c) 13 13(1) 13(2) 13(3) 13(4) 13(5) 13(5)(a) 13(5)(a)(i) 13(5)(a)(ii) 13(5)(b) 13(5)(b)(i)
13(5)(b)(ii) 13(5)(b)(iii) 13(5)(b)(iv) 14 14(1) 14(2) 14(3) 15 15(1) 15(2) 15(2)(a) 15(2)(b) 15(3) 15(4)
15(5) 15(6) 15(7) 15(8) 15(9) 15(10) 15(10)(a) 15(10)(b) 15(11) 15(11)(a) 15(11)(b) 15(12) 16 16(a) 16(b) 17
17(1) 17(1)(a) 17(1)(b) 17(2) 17(2)(a) 17(2)(b) 18 19 20 20(1) 20(1)(a) 20(1)(b) 20(2) 20(3) 20(3)(a) 20(3)(b)
20(4) 20(4)(a) 20(4)(b) 20(5) 20(5)(a) 20(5)(b) 20(6) 21 21(1) 21(2) 22 23 24 24(1) 24(2) 25 25(1) 25(2) 25(3)
25(4) 26 26(1) 26(2) 26(3) 26(3)(a) 26(3)(b) 26(3)(c) 27 27(1) 27(1)(a) 27(1)(b) 27(1)(c) 27(1)(d) 27(1)(d)(i)
27(1)(d)(ii) 27(2) 27(3) 27(4) 28 29 29(1) 29(1)(a) 29(1)(b) 29(1)(c) 29(1)(d) 29(1)(e) 29(1)(f) 29(1)(g)
29(2) 29(2)(a) 29(2)(b) 30 Part1 Part2 Part3 Part4"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.EndangeredSpeciesImportAndExportAct
