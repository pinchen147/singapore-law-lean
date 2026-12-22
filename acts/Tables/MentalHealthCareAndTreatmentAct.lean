import Law
/-! Mental Health (Care and Treatment) Act 2008. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.MentalHealthCareAndTreatmentAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (34 files). -/
def source : String := "232e81129bb9a187120cdb837dcd0e42ac4a6833df610243c381fbd62da1418f"

noncomputable def provisions : Table := table% "
Sch Sch:1 Sch:2 1 2 2(1) 2(1)(a) 2(1)(b) 2(1)(c) 2(1)(d) 2(1)(e) 2(1)(f) 2(1)(g) 2(1)(h) 2(1)(i) 2(2) 2(3) 3 4
4(1) 4(2) 5 5(1) 5(1)(a) 5(1)(b) 5(1)(c) 5(2) 6 6(1) 6(2) 6(2)(a) 6(2)(b) 7 7(1) 7(1)(a) 7(1)(b) 7(2) 7(2)(a)
7(2)(b) 8 8(1) 8(1)(a) 8(1)(b) 8(2) 8(3) 8(4) 9 10 10(1) 10(1)(a) 10(1)(b) 10(2) 10(2)(a) 10(2)(b) 10(3) 10(4)
10(5) 10(6) 10(6)(a) 10(6)(b) 11 11(a) 11(b) 11(c) 12 13 13(1) 13(2) 13(3) 13(4) 13(5) 13(6) 13(7) 14 15 15(1)
15(2) 15(3) 15(4) 15(5) 15(5)(a) 15(5)(b) 16 16(1) 16(2) 17 17(1) 17(1)(a) 17(1)(b) 17(2) 18 19 20 20(1) 20(2)
20(3) 21 22 22(1) 22(2) 22(2)(a) 22(2)(b) 22(2)(b)(i) 22(2)(i) 22(2)(b)(ii) 22(2)(ii) 22(2)(b)(iii) 22(2)(iii)
22(2)(c) 22(2)(c)(i) 22(2)(c)(ii) 22(2)(c)(iii) 22(3) 22(4) 22(4)(a) 22(4)(b) 22(5) 22(6) 22(7) 22(7)(a)
22(7)(a)(i) 22(7)(a)(ii) 22(7)(b) 23 24 25 25(1) 25(1)(a) 25(1)(b) 25(2) 25(3) 26 26(1) 26(1)(a) 26(1)(b)
26(2) 27 27(a) 27(b) 28 28(1) 28(1)(a) 28(1)(b) 28(2) 28(3) 29 30 30(1) 30(2) 30(3) 31 32 32(1) 32(2) 32(2)(a)
32(2)(b) 32(2)(c) 32(3) 33 Part1 Part2 Part3"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.MentalHealthCareAndTreatmentAct
