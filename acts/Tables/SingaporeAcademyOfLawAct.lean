import Law
/-! Singapore Academy of Law Act 1988. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.SingaporeAcademyOfLawAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (27 files). -/
def source : String := "fffe238413c2bdd3f39c7ee480a59bcc4925acc9466936ae61221da061cc58ce"

noncomputable def provisions : Table := table% "
1 2 3 4 4(1) 4(1)(a) 4(1)(b) 4(1)(c) 4(1)(d) 4(1)(e) 4(1)(f) 4(1)(g) 4(1)(h) 4(1)(i) 4(1)(j) 4(1)(k) 4(1)(l)
4(1)(m) 4(1)(m)(i) 4(1)(m)(ii) 4(1)(m)(iii) 4(1)(n) 4(2) 4(2)(a) 4(2)(b) 4(2)(c) 4(2)(d) 4(2)(e) 4(2)(f)
4(2)(g) 4(2)(h) 4(2)(i) 4(2)(j) 4(2)(k) 4(2)(l) 4(2)(m) 4(2)(n) 4(2)(o) 4(2)(p) 4(2)(q) 4(2)(r) 5 5(1) 5(1)(a)
5(1)(b) 5(1)(c) 5(1)(d) 5(1)(e) 5(1)(f) 5(1)(g) 5(1)(h) 5(2) 5(3) 5(4) 6 6(1) 6(2) 6(3) 6(4) 6(5) 7 7(1) 7(2)
8 9 9(1) 9(2) 9(3) 9(4) 9(5) 9(6) 10 10(1) 10(2) 10(3) 10(4) 10(5) 10(6) 11 11(1) 11(1)(a) 11(1)(b) 11(1)(c)
11(1)(d) 11(2) 11(3) 11(4) 12 12(a) 12(b) 12(c) 12(d) 12(e) 13 14 14(a) 14(b) 14(c) 14(c)(i) 14(c)(ii) 15 16
16(1) 16(1)(a) 16(1)(b) 16(1)(c) 16(1)(d) 16(1)(e) 16(1)(f) 16(1)(g) 16(1)(h) 16(2) 16(3) 16(4) 16(5) 17 17(1)
17(2) 17(2)(a) 17(2)(b) 17(2)(c) 17(3) 17(4) 18 18(1) 18(2) 19 19(a) 19(b) 20 21 21(1) 21(2) 21(2)(a) 21(2)(b)
21(3) 21(3)(a) 21(3)(b) 21(3)(c) 22 22(1) 22(2) 22(3) 22(3)(a) 22(3)(b) 22(4) 22(4)(a) 22(4)(b) 22(4)(c) 22(5)
22(6) 22(7) 23 24 24(1) 24(2) 24(3) 24(4) 24(5) 25 26 27 27(1) 27(2)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.SingaporeAcademyOfLawAct
