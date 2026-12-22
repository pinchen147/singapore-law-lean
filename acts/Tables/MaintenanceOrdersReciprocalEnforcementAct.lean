import Law
/-! Maintenance Orders (Reciprocal Enforcement) Act 1975. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.MaintenanceOrdersReciprocalEnforcementAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (20 files). -/
def source : String := "8c96669f308ee079ddb7ff183231d14a16447bed7b194f8e58d1b4f93054bb34"

noncomputable def provisions : Table := table% "
1 2 2(a) 2(a)(i) 2(a)(ii) 2(b) 3 3(1) 3(2) 3(3) 3(3)(a) 3(3)(b) 3(3)(c) 3(3)(d) 3(3)(e) 3(3)(f) 3(4) 4 4(1)
4(1)(a) 4(1)(b) 4(2) 4(3) 4(4) 4(4)(a) 4(4)(b) 4(4)(c) 4(4)(d) 4(4)(e) 4(4)(f) 4(5) 5 5(1) 5(2) 5(3) 5(3)(a)
5(3)(b) 5(4) 5(5) 5(5)(a) 5(5)(b) 5(6) 5(7) 5(8) 5(9) 5(9)(a) 5(9)(b) 6 6(1) 6(2) 6(3) 6(4) 7 7(1) 7(2)
7(2)(a) 7(2)(b) 7(2)(c) 7(2)(d) 7(3) 7(4) 7(5) 7(6) 8 8(1) 8(2) 8(3) 8(3)(a) 8(3)(b) 8(4) 8(5) 8(6) 8(7) 8(8)
9 9(1) 9(1)(a) 9(1)(b) 9(2) 9(2)(a) 9(2)(b) 9(2)(c) 9(3) 9(4) 9(5) 9(6) 9(7) 9(8) 9(9) 9(10) 10 10(1) 10(1)(a)
10(1)(b) 10(1)(c) 10(2) 11 11(a) 11(b) 11(c) 11(d) 12 12(1) 12(2) 12(3) 12(4) 13 13(1) 13(1)(a) 13(1)(b)
13(1)(c) 13(2) 13(3) 13(4) 13(5) 14 14(1) 14(2) 14(3) 14(4) 15 15(a) 15(b) 15(c) 16 16(1) 16(2) 16(3) 16(4)
16(5) 16(5)(a) 16(5)(b) 17 17(1) 17(2) 18 18(1) 18(2) 18(2)(a) 18(2)(b) 18(3) 18(4) 18A 18A(1) 18A(2) 19 19(a)
19(a)(i) 19(a)(ii) 19(b) 19(c) Part1 Part2 Part3 Part4"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.MaintenanceOrdersReciprocalEnforcementAct
