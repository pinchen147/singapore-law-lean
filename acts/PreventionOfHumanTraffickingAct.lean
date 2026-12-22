import Law
import Tables.PreventionOfHumanTraffickingAct
import Tables.PenalCode
import Tables.EmploymentOfForeignManpowerAct
import Tables.HumanOrganTransplantAct
import Tables.CriminalProcedureCode
import Tables.StateCourtsAct
import Tables.SupremeCourtOfJudicatureAct
/-! Prevention of Human Trafficking Act 2014. 2020 Revised Edition. 43 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.PreventionOfHumanTraffickingAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(c) | 3 | 3
3(4) | (1) | 3(1)
3(4) | (2) | 3(2)
4(1) | 3 | 3
4(2) | 3 | 3
5(1) | 3 | 3
5(1)(c)(ii) | 3(1)(a) | 3(1)(a)
5(1)(c)(ii) | (f) | 3(1)(f)
6(2) | (1) | 6(1)
8(1)(b) | (a) | 8(1)(a)
8(1)(c) | (a) | 8(1)(a)
8(1)(h) | (a) | 8(1)(a)
8(2) | (1)(a) | 8(1)(a)
8(3) | (1)(a) | 8(1)(a)
8(4)(e) | 17 | 17
9(1) | 2 | Part2
9(2) | (4) | 9(4)
9(6) | 2 | Part2
12(2) | 8(1)(c) | 8(1)(c)
16(2) | (1)(b)(ii) | 16(1)(b)(ii)
18(1) | 2 | Part2
18(2) | (1) | 18(1)
18(3) | (2) | 18(2)
18(3) | (1) | 18(1)
18(4) | (2) | 18(2)
18(6) | 2 | Part2
19(2)(b) | (1) | 19(1)
19(3) | (2) | 19(2)
19(3) | (1) | 19(1)
19(4) | (2)(b) | 19(2)(b)
21(1) | 2 | Part2
21(3) | 2 | Part2
21(4) | 2 | Part2"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
2(b) | 29 | 29
2(e) | 21 | 21
5(1) | 5 | Chap5"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Employment of Foreign Manpower Act 1990. -/
noncomputable def toEmploymentOfForeignManpowerAct : Tree Ref := refs% "
7(2)(a) | 3(3) | 3(3)"

theorem toEmploymentOfForeignManpowerAct_checked : Checked provisions EmploymentOfForeignManpowerAct.provisions toEmploymentOfForeignManpowerAct .nil :=
  checked EmploymentOfForeignManpowerAct.sorted (by decide +kernel)

/-- To Human Organ Transplant Act 1987. -/
noncomputable def toHumanOrganTransplantAct : Tree Ref := refs% "
7(2)(b) | 20(1) | 20(1)"

theorem toHumanOrganTransplantAct_checked : Checked provisions HumanOrganTransplantAct.provisions toHumanOrganTransplantAct .nil :=
  checked HumanOrganTransplantAct.sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
9(5) | 5 | Part6Div5
9(5) | 6 | Part6
16(1)(a) | 364 | 364"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

/-- To State Courts Act 1970. -/
noncomputable def toStateCourtsAct : Tree Ref := refs% "
18(5) | 7 | 7"

theorem toStateCourtsAct_checked : Checked provisions StateCourtsAct.provisions toStateCourtsAct .nil :=
  checked StateCourtsAct.sorted (by decide +kernel)

/-- To Supreme Court of Judicature Act 1969. -/
noncomputable def toSupremeCourtOfJudicatureAct : Tree Ref := refs% "
18(5) | 8 | 8"

theorem toSupremeCourtOfJudicatureAct_checked : Checked provisions SupremeCourtOfJudicatureAct.provisions toSupremeCourtOfJudicatureAct .nil :=
  checked SupremeCourtOfJudicatureAct.sorted (by decide +kernel)

def counts : Counts := ⟨154, 43, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toPenalCode.size + toEmploymentOfForeignManpowerAct.size + toHumanOrganTransplantAct.size + toCriminalProcedureCode.size + toStateCourtsAct.size + toSupremeCourtOfJudicatureAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toPenalCode_checked
#print axioms toEmploymentOfForeignManpowerAct_checked
#print axioms toHumanOrganTransplantAct_checked
#print axioms toCriminalProcedureCode_checked
#print axioms toStateCourtsAct_checked
#print axioms toSupremeCourtOfJudicatureAct_checked

end Law.PreventionOfHumanTraffickingAct
