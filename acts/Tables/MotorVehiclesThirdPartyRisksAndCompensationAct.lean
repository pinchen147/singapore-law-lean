import Law
/-! Motor Vehicles (Third-Party Risks and Compensation) Act 1960. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.MotorVehiclesThirdPartyRisksAndCompensationAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (28 files). -/
def source : String := "8390fcb117e556602f6cc465cb8192ed53bb047667ec0b149144759a7826359e"

noncomputable def provisions : Table := table% "
Sch 1 2 2(a) 2(b) 2(c) 2(d) 2(e) 2(f) 2(g) 2(h) 2(a)(i) 2(a)(ii) 2(a)(iii) 2(b)(i) 2(b)(ii) 2(b)(iii) 2(b)(iv)
2(b)(v) 3 3(1) 3(1)(a) 3(1)(b) 3(2) 3(3) 3(4) 3(4)(a) 3(4)(b) 3(4)(c) 3(5) 3(6) 3(6)(a) 3(6)(a)(i) 3(6)(a)(ii)
3(6)(a)(iii) 3(6)(b) 3(6)(c) 3(6)(c)(i) 3(6)(c)(ii) 3(7) 3(8) 3A 3A(1) 3A(1)(a) 3A(1)(b) 3A(1)(c) 3A(2) 4 4(1)
4(1)(a) 4(1)(b) 4(2) 4(2)(a) 4(2)(b) 4(2)(c) 4(2)(d) 4(3) 4(4) 4(4)(a) 4(4)(b) 4(5) 4(5)(a) 4(5)(b) 4(5)(c)
4(6) 4(7) 4(7)(a) 4(7)(b) 4(8) 4(9) 4(10) 4(11) 4(11)(a) 4(11)(b) 4(12) 4(13) 4(14) 5 5(1) 5(1)(a) 5(1)(b)
5(2) 5(3) 5A 6 6(1) 6(1)(a) 6(1)(b) 6(2) 6(2)(a) 6(2)(b) 6(3) 6(3)(a) 6(3)(a)(i) 6(3)(i) 6(3)(a)(ii) 6(3)(ii)
6(3)(b) 6(4) 6(5) 6(6) 6(7) 6(8) 7 7(1) 7(2) 8 8(1) 8(1)(a) 8(1)(b) 8(1)(c) 8(1)(d) 8(1)(e) 8(1)(f) 8(1)(g)
8(1)(h) 8(2) 8(3) 9 9(1) 9(1)(a) 9(1)(b) 9(1)(b)(i) 9(1)(b)(ii) 9(2) 9(3) 9(4) 9(5) 9(6) 9(6)(a) 9(6)(b)
9(6)(c) 9(6)(c)(i) 9(6)(c)(ii) 9(6)(c)(iii) 9(7) 9(8) 9(9) 9(10) 9(11) 9(11)(a) 9(11)(b) 9(12) 9(13) 9(14) 10
10(1) 10(1)(a) 10(1)(b) 10(1)(b)(i) 10(1)(b)(ii) 10(1)(b)(iii) 10(2) 10(3) 10(4) 10(4)(a) 10(4)(b) 10(5) 10(6)
10(6)(a) 10(6)(b) 11 11(1) 11(2) 11(2)(a) 11(2)(b) 11(3) 11(4) 11(5) 11(6) 12 12(a) 12(b) 13 13(1) 13(2) 14
14(1) 14(2) 15 15(1) 15(2) 16 16(1) 16(2) 16(3) 16(4) 16(5) 16(6) 16(7) 16(8) 16(9) 17 18 18(1) 18(2) 18(3)
18(3)(a) 18(3)(b) 18(3)(c) 18(4) 18(5) 18(6) 18(6)(a) 18(6)(a)(i) 18(6)(a)(ii) 18(6)(b) 18(7) 18(8) 18(9)
18(10) 18A 18A(1) 18A(2) 18A(3) 18A(3)(a) 18A(3)(b) 19 20 21 21(1) 21(2) 22 22(1) 22(2) 23 24 24(1) 24(1)(a)
24(1)(b) 24(1)(c) 24(1)(d) 24(1)(e) 24(1)(f) 24(1)(g) 24(1)(h) 24(2) 24(3)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.MotorVehiclesThirdPartyRisksAndCompensationAct
