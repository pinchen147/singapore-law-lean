import Law
import Tables.ApplicationOfEnglishLawAct
import Tables.PoliciesOfAssuranceAct
import Tables.PartnershipAct
import Tables.UnfairContractTermsAct
import Tables.HirePurchaseAct
import Tables.CivilLawAct
import Tables.ConveyancingAndLawOfPropertyAct
import Tables.ExtraditionAct
import Tables.InsuranceAct
import Tables.PenalCode
import Tables.RevisedEditionOfTheLawsAct
/-! Application of English Law Act 1993. 2020 Revised Edition. 89 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.ApplicationOfEnglishLawAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 4(1) | 4(1)
Sch1 | (2) | 4(2)
Sch1 | (4) | 4(4)
Sch1 | 8 | 8
Sch1 | 9(1) | 9(1)
Sch2 | 7 | 7
3(2) | (1) | 3(1)
4(1)(a) | First | Sch1
4(2) | 2 | Sch1:Part2
4(2) | First | Sch1
4(2) | 3 | Part3
4(4) | First | Sch1
6(1) | (2) | 6(2)
7 | Second | Sch2
8 | First | Sch1
9(1) | First | Sch1
9(2) | (1) | 9(1)
9(7) | (6) | 9(6)
9(8) | (3) | 9(3)
9(8) | (6) | 9(6)
9(8) | (7) | 9(7)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Policies of Assurance Act 1867. -/
noncomputable def toPoliciesOfAssuranceAct : Tree Ref := refs% "
Sch1:1 | 6 | 6"

theorem toPoliciesOfAssuranceAct_checked : Checked provisions PoliciesOfAssuranceAct.provisions toPoliciesOfAssuranceAct .nil :=
  checked PoliciesOfAssuranceAct.sorted (by decide +kernel)

/-- To Partnership Act 1890. -/
noncomputable def toPartnershipAct : Tree Ref := refs% "
Sch1:2 | 36(2) | 36(2)"

theorem toPartnershipAct_checked : Checked provisions PartnershipAct.provisions toPartnershipAct .nil :=
  checked PartnershipAct.sorted (by decide +kernel)

/-- To Unfair Contract Terms Act 1977. -/
noncomputable def toUnfairContractTermsAct : Tree Ref := refs% "
Sch1:3(1) | 6 | 6
Sch1:3(1)(a) | (b) | 6(1)(b)
Sch1:3(1)(a) | (1) | 6(1)
Sch1:3(1)(b) | (b) | 6(2)(b)
Sch1:3(1)(b) | (2) | 6(2)
Sch1:3(2) | 7 | 7
Sch1:3(3) | 14 | 14
Sch1:3(4) | 28 | 28"

theorem toUnfairContractTermsAct_checked : Checked provisions UnfairContractTermsAct.provisions toUnfairContractTermsAct .nil :=
  checked UnfairContractTermsAct.sorted (by decide +kernel)

/-- To Hire-Purchase Act 1969. -/
noncomputable def toHirePurchaseAct : Tree Ref := refs% "
Sch1:3(1)(a) | 6(1) | 6(1)
Sch1:3(1)(b) | 6(2) | 6(2)
Sch1:3(1)(b) | (3) | 6(3)"

theorem toHirePurchaseAct_checked : Checked provisions HirePurchaseAct.provisions toHirePurchaseAct .nil :=
  checked HirePurchaseAct.sorted (by decide +kernel)

/-- To Civil Law Act 1909. -/
noncomputable def toCivilLawAct : Tree Ref := refs% "
Sch2:1(a) | (2) | 4(2)
Sch2:1(a) | 4 | 4
Sch2:1(b) | 6 | 6
Sch2:1(c) | 16 | 16"

theorem toCivilLawAct_checked : Checked provisions CivilLawAct.provisions toCivilLawAct .nil :=
  checked CivilLawAct.sorted (by decide +kernel)

/-- To Conveyancing and Law of Property Act 1886. -/
noncomputable def toConveyancingAndLawOfPropertyAct : Tree Ref := refs% "
Sch2:2(a) | 18 | 18
Sch2:2(c) | 73 | 73"

theorem toConveyancingAndLawOfPropertyAct_checked : Checked provisions ConveyancingAndLawOfPropertyAct.provisions toConveyancingAndLawOfPropertyAct .nil :=
  checked ConveyancingAndLawOfPropertyAct.sorted (by decide +kernel)

