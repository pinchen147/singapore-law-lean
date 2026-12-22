import Law
/-! Singapore Convention on Mediation Act 2020. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.SingaporeConventionOnMediationAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (12 files). -/
def source : String := "e29e0b5d245febfe7817355e7306385ea26b9d04aef96b38ee93d79645f2ea0b"

noncomputable def provisions : Table := table% "
Sch Sch:1 Sch:1(a) Sch:1(b) Sch:1(b)(i) Sch:1(b)(ii) Sch:2 Sch:2(a) Sch:2(b) Sch:3 Sch:3(a) Sch:3(a)(i)
Sch:3(a)(ii) Sch:3(b) Sch:Art2 Sch:Art2(1) Sch:Art2(1)(a) Sch:Art2(1)(b) Sch:Art2(2) Sch:Art2(3) Sch:Art3
Sch:Art3(1) Sch:Art3(2) Sch:Art4 Sch:Art4(1) Sch:Art4(1)(a) Sch:Art4(1)(b) Sch:Art4(1)(b)(i)
Sch:Art4(1)(b)(ii) Sch:Art4(1)(b)(iii) Sch:Art4(1)(b)(iv) Sch:Art4(2) Sch:Art4(2)(a) Sch:Art4(2)(b)
Sch:Art4(2)(b)(i) Sch:Art4(2)(b)(ii) Sch:Art4(3) Sch:Art4(4) Sch:Art4(5) Sch:Art5 Sch:Art5(1) Sch:Art5(1)(a)
Sch:Art5(1)(b) Sch:Art5(1)(b)(i) Sch:Art5(1)(b)(ii) Sch:Art5(1)(b)(iii) Sch:Art5(1)(c) Sch:Art5(1)(c)(i)
Sch:Art5(1)(c)(ii) Sch:Art5(1)(d) Sch:Art5(1)(e) Sch:Art5(1)(f) Sch:Art5(2) Sch:Art5(2)(a) Sch:Art5(2)(b)
Sch:Art6 Sch:Art7 Sch:Art8 Sch:Art8(1) Sch:Art8(1)(a) Sch:Art8(1)(b) Sch:Art8(2) Sch:Art8(3) Sch:Art8(4)
Sch:Art8(5) Sch:Art9 Sch:Art10 Sch:Art11 Sch:Art11(1) Sch:Art11(2) Sch:Art11(3) Sch:Art11(4) Sch:Art12
Sch:Art12(1) Sch:Art12(2) Sch:Art12(3) Sch:Art12(4) Sch:Art12(4)(a) Sch:Art12(4)(b) Sch:Art13 Sch:Art13(1)
Sch:Art13(2) Sch:Art13(3) Sch:Art13(3)(a) Sch:Art13(3)(b) Sch:Art13(3)(c) Sch:Art13(4) Sch:Art14 Sch:Art14(1)
Sch:Art14(2) Sch:Art15 Sch:Art15(1) Sch:Art15(2) Sch:Art15(3) Sch:Art15(4) Sch:Art15(5) Sch:Art16 Sch:Art16(1)
Sch:Art16(2) 1 2 2(1) 2(1)(a) 2(1)(b) 2(2) 2(2)(a) 2(2)(b) 2(3) 2(4) 2(5) 3 3(1) 3(2) 3(2)(a) 3(2)(b) 3(3)
3(4) 4 4(1) 4(1)(a) 4(1)(a)(i) 4(1)(a)(ii) 4(1)(b) 4(1)(b)(i) 4(1)(b)(ii) 4(2) 5 5(1) 5(2) 5(2)(a) 5(2)(b) 6
6(1) 6(1)(a) 6(1)(b) 6(1)(b)(i) 6(1)(i) 6(1)(b)(ii) 6(1)(ii) 6(1)(b)(iii) 6(1)(iii) 6(1)(b)(iv) 6(1)(iv) 6(2)
6(2)(a) 6(2)(b) 6(2)(b)(i) 6(2)(b)(ii) 6(3) 6(4) 6(5) 6(5)(a) 6(5)(b) 7 7(1) 7(2) 7(2)(a) 7(2)(b) 7(2)(b)(i)
7(2)(b)(ii) 7(2)(b)(iii) 7(2)(c) 7(2)(c)(i) 7(2)(c)(ii) 7(2)(d) 7(2)(e) 7(2)(f) 7(2)(f)(i) 7(2)(f)(ii) 7(3)
7(3)(a) 7(3)(b) 8 9 9(a) 9(b) 10 10(a) 10(b) 11 11(1) 11(2)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.SingaporeConventionOnMediationAct
