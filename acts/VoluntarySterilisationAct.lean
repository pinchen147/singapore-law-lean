import Law
import Tables.VoluntarySterilisationAct
import Tables.MedicalRegistrationAct
import Tables.MentalCapacityAct
import Tables.PenalCode
/-! Voluntary Sterilisation Act 1974. 2020 Revised Edition. 20 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.VoluntarySterilisationAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
3(1) | 4 | 4
3(2)(a) | (d) | 3(2)(d)
3(2)(a) | (e) | 3(2)(e)
3(2)(b) | (d) | 3(2)(d)
3(2)(c) | (e) | 3(2)(e)
3(5) | (2) | 3(2)
4(1) | (2) | 4(2)
4(2) | (1)(b) | 4(1)(b)
5(2) | (1) | 5(1)
8(a) | 3(2) | 3(2)
13(2) | (1) | 13(1)
13(2)(b)(i) | 3 | 3
13(2)(b)(ii) | 3(3) | 3(3)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Medical Registration Act 1997. -/
noncomputable def toMedicalRegistrationAct : Tree Ref := refs% "
2(b) | 22 | 22"

theorem toMedicalRegistrationAct_checked : Checked provisions MedicalRegistrationAct.provisions toMedicalRegistrationAct .nil :=
  checked MedicalRegistrationAct.sorted (by decide +kernel)

/-- To Mental Capacity Act 2008. -/
noncomputable def toMentalCapacityAct : Tree Ref := refs% "
3(2)(d) | 4 | 4
3(2)(e) | 4 | 4
3(3) | 4 | 4
3(4) | 2 | Part2
3(4)(a) | 4 | 4"

theorem toMentalCapacityAct_checked : Checked provisions MentalCapacityAct.provisions toMentalCapacityAct .nil :=
  checked MentalCapacityAct.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
9 | 320 | 320"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

def counts : Counts := ⟨47, 20, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toMedicalRegistrationAct.size + toMentalCapacityAct.size + toPenalCode.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toMedicalRegistrationAct_checked
#print axioms toMentalCapacityAct_checked
#print axioms toPenalCode_checked

end Law.VoluntarySterilisationAct