/-- To Extradition Act 1968. -/
noncomputable def toExtraditionAct : Tree Ref := refs% "
Sch2:3 | 43 | 43
Sch2:3(a) | (1) | 43(1)
Sch2:3(a) | (3) | 43(3)"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def toExtraditionActMissing : Tree Ref := refs% "
Sch2:3(a) | (1) | 43(1) | text being amended
Sch2:3(a) | (3) | 43(3) | text being amended"

theorem toExtraditionAct_checked : Checked provisions ExtraditionAct.provisions toExtraditionAct toExtraditionActMissing :=
  checked ExtraditionAct.sorted (by decide +kernel)

/-- To Insurance Act 1966. -/
noncomputable def toInsuranceAct : Tree Ref := refs% "
Sch2:4 | 61 | 61"

theorem toInsuranceAct_checked : Checked provisions InsuranceAct.provisions toInsuranceAct .nil :=
  checked InsuranceAct.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
Sch2:5 | 130A | 130A"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Revised Edition of the Laws Act 1983. -/
noncomputable def toRevisedEditionOfTheLawsAct : Tree Ref := refs% "
9(2) | 4 | 4"

theorem toRevisedEditionOfTheLawsAct_checked : Checked provisions RevisedEditionOfTheLawsAct.provisions toRevisedEditionOfTheLawsAct .nil :=
  checked RevisedEditionOfTheLawsAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
Sch1 | 3 | notHeld
Sch1 | 5 | notHeld
Sch1 | 8 | notHeld
Sch1 | 9 | notHeld
Sch1 | 1(1)(c) | notHeld
Sch1 | (3)(b) | notHeld
Sch1 | 22 | notHeld
Sch1 | 25(2) | notHeld
Sch1 | 1(b) | notHeld
Sch1 | 4(1) | notHeld
Sch1:4(1) | 1(2) | notHeld
Sch1:4(2) | 6 | notHeld
Sch1:4(3) | 18(1) | notHeld
Sch1:4(4) | 19 | notHeld
Sch1:5 | 1(6) | notHeld
6(1) | 5 | earlierVersion
6(2) | 5 | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

/-- Not settled by the words as printed, so not looked up. -/
noncomputable def unclear : Tree Aside := aside% "
Sch1 | I | quotedText
Sch1 | III | quotedText
Sch1 | II | quotedText
Sch1:3(2) | (5) | brokenTable
Sch1:4(1) | (c) | quotedText
Sch1:4(2)(a) | (1) | quotedText
Sch1:4(2)(b) | (2) | quotedText
Sch1:4(2)(c) | (2) | quotedText
Sch1:4(2)(c) | (3) | quotedText
Sch2:1(a) | (2A) | quotedText
Sch2:1(a) | (2A) | quotedText
Sch2:2(a) | (2) | quotedText
Sch2:2(a) | (3) | quotedText
Sch2:2(a) | (6) | quotedText
Sch2:2(a) | (4) | quotedText
Sch2:2(a) | (2) | quotedText
Sch2:2(a) | (4) | quotedText
Sch2:2(a) | (4) | quotedText
Sch2:2(a) | (7) | quotedText
Sch2:2(a) | (4) | quotedText
Sch2:2(b) | XII | quotedText
Sch2:2(b) | (2) | quotedText
Sch2:2(b) | (2) | quotedText
Sch2:5 | (a) | quotedText
Sch2:5 | (b) | quotedText
Sch2:5 | (c) | quotedText"

theorem unclear_placed : Placed provisions unclear := placed (by decide +kernel)

def counts : Counts := ⟨78, 46, 2, 17, 26⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toPoliciesOfAssuranceAct.size + toPartnershipAct.size + toUnfairContractTermsAct.size + toHirePurchaseAct.size + toCivilLawAct.size + toConveyancingAndLawOfPropertyAct.size + toExtraditionAct.size + toInsuranceAct.size + toPenalCode.size + toRevisedEditionOfTheLawsAct.size, toExtraditionActMissing.size, outside.size, unclear.size⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toPoliciesOfAssuranceAct_checked
#print axioms toPartnershipAct_checked
#print axioms toUnfairContractTermsAct_checked
#print axioms toHirePurchaseAct_checked
#print axioms toCivilLawAct_checked
#print axioms toConveyancingAndLawOfPropertyAct_checked
#print axioms toExtraditionAct_checked
#print axioms toInsuranceAct_checked
#print axioms toPenalCode_checked
#print axioms toRevisedEditionOfTheLawsAct_checked

end Law.ApplicationOfEnglishLawAct
