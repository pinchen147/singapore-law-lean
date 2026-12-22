import Law
import Tables.ContractsRightsOfThirdPartiesAct
import Tables.CompaniesAct
import Tables.CarriageByAirAct
import Tables.UnfairContractTermsAct
import Tables.LimitationAct
import Tables.InternationalArbitrationAct
/-! Contracts (Rights of Third Parties) Act 2001. 2020 Revised Edition. 46 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.ContractsRightsOfThirdPartiesAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
1(2) | (3) | 1(3)
1(3) | (2) | 1(2)
2(1)(b) | (2) | 2(2)
2(2) | (1)(b) | 2(1)(b)
3(1) | 2 | 2
3(2) | (1)(a) | 3(1)(a)
3(3) | (1) | 3(1)
3(3)(b) | (1)(a) | 3(1)(a)
3(3)(b) | (b) | 3(1)(b)
3(3)(b) | (c) | 3(1)(c)
3(4) | (1) | 3(1)
3(4) | (3) | 3(3)
3(5) | (1)(c) | 3(1)(c)
3(7) | (4) | 3(4)
3(7) | (5) | 3(5)
3(7) | (6) | 3(6)
4(1) | (2) | 4(2)
4(1) | (5) | 4(5)
4(1) | 2 | 2
4(5) | (2) | 4(2)
4(5) | (4) | 4(4)
4(6) | 2 | 2
5 | 2 | 2
6 | 2 | 2
7(1) | 2 | 2
7(2) | 2 | 2
7(3) | 2 | 2
7(4) | 2 | 2
7(5) | 2 | 2
7(6) | (5) | 7(5)
7(7) | (6) | 7(6)
8(1) | 2 | 2
8(2) | 2 | 2
8(3) | 2 | 2
8(4) | 2(5) | 2(5)
8(4) | 4(4) | 4(4)
8(4) | (6) | 4(6)
9(1)(a) | 2 | 2
9(2)(a) | 2 | 2
9(2)(c) | (1) | 9(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
7(2) | 39 | 39"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- To Carriage by Air Act 1988. -/
noncomputable def toCarriageByAirAct : Tree Ref := refs% "
7(6)(a) | 3 | 3"

theorem toCarriageByAirAct_checked : Checked provisions CarriageByAirAct.provisions toCarriageByAirAct .nil :=
  checked CarriageByAirAct.sorted (by decide +kernel)

/-- To Unfair Contract Terms Act 1977. -/
noncomputable def toUnfairContractTermsAct : Tree Ref := refs% "
8(2) | 2(2) | 2(2)"

theorem toUnfairContractTermsAct_checked : Checked provisions UnfairContractTermsAct.provisions toUnfairContractTermsAct .nil :=
  checked UnfairContractTermsAct.sorted (by decide +kernel)

/-- To Limitation Act 1959. -/
noncomputable def toLimitationAct : Tree Ref := refs% "
8(3) | 6 | 6"

theorem toLimitationAct_checked : Checked provisions LimitationAct.provisions toLimitationAct .nil :=
  checked LimitationAct.sorted (by decide +kernel)

/-- To International Arbitration Act 1994. -/
noncomputable def toInternationalArbitrationAct : Tree Ref := refs% "
9(1)(b) | 2 | Part2
9(2)(b) | 2 | Part2"

theorem toInternationalArbitrationAct_checked : Checked provisions InternationalArbitrationAct.provisions toInternationalArbitrationAct .nil :=
  checked InternationalArbitrationAct.sorted (by decide +kernel)

def counts : Counts := ⟨76, 46, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toCompaniesAct.size + toCarriageByAirAct.size + toUnfairContractTermsAct.size + toLimitationAct.size + toInternationalArbitrationAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toCompaniesAct_checked
#print axioms toCarriageByAirAct_checked
#print axioms toUnfairContractTermsAct_checked
#print axioms toLimitationAct_checked
#print axioms toInternationalArbitrationAct_checked

end Law.ContractsRightsOfThirdPartiesAct
