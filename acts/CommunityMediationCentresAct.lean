import Law
import Tables.CommunityMediationCentresAct
import Tables.LandTitlesStrataAct
import Tables.SocietiesAct
import Tables.SmallClaimsTribunalsAct
import Tables.CriminalProcedureCode
/-! Community Mediation Centres Act 1997. 2020 Revised Edition. 34 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.CommunityMediationCentresAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(1) | 3 | 3
2(1)(b) | 8 | 8
6(1) | 3 | 3
7(1) | 16 | 16
8(2) | (1) | 8(1)
9(3) | 15 | 15
9(3) | 15A | 15A
11(1) | 9(3) | 9(3)
11(1) | 15 | 15
11(1) | 15A | 15A
14(2) | (1) | 14(1)
15(2) | (1) | 15(1)
18(2) | (1)(b) | 18(1)(b)
18(2) | 19 | 19
19(1) | (2) | 19(2)
19(2) | (1) | 19(1)
19(2)(b) | (1)(b) | 19(1)(b)
19(2)(c) | 20 | 20
19(5) | (3) | 19(3)
19(5) | (4) | 19(4)
19(5)(b) | 20(c) | 20(c)
20 | 16 | 16
20 | (e) | 20(e)
20(e) | 16 | 16"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Land Titles (Strata) Act 1967. -/
noncomputable def toLandTitlesStrataAct : Tree Ref := refs% "
14(2)(b) | 10A | 10A"

theorem toLandTitlesStrataAct_checked : Checked provisions LandTitlesStrataAct.provisions toLandTitlesStrataAct .nil :=
  checked LandTitlesStrataAct.sorted (by decide +kernel)

/-- To Societies Act 1966. -/
noncomputable def toSocietiesAct : Tree Ref := refs% "
14(2)(d) | 4 | 4
14(2)(d) | 4A | 4A
14(2)(d) | 2 | 2"

theorem toSocietiesAct_checked : Checked provisions SocietiesAct.provisions toSocietiesAct .nil :=
  checked SocietiesAct.sorted (by decide +kernel)

/-- To Small Claims Tribunals Act 1984. -/
noncomputable def toSmallClaimsTribunalsAct : Tree Ref := refs% "
14(4) | 18A | 18A
15A(1) | 18A | 18A
15A(1)(a) | 23(2) | 23(2)
15A(2) | 2(1) | 2(1)"

theorem toSmallClaimsTribunalsAct_checked : Checked provisions SmallClaimsTribunalsAct.provisions toSmallClaimsTribunalsAct .nil :=
  checked SmallClaimsTribunalsAct.sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
15(1) | 151 | 151
15(1)(a) | First | Sch1"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

def counts : Counts := ⟨122, 34, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toLandTitlesStrataAct.size + toSocietiesAct.size + toSmallClaimsTribunalsAct.size + toCriminalProcedureCode.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toLandTitlesStrataAct_checked
#print axioms toSocietiesAct_checked
#print axioms toSmallClaimsTribunalsAct_checked
#print axioms toCriminalProcedureCode_checked

end Law.CommunityMediationCentresAct
