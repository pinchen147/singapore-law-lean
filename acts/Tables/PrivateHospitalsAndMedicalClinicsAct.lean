import Law
/-! Private Hospitals and Medical Clinics Act 1980. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.PrivateHospitalsAndMedicalClinicsAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (22 files). -/
def source : String := "18da47c616a4447313ba89278b807b69dc463a9d47a5636716929dd51b010db2"

noncomputable def provisions : Table := table% "
1 2 2(a) 2(b) 2(c) 2(d) 3 3(1) 3(2) 3(3) 3(4) 3(5) 5 5(1) 5(2) 5(3) 5(4) 5(4)(a) 5(4)(b) 6 6(1) 6(1)(a)
6(1)(b) 6(1)(c) 6(2) 6(2)(a) 6(2)(b) 6(3) 6(3)(a) 6(3)(b) 6(3)(c) 6(3)(d) 6(4) 6(4)(a) 6(4)(b) 6(4)(b)(i)
6(4)(b)(ii) 6(5) 6(6) 6(6)(a) 6(6)(b) 6(6)(c) 6(7) 7 7(1) 7(1)(a) 7(1)(b) 7(1)(c) 7(1)(d) 7(1)(e) 7(1)(f)
7(1)(g) 7(1)(h) 7(2) 7(3) 7(4) 7(5) 8 9 9(1) 9(1)(a) 9(1)(b) 9(1)(b)(i) 9(1)(b)(ii) 9(1)(b)(iii) 9(1)(c)
9(1)(d) 9(1)(e) 9(2) 9(2)(a) 9(2)(b) 9(3) 9(3)(a) 9(3)(b) 10 10(1) 10(1)(a) 10(1)(b) 10(2) 10(2)(a) 10(2)(b)
11 11(1) 11(1)(a) 11(1)(b) 11(1)(c) 11(1)(d) 11(2) 11(3) 11(3)(a) 11(3)(b) 11(4) 11(5) 11(6) 11(7) 11(7)(a)
11(7)(b) 12 12(1) 12(1)(a) 12(1)(b) 12(2) 12(2)(a) 12(2)(b) 12(2)(c) 12(2)(d) 12(2)(e) 12(2)(f) 12(2)(g) 12(3)
12(3)(a) 12(3)(b) 12(3)(c) 12(3)(c)(i) 12(3)(c)(ii) 12(3)(d) 12(3)(e) 12(4) 12(4)(a) 12(4)(b) 13 13(1) 13(2)
13(2)(a) 13(2)(a)(i) 13(2)(a)(ii) 13(2)(a)(iii) 13(2)(a)(iv) 13(2)(a)(v) 13(2)(a)(vi) 13(2)(b) 13(2)(c) 13(3)
13(3)(a) 13(3)(b) 13(3)(c) 13(3)(c)(i) 13(3)(c)(ii) 14 14(1) 14(1)(a) 14(1)(b) 14(2) 14(3) 15 16 17 18 19 20
20(1) 20(2) 21 21(1) 21(2) 22 22(1) 22(2) 22(2)(a) 22(2)(b) 22(2)(c) 22(2)(d) 22(2)(e) 22(2)(f) 22(2)(g)
22(2)(h) 22(2)(i) 22(2)(j) 22(2)(k)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

/-- Printed as deleted, repealed, omitted or spent. -/
noncomputable def deleted : Tree Nat := table% "
4"

theorem deleted_absent : ∀ k ∈ deleted, ¬ k ∈ provisions := absent sorted (by decide +kernel)

end Law.PrivateHospitalsAndMedicalClinicsAct
