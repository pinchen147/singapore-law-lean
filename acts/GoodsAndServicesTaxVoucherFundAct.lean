import Law
import Tables.GoodsAndServicesTaxVoucherFundAct
import Tables.IncomeTaxAct
/-! Goods and Services Tax Voucher Fund Act 2012. 2020 Revised Edition. 18 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.GoodsAndServicesTaxVoucherFundAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2 | 3 | 3
3(4) | (2)(d) | 3(2)(d)
4(1)(b) | 5 | 5
5(b)(ii) | 8 | 8
8(3) | (2) | 8(2)
9(1) | 8(2) | 8(2)
9(1)(b) | (a) | 9(1)(a)
9(2)(a) | (1) | 9(1)
9(2)(b) | (1) | 9(1)
10(1) | 8(2) | 8(2)
10(1) | 9(1) | 9(1)
10(2) | (1) | 10(1)
11(b) | 5 | 5
11(c) | 8(2) | 8(2)
16 | 8(2) | 8(2)
17(2) | (1) | 17(1)
19(2) | (1) | 19(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Income Tax Act 1947. -/
noncomputable def toIncomeTaxAct : Tree Ref := refs% "
9(3) | 6 | 6"

theorem toIncomeTaxAct_checked : Checked provisions IncomeTaxAct.provisions toIncomeTaxAct .nil :=
  checked IncomeTaxAct.sorted (by decide +kernel)

def counts : Counts := ⟨96, 18, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toIncomeTaxAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toIncomeTaxAct_checked

end Law.GoodsAndServicesTaxVoucherFundAct
