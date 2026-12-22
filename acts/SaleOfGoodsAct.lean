import Law
import Tables.SaleOfGoodsAct
import Tables.UnfairContractTermsAct
/-! Sale of Goods Act 1979. 2020 Revised Edition. 134 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.SaleOfGoodsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 1(2) | 1(2)
Sch | (3) | 1(3)
Sch | 11(5) | 11(5)
Sch | 12(6) | 12(6)
Sch | 13(4) | 13(4)
Sch | 14(6) | 14(6)
Sch | 15(3) | 15(3)
Sch | 35(8) | 35(8)
Sch | 55(3) | 55(3)
Sch | 56 | 56
Sch | 61(5) | 61(5)
Sch:1(3) | 11 | 11
Sch:2 | 11(3) | 11(3)
Sch:2 | 12 | 12
Sch:3 | 12 | 12
Sch:3 | 13 | 13
Sch:4 | 13(3) | 13(3)
Sch:4 | 14 | 14
Sch:5 | 14 | 14
Sch:5 | 15 | 15
Sch:5 | 14 | 14
Sch:6 | 14 | 14
Sch | 55 | 55
Sch:9 | 55 | 55
Sch:9 | 12 | 12
Sch:9 | 13 | 13
Sch:9 | 14 | 14
Sch:9 | 15 | 15
Sch:9 | 13 | 13
Sch:9 | 14 | 14
Sch:9 | 15 | 15
Sch:9 | 13 | 13
Sch:9 | 14 | 14
Sch:9 | 15 | 15
Sch:9 | 12 | 12
Sch:9 | 15 | 15
Sch:9 | 55 | 55
Sch:10 | 55 | 55
Sch:10 | 56 | 56
Sch:11(1) | 56 | 56
Sch:11(1) | (3) | Sch:11(3)
Sch:11(2) | (1) | Sch:11(1)
Sch:11(2) | 56 | 56
Sch:11(3) | (1) | Sch:11(1)
Sch:11(3) | 12 | 12
Sch:11(3) | 15 | 15
Sch:11(3) | 55 | 55
Sch:11(3) | 12 | 12
Sch:11(3) | 15 | 15
Sch:11(3) | 61(1) | 61(1)
Sch:12 | 61(1) | 61(1)
Sch:12 | 61(1) | 61(1)
Sch:13 | 61(1) | 61(1)
1(2) | the Schedule | Sch
1(3) | the Schedule | Sch
3(3) | (2) | 3(2)
8(2) | (1) | 8(1)
11(3) | 35A | 35A
11(5) | 2 | Sch:2
11(5) | the Schedule | Sch
12(1) | (3) | 12(3)
12(2) | (3) | 12(3)
12(4) | (3) | 12(3)
12(5) | (3) | 12(3)
12(6) | 3 | Sch:3
12(6) | the Schedule | Sch
13(4) | 4 | Sch:4
13(4) | the Schedule | Sch
14(1) | 15 | 15
14(2C) | (2) | 14(2)
14(6) | 5 | Sch:5
14(6) | the Schedule | Sch
14(6) | 6 | Sch:6
15(3) | 7 | Sch:7
15(3) | the Schedule | Sch
15A(1)(a) | 13 | 13
15A(1)(a) | 14 | 14
15A(1)(a) | 15 | 15
15A(3) | (1)(b) | 15A(1)(b)
16 | 20A | 20A
18(e)(iv) | (iii) | 18(e)(iii)
20A(2) | (a) | 20A(1)(a)
20A(2) | (b) | 20A(1)(b)
20A(2) | (1) | 20A(1)
20A(3) | (4) | 20A(4)
20A(4) | (3) | 20A(3)
20B(1) | 20A | 20A
20B(2) | (a) | 20B(1)(a)
20B(2) | (b) | 20B(1)(b)
20B(2) | (1) | 20B(1)
20B(3) | 20A | 20A
26 | 24 | 24
26 | 25 | 25
30(2A)(a) | (1) | 30(1)
30(2A)(b) | (2) | 30(2)
30(2B) | (2A) | 30(2A)
35(1) | (2) | 35(2)
35(2) | (1) | 35(1)
35(3) | (2) | 35(2)
35(5) | (4) | 35(4)
35(5) | (2) | 35(2)
35(8) | 8 | Sch:8
35(8) | the Schedule | Sch
35A(2) | (1) | 35A(1)
35A(3) | (1) | 35A(1)
55(3) | 9 | Sch:9
55(3) | the Schedule | Sch
55(3) | 10 | Sch:10
56 | 11 | Sch:11
56 | the Schedule | Sch
57(5) | (4) | 57(4)
61(1)(b) | 20A | 20A
61(1)(b) | 20B | 20B
61(5) | (1) | 61(1)
61(5) | 12 | Sch:12
61(5) | the Schedule | Sch
61(5) | 13 | Sch:13"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def ownMissing : Tree Ref := refs% "
15(3) | 7 | Sch:7 | fault
35(8) | 8 | Sch:8 | fault"

theorem own_checked : Checked provisions provisions own ownMissing :=
  checked sorted (by decide +kernel)

/-- To Unfair Contract Terms Act 1977. -/
noncomputable def toUnfairContractTermsAct : Tree Ref := refs% "
61(4A) | 1 | Part1"

theorem toUnfairContractTermsAct_checked : Checked provisions UnfairContractTermsAct.provisions toUnfairContractTermsAct .nil :=
  checked UnfairContractTermsAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
Sch:5 | 58(3) | notHeld
Sch:5 | (5) | notHeld
Sch:5 | (3) | notHeld
18(a) | Rule 1 | subsidiary
18(b) | Rule 2 | subsidiary
18(c) | Rule 3 | subsidiary
18(d) | Rule 4 | subsidiary
18(e) | Rule 5 | subsidiary"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

/-- Not settled by the words as printed, so not looked up. -/
noncomputable def unclear : Tree Aside := aside% "
Sch:5 | (2) | quotedText
Sch:5 | (3) | quotedText
Sch:9 | (4) | quotedText
Sch:9 | (5) | quotedText
Sch:9 | (11) | quotedText
Sch:11(3) | (2) | quotedText
Sch:11(3) | (1) | quotedText
Sch:11(3) | (2) | quotedText"

theorem unclear_placed : Placed provisions unclear := placed (by decide +kernel)

def counts : Counts := ⟨331, 118, 2, 8, 8⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toUnfairContractTermsAct.size, ownMissing.size, outside.size, unclear.size⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toUnfairContractTermsAct_checked

end Law.SaleOfGoodsAct
