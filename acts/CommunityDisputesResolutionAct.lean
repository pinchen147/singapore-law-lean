import Law
import Tables.CommunityDisputesResolutionAct
import Tables.CommunityMediationCentresAct
import Tables.StateCourtsAct
import Tables.ConveyancingAndLawOfPropertyAct
import Tables.CriminalProcedureCode
import Tables.SupremeCourtOfJudicatureAct
/-! Community Disputes Resolution Act 2015. 2020 Revised Edition. 70 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.CommunityDisputesResolutionAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2 | 14 | 14
3 | 9(2) | 9(2)
3 | 6(2) | 6(2)
4(3) | (1) | 4(1)
4(5) | (4)(b) | 4(4)(b)
5(1) | 4 | 4
5(2) | (1) | 5(1)
6(1) | 5 | 5
6(3) | (2) | 6(2)
6(4) | (3) | 6(3)
6(5) | (3) | 6(3)
6(6) | (5) | 6(5)
6(6) | (3) | 6(3)
6(6) | (3) | 6(3)
6(7) | (3) | 6(3)
6(8) | (7) | 6(7)
6(9) | (7) | 6(7)
6(10) | 4 | 4
7(2) | (1) | 7(1)
7(2) | 5 | 5
7(3) | (1) | 7(1)
7(3) | 5 | 5
7(4) | (1) | 7(1)
8 | 6 | 6
8 | 5 | 5
9(5) | 6(1) | 6(1)
10(2) | (1) | 10(1)
10(3) | (1) | 10(1)
11(1) | 6(3) | 6(3)
11(1) | (2) | 11(2)
11(5)(a) | 6(3) | 6(3)
11(5)(b) | 6(3) | 6(3)
12 | 6 | 6
12 | 7 | 7
12 | 10 | 10
13 | 6(3) | 6(3)
14(2) | (1)(b) | 14(1)(b)
17(1) | 4 | 4
17(2) | (1) | 17(1)
17(2)(b) | 20 | 20
17(3) | 4 | 4
20(2) | (1) | 20(1)
20(3) | (2)(b) | 20(2)(b)
21 | 20(2)(a) | 20(2)(a)
22(1) | (2) | 22(2)
22(4) | (3) | 22(3)
22(6) | (3) | 22(3)
22(6) | (5) | 22(5)
23(3) | (2) | 23(2)
26(1) | (2) | 26(2)
26(1)(c) | 6(2) | 6(2)
26(1)(c) | (3) | 6(3)
26(1)(c) | 9(2) | 9(2)
26(3) | (2) | 26(2)
28 | 26 | 26
29(3) | (2) | 29(2)
29(4) | (2) | 29(2)
29(5) | (2) | 29(2)
30(2) | (1) | 30(1)
30(3) | (2) | 30(2)
31 | 18 | 18
32(2) | (1) | 32(1)
33(2) | 32 | 32"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Community Mediation Centres Act 1997. -/
noncomputable def toCommunityMediationCentresAct : Tree Ref := refs% "
2 | 3 | 3"

theorem toCommunityMediationCentresAct_checked : Checked provisions CommunityMediationCentresAct.provisions toCommunityMediationCentresAct .nil :=
  checked CommunityMediationCentresAct.sorted (by decide +kernel)

/-- To State Courts Act 1970. -/
noncomputable def toStateCourtsAct : Tree Ref := refs% "
2 | 12 | 12"

theorem toStateCourtsAct_checked : Checked provisions StateCourtsAct.provisions toStateCourtsAct .nil :=
  checked StateCourtsAct.sorted (by decide +kernel)

/-- To Conveyancing and Law of Property Act 1886. -/
noncomputable def toConveyancingAndLawOfPropertyAct : Tree Ref := refs% "
11(3) | 18 | 18
11(5)(b) | 18 | 18"

theorem toConveyancingAndLawOfPropertyAct_checked : Checked provisions ConveyancingAndLawOfPropertyAct.provisions toConveyancingAndLawOfPropertyAct .nil :=
  checked ConveyancingAndLawOfPropertyAct.sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
12 | 17 | Part17
12 | 337(1)(h) | 337(1)(h)"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

/-- To Supreme Court of Judicature Act 1969. -/
noncomputable def toSupremeCourtOfJudicatureAct : Tree Ref := refs% "
32(1) | 80(3) | 80(3)"

theorem toSupremeCourtOfJudicatureAct_checked : Checked provisions SupremeCourtOfJudicatureAct.provisions toSupremeCourtOfJudicatureAct .nil :=
  checked SupremeCourtOfJudicatureAct.sorted (by decide +kernel)

def counts : Counts := ⟨198, 70, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toCommunityMediationCentresAct.size + toStateCourtsAct.size + toConveyancingAndLawOfPropertyAct.size + toCriminalProcedureCode.size + toSupremeCourtOfJudicatureAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toCommunityMediationCentresAct_checked
#print axioms toStateCourtsAct_checked
#print axioms toConveyancingAndLawOfPropertyAct_checked
#print axioms toCriminalProcedureCode_checked
#print axioms toSupremeCourtOfJudicatureAct_checked

end Law.CommunityDisputesResolutionAct
