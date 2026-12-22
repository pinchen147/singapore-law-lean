import Law
/-! Adoption of Children Act 1939. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.AdoptionOfChildrenAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (13 files). -/
def source : String := "4a9d0360622223037a2ecc82b02cd47e81eb658dfa04ef64dbc19f2b18a50c9e"

noncomputable def provisions : Table := table% "
Sch 1 2 3 3(1) 3(2) 3(3) 3(4) 3(5) 4 4(1) 4(1)(a) 4(1)(b) 4(2) 4(2)(a) 4(2)(a)(i) 4(2)(a)(ii) 4(2)(b) 4(2)(c)
4(3) 4(4) 4(4)(a) 4(4)(b) 4(4)(c) 4(5) 4(6) 4(7) 4(7)(a) 4(7)(b) 5 5(a) 5(b) 5(c) 6 7 7(1) 7(1)(a) 7(1)(b)
7(1)(c) 7(2) 7(2)(a) 7(2)(b) 7(2)(b)(i) 7(2)(b)(ii) 7(2)(b)(iii) 7(3) 7(4) 7(5) 7(6) 7(6)(a) 7(6)(b) 7(7) 7(8)
7(9) 8 8(1) 8(2) 9 10 10(1) 10(1)(a) 10(1)(b) 10(1)(c) 10(2) 10(3) 11 12 12(1) 12(1)(a) 12(1)(b) 12(1)(c)
12(1)(d) 12(1)(e) 12(1)(f) 12(1)(g) 12(1)(h) 12(1)(i) 12(1)(j) 12(1)(k) 12(1)(l) 12(2) 12(2)(a) 12(2)(b) 12(3)
12(4) 12(5) 12(6) 12(7) 12(8) 12(9) 12(10) 12(11)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.AdoptionOfChildrenAct
