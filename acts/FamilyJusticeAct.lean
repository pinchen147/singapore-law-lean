import Law
import Tables.FamilyJusticeAct
import Tables.StateCourtsAct
import Tables.AdministrationOfMuslimLawAct
import Tables.MaintenanceOfParentsAct
import Tables.SupremeCourtOfJudicatureAct
import Tables.LegalProfessionAct
import Tables.CriminalProcedureCode
/-! Family Justice Act 2014. 2020 Revised Edition. 83 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.FamilyJusticeAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 20(1) | 20(1)
Sch2 | 23(2A) | 23(2A)
Sch2 | 46A | 46A
2(1) | 46(1) | 46(1)
2(1)(r) | 17 | 17
9(1) | (2) | 9(2)
9(2) | (1) | 9(1)
9(2) | 38 | 38
10(1) | (2) | 10(2)
10(5) | (3) | 10(3)
10(5) | (4) | 10(4)
19(2) | 45(2) | 45(2)
19(2) | (1) | 19(1)
20(1) | First | Sch1
20(2) | (1) | 20(1)
22(2) | (1)(a) | 22(1)(a)
22(2) | (b) | 22(1)(b)
23(2) | (2A) | 23(2A)
23(2A) | Second | Sch2
26(2) | (4) | 26(4)
26(2) | (5) | 26(5)
26(2) | (6) | 26(6)
26(2)(a) | 22(1)(a) | 22(1)(a)
26(2)(a) | (b) | 22(1)(b)
26(2)(b) | 22(1)(a) | 22(1)(a)
26(2)(b) | (b) | 22(1)(b)
26(3) | (2) | 26(2)
26(4) | (2) | 26(2)
26(4) | (3) | 26(3)
26(4) | (3A) | 26(3A)
26(5) | (2) | 26(2)
26(8)(b)(i) | (iii) | 26(8)(b)(iii)
28(2) | (1) | 28(1)
28(3) | (1) | 28(1)
29(3) | (1) | 29(1)
29(3) | (2) | 29(2)
29(3) | (1) | 29(1)
32 | 23 | 23
35(2)(b)(i) | (iii) | 35(2)(b)(iii)
36(4) | (3) | 36(3)
41(2) | (1) | 41(1)
44(4) | (3) | 44(3)
46(3) | (2) | 46(2)
46(3)(p) | 2(1) | 2(1)
46A(1) | Second | Sch2
46A(2) | (1) | 46A(1)
47(1) | 4 | 4
47(1) | 22 | 22
47(1) | 23 | 23
47(1) | 24 | 24
47(2) | 4 | 4
47(2) | 22 | 22
47(6)(a) | 2 | 2
47(6)(b) | 2 | 2
47(7) | 4 | 4
47(7) | 23 | 23"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To State Courts Act 1970. -/
noncomputable def toStateCourtsAct : Tree Ref := refs% "
2(1) | 9(1) | 9(1)
2(1)(r) | 10(1) | 10(1)
26(7) | 50 | 50
39(7) | 62 | 62"

theorem toStateCourtsAct_checked : Checked provisions StateCourtsAct.provisions toStateCourtsAct .nil :=
  checked StateCourtsAct.sorted (by decide +kernel)

/-- To Administration of Muslim Law Act 1966. -/
noncomputable def toAdministrationOfMuslimLawAct : Tree Ref := refs% "
2(1)(a) | 53 | 53"

theorem toAdministrationOfMuslimLawAct_checked : Checked provisions AdministrationOfMuslimLawAct.provisions toAdministrationOfMuslimLawAct .nil :=
  checked AdministrationOfMuslimLawAct.sorted (by decide +kernel)

/-- To Maintenance of Parents Act 1995. -/
noncomputable def toMaintenanceOfParentsAct : Tree Ref := refs% "
2(1)(h) | 10 | 10
2(1)(r) | 13 | 13"

theorem toMaintenanceOfParentsAct_checked : Checked provisions MaintenanceOfParentsAct.provisions toMaintenanceOfParentsAct .nil :=
  checked MaintenanceOfParentsAct.sorted (by decide +kernel)

/-- To Supreme Court of Judicature Act 1969. -/
noncomputable def toSupremeCourtOfJudicatureAct : Tree Ref := refs% "
2(1)(n) | 17A(2) | 17A(2)
2(1)(r) | 80(3) | 80(3)
2(2) | 27 | 27
2(2) | 23 | 23
2(2) | 28 | 28
10(6) | 8 | 8
22(1)(a) | 17(1)(a) | 17(1)(a)
22(1)(a) | (d) | 17(1)(d)
22(1)(a) | (e) | 17(1)(e)
22(1)(a) | (f) | 17(1)(f)
22(1)(a) | 17A | 17A
26(3) | 17A | 17A
26(5) | 28A | 28A
26(5) | (1) | 28A(1)
39(7) | 73 | 73
46(8) | 80(3) | 80(3)
47(9) | 28A | 28A"

theorem toSupremeCourtOfJudicatureAct_checked : Checked provisions SupremeCourtOfJudicatureAct.provisions toSupremeCourtOfJudicatureAct .nil :=
  checked SupremeCourtOfJudicatureAct.sorted (by decide +kernel)

/-- To Legal Profession Act 1966. -/
noncomputable def toLegalProfessionAct : Tree Ref := refs% "
15(2) | 2 | 2"

theorem toLegalProfessionAct_checked : Checked provisions LegalProfessionAct.provisions toLegalProfessionAct .nil :=
  checked LegalProfessionAct.sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
24(4)(b) | 400 | 400
26(7) | 8 | 8"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

def counts : Counts := ⟨313, 83, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toStateCourtsAct.size + toAdministrationOfMuslimLawAct.size + toMaintenanceOfParentsAct.size + toSupremeCourtOfJudicatureAct.size + toLegalProfessionAct.size + toCriminalProcedureCode.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toStateCourtsAct_checked
#print axioms toAdministrationOfMuslimLawAct_checked
#print axioms toMaintenanceOfParentsAct_checked
#print axioms toSupremeCourtOfJudicatureAct_checked
#print axioms toLegalProfessionAct_checked
#print axioms toCriminalProcedureCode_checked

end Law.FamilyJusticeAct
