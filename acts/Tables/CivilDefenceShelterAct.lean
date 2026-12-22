import Law
/-! Civil Defence Shelter Act 1997. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.CivilDefenceShelterAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (29 files). -/
def source : String := "ce997e2bda3d47192e16655eda9e5f5c2bc03b4802c4f99a8bfcffee7b5dc0a8"

noncomputable def provisions : Table := table% "
Sch Sch:1 1 1(1) 1(2) 1(3) 1(3)(a) 1(3)(b) 1(4) 2 2(1) 2(1)(a) 2(1)(b) 2(1)(c) 2(1)(d) 2(2) 2(3) 3 3(1) 3(2)
3(2)(a) 3(2)(b) 4 4(1) 4(1)(a) 4(1)(b) 4(1)(c) 4(1)(d) 4(1)(e) 4(2) 5 6 6(1) 6(1)(a) 6(1)(b) 6(1)(c) 6(2) 7
7(1) 7(2) 8 8(1) 8(1)(a) 8(1)(b) 8(1)(c) 8(2) 9 9(1) 9(1)(a) 9(1)(b) 9(1)(b)(i) 9(1)(b)(ii) 9(2) 10 10(1)
10(1)(a) 10(1)(b) 10(2) 11 11(1) 11(1)(a) 11(1)(b) 11(2) 11(3) 12 12(1) 12(1)(a) 12(1)(b) 12(1)(c) 12(2) 12(3)
13 13(1) 13(2) 14 14(a) 14(b) 15 15(1) 15(1)(a) 15(1)(b) 15(1)(c) 15(1)(c)(i) 15(1)(c)(ii) 15(1)(c)(iii) 15(2)
15(2)(a) 15(2)(b) 15(3) 16 16(1) 16(2) 16(2)(a) 16(2)(b) 16(2)(c) 17 17(1) 17(2) 18 18(a) 18(b) 19 19(1)
19(1)(a) 19(1)(b) 19(1)(c) 19(1)(d) 19(2) 19(2)(a) 19(2)(b) 19(2)(c) 19(2)(d) 19(2)(e) 19(2)(f) 19(3) 19(3)(a)
19(3)(a)(i) 19(3)(i) 19(3)(a)(ii) 19(3)(ii) 19(3)(b) 19(3)(c) 19(3)(d) 19(3)(e) 19(3)(f) 19(3)(f)(i)
19(3)(f)(ii) 19(3)(g) 19(3)(g)(i) 19(3)(g)(ii) 19(4) 19(5) 19(6) 20 20(1) 20(2) 21 22 23 24 24(1) 24(2) 24(3)
24(3)(a) 24(3)(b) 24(4) 25 25(a) 25(b) 26 26(1) 26(2) 27 28 28(1) 28(1)(a) 28(1)(b) 28(1)(c) 28(1)(d) 28(1)(e)
28(1)(f) 28(1)(g) 28(1)(h) 28(2) Part1 Part2 Part3 Part4 Part5 Part6"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.CivilDefenceShelterAct
