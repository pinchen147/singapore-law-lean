import Law
/-! Accounting Standards Act 2007. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.AccountingStandardsAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (15 files). -/
def source : String := "ad6bdcb5d879870edd6661b5172e6d7936a1fe64a05bb9f9f5df52f57bb2adaa"

noncomputable def provisions : Table := table% "
Sch Sch:1 Sch:2 Sch:3 Sch:4 Sch:5 Sch:6 Sch:7 Sch:8 Sch:9 Sch:10 Sch:11 Sch:12 Sch:13 Sch:14 Sch:15 Sch:16
Sch:17 Sch:18 Sch:19 Sch:20 Sch:21 Sch:22 Sch:23 Sch:24 Sch:25 Sch:26 Sch:27 Sch:28 Sch:29 Sch:30 Sch:31
Sch:32 Sch:33 Sch:34 Sch:35 Sch:36 Sch:37 Sch:38 Sch:39 Sch:40 Sch:41 Sch:42 Sch:43 Sch:44 Sch:45 Sch:46
Sch:47 Sch:48 Sch:49 Sch:50 Sch:51 Sch:52 Sch:53 Sch:54 Sch:55 Sch:56 Sch:57 Sch:58 Sch:59 Sch:60 Sch:61
Sch:62 Sch:63 1 2 2(a) 2(b) 2(c) 3 3(1) 3(1)(a) 3(1)(b) 3(2) 3(2)(a) 3(2)(b) 4 4(1) 4(1)(a) 4(1)(b) 4(2) 4(3)
4(4) 4(5) 4(6) 4(7) 5 5(1) 5(2) 5(3) 5(3)(a) 5(3)(b) 5(4) 6 6(1) 6(2) 6(3) 6(3)(a) 6(3)(b) 6(4) 6(5) 7 8 8(1)
8(1)(a) 8(1)(b) 8(1)(c) 8(1)(d) 8(2) 8(3) 8(4) 9 9(1) 9(1)(a) 9(1)(a)(i) 9(1)(a)(ii) 9(1)(a)(iii) 9(1)(a)(iv)
9(1)(a)(v) 9(1)(b) 9(2) 9(2)(a) 9(2)(b) 9(2)(c) 9(3) 10 10(1) 10(1)(a) 10(1)(b) 10(1)(b)(i) 10(1)(b)(ii)
10(1)(b)(iii) 10(1)(c) 10(2) 10(3) 10(3)(a) 10(3)(b) 10(3)(b)(i) 10(3)(i) 10(3)(b)(ii) 10(3)(ii) 11 11(1)
11(1)(a) 11(1)(b) 11(2) 11(3) 11(3)(a) 11(3)(b) 11(4) 12 13 13(1) 13(2) 14 14(a) 14(b) Part1 Part2 Part3 Part4
Part5"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.AccountingStandardsAct
