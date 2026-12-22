import Law
/-! National Registry of Diseases Act 2007. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.NationalRegistryOfDiseasesAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (25 files). -/
def source : String := "25d47e000da1c4738915078b64495b2b48050a7405a99675bf03d01efa2b1403"

noncomputable def provisions : Table := table% "
Sch Sch:1 Sch:2 Sch:3 Sch:4 Sch:5 1 2 2(a) 2(b) 3 3(1) 3(2) 3(2)(a) 3(2)(b) 3(2)(c) 3(3) 3(4) 4 4(a) 4(b) 4(c)
4(d) 4(d)(i) 4(d)(ii) 4(e) 5 5(1) 5(2) 6 6(1) 6(2) 6(2)(a) 6(2)(b) 6(3) 7 7(1) 7(2) 7(2)(a) 7(2)(b) 7(3)
7(3)(a) 7(3)(b) 7(4) 8 8(1) 8(2) 8(3) 9 9(1) 9(1)(a) 9(1)(a)(i) 9(1)(a)(ii) 9(1)(b) 9(2) 10 10(1) 10(2)
10(2)(a) 10(2)(b) 10(2)(c) 10(2)(d) 10(3) 10(4) 10(4)(a) 10(4)(b) 10(4)(c) 10(5) 10(6) 10(7) 11 11(a) 11(b)
11(c) 12 12(1) 12(2) 12(2)(a) 12(2)(b) 12(2)(c) 12(2)(c)(i) 12(2)(c)(ii) 12(2)(d) 12(3) 12(3)(a) 12(3)(b)
12(4) 12(4)(a) 12(4)(b) 12(5) 12(6) 13 13(1) 13(2) 14 14(1) 14(1)(a) 14(1)(b) 14(1)(b)(i) 14(1)(b)(ii)
14(1)(b)(iii) 14(1)(b)(iv) 14(1)(c) 14(2) 14(3) 14(3)(a) 14(3)(b) 15 15(1) 15(1)(a) 15(1)(b) 15(2) 15(3)
15(3)(a) 15(3)(b) 15(4) 16 16(1) 16(1)(a) 16(1)(b) 16(2) 16(3) 16(3)(a) 16(3)(b) 16(4) 16(4)(a) 16(4)(b) 16(5)
16(5)(a) 16(5)(b) 16(6) 17 17(1) 17(1)(a) 17(1)(b) 17(1)(c) 17(2) 17(2)(a) 17(2)(b) 17(3) 18 19 20 20(1)
20(1)(a) 20(1)(b) 20(2) 20(3) 21 21(1) 21(2) 22 23 23(1) 23(2) 23(2)(a) 23(2)(b) 23(2)(c) 23(2)(d) 23(2)(e)
23(2)(f) 23(2)(g) 23(2)(h) 23(3) 24 24(1) 24(1)(a) 24(1)(b) 24(2) Part1 Part2 Part3 Part4 Part5 Part6"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.NationalRegistryOfDiseasesAct
