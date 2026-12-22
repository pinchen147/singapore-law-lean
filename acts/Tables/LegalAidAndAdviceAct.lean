import Law
/-! Legal Aid and Advice Act 1995. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.LegalAidAndAdviceAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (25 files). -/
def source : String := "3c7354c79bf070f14f5b757f9c25ec69711d5ff8c19d983dab0f92f32c8f139e"

noncomputable def provisions : Table := table% "
Sch Sch:Part1 Sch:Part2 Sch:1 Sch:2 Sch:3 Sch:4 Sch:5 Sch:6 Sch:7 Sch:1(a) Sch:1(b) Sch:1(c) 1 2 3 3(1) 3(2)
3(3) 3(3)(a) 3(3)(b) 3(4) 3(4)(a) 3(4)(b) 4 4(1) 4(1)(a) 4(1)(b) 4(1)(c) 4(2) 4(3) 4(4) 4(4)(a) 4(4)(b)
4(4)(c) 4(4)(d) 4(4)(d)(i) 4(4)(d)(ii) 4(5) 4(6) 4(7) 5 5(1) 5(2) 5(3) 5(3)(a) 5(3)(b) 5(4) 5(5) 5(6) 6 6(1)
6(2) 6(2)(a) 6(2)(b) 6(3) 6(4) 6(4)(a) 6(4)(b) 6(5) 6(5)(a) 6(5)(b) 6(5)(c) 6(6) 6(6)(a) 6(6)(b) 6(6)(c) 6(7)
7 7(a) 7(b) 7(c) 7(d) 7(e) 7(f) 8 8(1) 8(1)(a) 8(1)(b) 8(1)(b)(i) 8(1)(b)(ii) 8(2) 8(2)(a) 8(2)(b) 8(2)(c)
8(3) 8(4) 8(4)(a) 8(4)(b) 8(5) 8(6) 8(6)(a) 8(6)(b) 8(7) 8(7)(a) 8(7)(b) 10 10(1) 10(2) 10(3) 10(3)(a)
10(3)(b) 10(4) 10(5) 11 11(1) 11(2) 12 12(1) 12(2) 12(2)(a) 12(2)(b) 12(3) 12(4) 12(4)(a) 12(4)(b) 12(4)(c)
12(4)(d) 12(5) 12(6) 12(6)(a) 12(6)(b) 12(6)(c) 12(6)(d) 12(6)(e) 13 13(1) 13(2) 13(2)(a) 13(2)(b) 13(3) 13(4)
13(5) 13(6) 14 14(1) 14(1)(a) 14(1)(b) 14(1)(c) 14(2) 14(3) 14(3)(a) 14(3)(b) 14(4) 14(5) 14(5)(a) 14(5)(b)
14(6) 15 15(1) 15(2) 16 16(1) 16(1)(a) 16(1)(b) 16(2) 16(3) 16(4) 16(5) 16(5)(a) 16(5)(b) 16(5)(c) 16(6) 17
17(1) 17(2) 17(2)(a) 17(2)(b) 17(3) 17(3)(a) 17(3)(b) 17(3)(c) 17(3)(d) 17(4) 18 18(1) 18(1)(a) 18(1)(b) 18(2)
18(2)(a) 18(2)(b) 18(3) 19 19(a) 19(a)(i) 19(a)(ii) 19(a)(iii) 19(a)(iv) 19(b) 19(b)(i) 19(b)(ii) 19(b)(iii)
20 20(1) 20(2) 20(2)(a) 20(2)(b) 20(2)(c) 20(3) 20(4) 20(5) 21 21(a) 21(b) 21(c) 22 22(1) 22(1)(a) 22(1)(b)
22(1)(c) 22(2) 22(3) 22A 22A(1) 22A(2) 22A(2)(a) 22A(2)(b) 22A(3) 22A(4) 22A(4)(a) 22A(4)(b) 22A(5) 22A(6) 23
23(1) 23(2) 23(2)(a) 23(2)(b) 23(2)(c) 23(2)(d) 23(2)(e) 23(2)(f) 23(2)(f)(i) 23(2)(f)(ii) 23(2)(g)
23(2)(g)(i) 23(2)(g)(ii) 23(2)(g)(iii) 23(2)(h) 23(2)(i) 23(3) 23(4) 23(5) 23(6) 23(7) Part1 Part2 Part3 Part4"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

/-- Printed as deleted, repealed, omitted or spent. -/
noncomputable def deleted : Tree Nat := table% "
9"

theorem deleted_absent : ∀ k ∈ deleted, ¬ k ∈ provisions := absent sorted (by decide +kernel)

end Law.LegalAidAndAdviceAct
