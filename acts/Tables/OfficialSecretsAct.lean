import Law
/-! Official Secrets Act 1935. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.OfficialSecretsAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (21 files). -/
def source : String := "cf32b0084792fad2059e8e66d94e1f2665cf9fdb80261129989d81352bb138bb"

noncomputable def provisions : Table := table% "
Sch Sch:1 1 2 2(1) 2(1)(a) 2(1)(b) 2(1)(c) 2(1)(d) 2(1)(e) 2(1)(f) 2(2) 2(2)(a) 2(2)(b) 2(2)(c) 2(3) 3 3(1)
3(1)(a) 3(1)(b) 3(1)(c) 3(2) 3(3) 3(4) 3(5) 3(6) 3(7) 3(8) 4 4(1) 4(2) 4(3) 5 5(1) 5(1)(a) 5(1)(b) 5(1)(c)
5(1)(d) 5(1)(e) 5(1)(f) 5(1)(g) 5(1)(h) 5(1)(i) 5(2) 5(3) 5(4) 6 6(1) 6(1)(a) 6(1)(b) 6(1)(c) 6(1)(d) 6(1)(e)
6(1)(f) 6(2) 6(2)(a) 6(2)(b) 6(2)(c) 6(2)(d) 6(3) 7 7(1) 7(2) 7(2)(a) 7(2)(a)(i) 7(2)(a)(ii) 7(2)(b) 7(2)(c) 8
9 9(1) 9(2) 9(3) 10 11 11(1) 11(2) 12 13 13(1) 13(2) 14 14(1) 14(2) 15 15(1) 15(2) 15(3) 15(4) 15(5) 16 16(1)
16(2) 16(3) 17 17(1) 17(2) 17(3) 17A 18 19"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.OfficialSecretsAct
