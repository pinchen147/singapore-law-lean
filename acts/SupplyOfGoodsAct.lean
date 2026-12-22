import Law
import Tables.SupplyOfGoodsAct
import Tables.UnfairContractTermsAct
/-! Supply of Goods Act 1982. 2020 Revised Edition. 35 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.SupplyOfGoodsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
1(3) | (2) | 1(2)
2(1) | (3) | 2(3)
2(2) | (3) | 2(3)
2(4) | (3) | 2(3)
2(5) | (3) | 2(3)
3(4) | (1) | 3(1)
4(1) | 5 | 5
4(2A) | 5 | 5
4(3) | (2) | 4(2)
4(4) | (5) | 4(5)
4(5) | (6) | 4(6)
4(6) | (5) | 4(5)
5A(1)(a) | 3 | 3
5A(1)(a) | 4 | 4
5A(1)(a) | 5(2)(a) | 5(2)(a)
5A(1)(a) | (c) | 5(2)(c)
5A(3) | (1)(b) | 5A(1)(b)
8(4) | (1) | 8(1)
9(1) | 10 | 10
9(2A) | 10 | 10
9(3) | (2) | 9(2)
9(4) | (5) | 9(5)
9(5) | (6) | 9(6)
9(6) | (5) | 9(5)
10A(1)(a) | 8 | 8
10A(1)(a) | 9 | 9
10A(1)(a) | 10(2)(a) | 10(2)(a)
10A(1)(a) | (c) | 10(2)(c)
10A(3) | (1)(b) | 10A(1)(b)
11(1) | (2) | 11(2)
18(2) | (1) | 18(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Unfair Contract Terms Act 1977. -/
noncomputable def toUnfairContractTermsAct : Tree Ref := refs% "
18(4) | 1 | Part1"

theorem toUnfairContractTermsAct_checked : Checked provisions UnfairContractTermsAct.provisions toUnfairContractTermsAct .nil :=
  checked UnfairContractTermsAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
11(3) | 12 | unusedNumber
11(3) | 16 | unusedNumber
19(2) | 5 | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨115, 32, 0, 3, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toUnfairContractTermsAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toUnfairContractTermsAct_checked

end Law.SupplyOfGoodsAct
