import Law
/-! Protection from Scams Act 2025. Act 1 of 2025. Every provision, in the order printed. -/
namespace Law.ProtectionFromScamsAct2025

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (12 files). -/
def source : String := "b37d0203195a8eaeecceca5f47d6db45a6a9a60aa3edf6cda4fb50c38b9889e2"

noncomputable def provisions : Table := table% "
Sch Sch:1 Sch:2 1 2 2(a) 2(b) 2(c) 2(d) 2(e) 3 3(a) 3(a)(i) 3(a)(ii) 3(b) 4 4(1) 4(1)(a) 4(1)(a)(i)
4(1)(a)(ii) 4(1)(a)(iii) 4(1)(b) 4(1)(b)(i) 4(1)(b)(ii) 4(2) 5 5(1) 5(2) 5(3) 5(4) 5(4)(a) 5(4)(b) 5(5) 5(6) 6
6(1) 6(2) 6(3) 6(4) 7 7(1) 7(1)(a) 7(1)(b) 7(2) 7(2)(a) 7(2)(b) 7(2)(c) 7(3) 7(4) 7(4)(a) 7(4)(b) 7(4)(b)(i)
7(4)(b)(ii) 7(5) 7(5)(a) 7(5)(b) 7(6) 7(7) 7(8) 7(8)(a) 7(8)(b) 8 8(1) 8(2) 8(3) 9 9(1) 9(1)(a) 9(1)(b) 9(2)
9(2)(a) 9(2)(b) 10 11 11(1) 11(1)(a) 11(1)(b) 11(2) 11(2)(a) 11(2)(b) 11(2)(c) 11(2)(d) 11(2)(e) 11(2)(f)
Part1 Part2 Part3 Part4"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.ProtectionFromScamsAct2025
