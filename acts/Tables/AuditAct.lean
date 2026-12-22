import Law
/-! Audit Act 1966. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.AuditAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (11 files). -/
def source : String := "445e3dbbcf143c39704b3d189699f7ef12c568354beea733fa5462fb8c08af44"

noncomputable def provisions : Table := table% "
1 2 2(1) 2(2) 3 3(1) 3(2) 3(3) 3(4) 4 4(1) 4(1)(a) 4(1)(b) 4(2) 4(3) 4(4) 4(5) 4A 4A(1) 4A(1)(a) 4A(1)(a)(i)
4A(1)(i) 4A(1)(a)(ii) 4A(1)(ii) 4A(1)(b) 4A(1)(c) 4A(2) 4A(2)(a) 4A(2)(b) 4A(2)(c) 4A(3) 4A(4) 5 5(1) 5(1)(a)
5(1)(b) 5(1)(c) 5(2) 5(2)(a) 5(2)(b) 5(2)(c) 6 6(1) 6(1)(a) 6(1)(b) 6(1)(b)(i) 6(1)(i) 6(1)(b)(ii) 6(1)(ii)
6(1)(b)(iii) 6(1)(iii) 6(1)(c) 6(1)(d) 6(1)(d)(i) 6(1)(d)(ii) 6(1)(e) 6(1)(f) 6(1)(g) 6(2) 6(2)(a) 6(2)(b)
6(2)(c) 6(2)(d) 6(3) 6(3)(a) 6(3)(b) 6(4) 6(4)(a) 6(4)(b) 6(4)(c) 6(5) 6(5)(a) 6(5)(b) 6(6) 6(7) 6A 6A(1)
6A(1)(a) 6A(1)(b) 6A(2) 6A(2)(a) 6A(2)(b) 6A(3) 7 7(1) 7(2) 7(3) 7(4) 8 8(1) 8(2) 8(3) 8(4) 8(5) 8(6) 8(7)
8(8) 8(9) 9 9(1) 9(2) Part1 Part2"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.AuditAct
