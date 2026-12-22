import Law
import Tables.PrivateHospitalsAndMedicalClinicsAct
import Tables.DentalRegistrationAct
import Tables.MedicalRegistrationAct
import Tables.PharmacistsRegistrationAct
/-! Private Hospitals and Medical Clinics Act 1980. 2020 Revised Edition. 30 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.PrivateHospitalsAndMedicalClinicsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(a) | 3(2) | 3(2)
2(b) | 3(3) | 3(3)
5(4) | (3) | 5(3)
6(2) | (1) | 6(1)
6(4) | (3) | 6(3)
6(5) | (2)(a) | 6(2)(a)
6(6)(b) | 9 | 9
6(7) | (1) | 6(1)
6(7) | (6) | 6(6)
7(4) | (3) | 7(3)
9(1)(c) | 6(3) | 6(3)
9(2) | (1) | 9(1)
10(1)(a) | 6 | 6
10(1)(b) | 9 | 9
10(2) | (1) | 10(1)
11(1)(d) | (c) | 11(1)(c)
11(4) | (3) | 11(3)
11(7) | (6) | 11(6)
12(2) | (1) | 12(1)
12(3)(c)(ii) | (i) | 12(3)(c)(i)
12(3)(c)(ii) | (ii) | 12(3)(c)(ii)
12(4)(a) | (3) | 12(3)
13(3) | (2)(c) | 13(2)(c)
14(3) | (1) | 14(1)
14(3) | (2) | 14(2)
18 | 3(5) | 3(5)
22(2) | (1) | 22(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Dental Registration Act 1999. -/
noncomputable def toDentalRegistrationAct : Tree Ref := refs% "
13(2)(b) | 5 | Part5"

theorem toDentalRegistrationAct_checked : Checked provisions DentalRegistrationAct.provisions toDentalRegistrationAct .nil :=
  checked DentalRegistrationAct.sorted (by decide +kernel)

/-- To Medical Registration Act 1997. -/
noncomputable def toMedicalRegistrationAct : Tree Ref := refs% "
13(2)(b) | 7 | Part7"

theorem toMedicalRegistrationAct_checked : Checked provisions MedicalRegistrationAct.provisions toMedicalRegistrationAct .nil :=
  checked MedicalRegistrationAct.sorted (by decide +kernel)

/-- To Pharmacists Registration Act 2007. -/
noncomputable def toPharmacistsRegistrationAct : Tree Ref := refs% "
13(2)(b) | 6 | Part6"

theorem toPharmacistsRegistrationAct_checked : Checked provisions PharmacistsRegistrationAct.provisions toPharmacistsRegistrationAct .nil :=
  checked PharmacistsRegistrationAct.sorted (by decide +kernel)

def counts : Counts := ⟨169, 30, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toDentalRegistrationAct.size + toMedicalRegistrationAct.size + toPharmacistsRegistrationAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toDentalRegistrationAct_checked
#print axioms toMedicalRegistrationAct_checked
#print axioms toPharmacistsRegistrationAct_checked

end Law.PrivateHospitalsAndMedicalClinicsAct
