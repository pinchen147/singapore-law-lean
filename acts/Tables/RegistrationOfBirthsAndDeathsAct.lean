import Law
/-! Registration of Births and Deaths Act 1937. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.RegistrationOfBirthsAndDeathsAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (32 files). -/
def source : String := "d1f6983d483befb12013f7841c7fecf0422108107831007bd5514d579d3e004d"

noncomputable def provisions : Table := table% "
1 2 3 3(1) 3(2) 3(3) 4 4(1) 4(2) 5 5(1) 5(2) 6 6(1) 6(2) 6(3) 6(4) 7 8 8(1) 8(2) 8(3) 9 9(1) 9(1)(a) 9(1)(b)
9(2) 9(2)(a) 9(2)(b) 9(2)(c) 9(2)(d) 9(2)(e) 9(2)(f) 9(2)(g) 9(3) 9A 9A(1) 9A(1)(a) 9A(1)(b) 9A(1)(c) 9A(2) 10
10(1) 10(2) 10(3) 10(3)(a) 10(3)(b) 10(4) 10(4)(a) 10(4)(b) 11 11(1) 11(1)(a) 11(1)(b) 11(1)(c) 11(1)(d) 11(2)
11(3) 11(4) 11(5) 12 12(1) 12(2) 12A 12A(a) 12A(b) 12A(c) 12A(d) 13 13(1) 13(2) 13(3) 13(4) 14 14(a) 14(b) 15
15(1) 15(2) 16 16(1) 16(2) 17 18 19 19(1) 19(2) 19(3) 20 21 21(1) 21(1)(a) 21(1)(b) 21(2) 21(3) 22 22(1) 22(2)
23 23(1) 23(2) 23(3) 23(4) 23(5) 24 24(1) 24(2) 24(3) 24(4) 24(5) 24(6) 24(6)(a) 24(6)(b) 25 25(1) 25(2) 25(3)
25(3)(a) 25(3)(b) 25(3)(c) 25(4) 25(5) 25(6) 26 27 27(1) 27(1)(a) 27(1)(b) 27(1)(c) 27(1)(d) 27(2) 27(2)(a)
27(2)(b) 27(2)(c) 27(3) 28 29 29(1) 29(1)(a) 29(1)(b) 29(1)(c) 29(1)(d) 29(1)(e) 29(1)(f) 29(2) 29(3) 30"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.RegistrationOfBirthsAndDeathsAct
