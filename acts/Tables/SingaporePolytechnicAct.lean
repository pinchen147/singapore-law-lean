import Law
/-! Singapore Polytechnic Act 1954. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.SingaporePolytechnicAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (21 files). -/
def source : String := "1d822ca380e9b6ac850c49789e6bb76842a223cc8360cabc06a679f5f00d2f7f"

noncomputable def provisions : Table := table% "
1 2 3 4 4(1) 4(2) 4(2)(a) 4(2)(b) 4(2)(c) 4(2)(d) 4(3) 5 5(1) 5(1)(a) 5(1)(b) 5(2) 5(3) 6 7 7(1) 7(2) 7(3)
7(3)(a) 7(3)(b) 7(3)(c) 7(3)(d) 7(3)(d)(i) 7(3)(d)(ii) 7(3)(d)(iii) 7(3)(e) 7(3)(e)(i) 7(3)(e)(ii)
7(3)(e)(iii) 7(3)(e)(iv) 7(3)(e)(v) 7(3)(f) 7(3)(g) 7(3)(h) 7(4) 7(5) 7(6) 8 9 9(1) 9(2) 9(3) 9(4) 9(5) 9(6)
9(7) 9(8) 10 10(1) 10(2) 11 11(1) 11(2) 11(3) 11A 12 13 14 14(1) 14(2) 14(3) 14(3)(a) 14(3)(b) 14(3)(c)
14(3)(d) 14(4) 14A 15 15(1) 15(2) 15(3) 16 16(1) 16(2) 17 18 23 23(1) 23(1)(a) 23(1)(b) 23(1)(c) 23(1)(d)
23(1)(e) 23(1)(f) 23(2)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.SingaporePolytechnicAct
