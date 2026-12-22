import Law
/-! Public Trustee Act 1915. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.PublicTrusteeAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (25 files). -/
def source : String := "03f252cec500f8505c8d8ebabf07da537625aa9a98522f8df86320e7ee671b11"

noncomputable def provisions : Table := table% "
1 2 3 3(1) 3(2) 3(3) 3(4) 3(5) 3(6) 3(7) 4 4(1) 4(1)(a) 4(1)(b) 4(1)(c) 4(2) 4(2)(a) 4(2)(b) 4(2)(c) 4(2)(d)
4(3) 4(3)(a) 4(3)(b) 4(4) 4(5) 4(5)(a) 4(5)(b) 4(5)(c) 4(6) 4(7) 4(8) 4(9) 5 5(1) 5(2) 5(3) 5(3)(a) 5(3)(b)
5(3)(c) 5(4) 5(5) 5(6) 6 6(1) 6(2) 6(3) 6(4) 6(5) 6(6) 6(6)(a) 6(6)(b) 6(7) 6(8) 6(9) 7 7(1) 7(1)(a) 7(1)(b)
7(2) 7(3) 7(3)(a) 7(3)(b) 7(4) 7(5) 7(6) 7(7) 7(8) 7(9) 7(10) 7(11) 8 8(1) 8(2) 8(3) 8(4) 8(5) 8(6) 8(7) 8(8)
8(9) 8(10) 10 10(1) 10(2) 10(3) 10(4) 10(5) 10(6) 10(7) 10(8) 10(9) 10(9)(a) 10(9)(b) 10(9)(c) 10(10) 10(11)
10(12) 10(12)(a) 10(12)(b) 11 11(1) 11(1)(a) 11(1)(b) 11(2) 11(3) 12 12(1) 12(2) 12A 12A(1) 12A(2) 12A(2)(a)
12A(2)(b) 12A(2)(c) 12A(2)(d) 12A(3) 12A(4) 12A(5) 12A(6) 12A(6)(a) 12A(6)(b) 13 13(1) 13(2) 13(2)(a) 13(2)(b)
13(2)(c) 13(3) 13(4) 13(5) 13(6) 13(7) 13(8) 15 15A 15A(1) 15A(2) 15A(3) 15A(4) 15A(4)(a) 15A(4)(a)(i)
15A(4)(a)(ii) 15A(4)(a)(ii)(A) 15A(4)(a)(ii)(B) 15A(4)(b) 16 16(1) 16(2) 17 18 18(1) 18(2) 18(3) 18(4) 19 20
20(1) 20(2) 20(3) 20(4) 20(5) 20(6) 20(6)(a) 20(6)(b) 21 21(1) 21(1)(a) 21(1)(b) 21(2) 21(3) 22 22(1) 22(2)
22(3) 22(4) 22(4)(a) 22(4)(b) 22(5) 22(6) 22(7) 22(8) 22(9) 22(10) 23 23(1) 23(1)(a) 23(1)(b) 23(1)(c)
23(1)(d) 23(1)(e) 23(1)(f) 23(1)(g) 23(1)(h) 23(1)(i) 23(1)(j) 23(1)(k) 23(2)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

/-- Printed as deleted, repealed, omitted or spent. -/
noncomputable def deleted : Tree Nat := table% "
14 9"

theorem deleted_absent : ∀ k ∈ deleted, ¬ k ∈ provisions := absent sorted (by decide +kernel)

end Law.PublicTrusteeAct
