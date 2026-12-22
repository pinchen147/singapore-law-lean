import Law
import Tables.PaymentAndSettlementSystemsFinalityAndNettingAct
import Tables.InsolvencyRestructuringAndDissolutionAct
import Tables.PenalCode
import Tables.LimitedLiabilityPartnershipsAct
import Tables.LegalProfessionAct
import Tables.EvidenceAct
/-! Payment and Settlement Systems (Finality and Netting) Act 2002. 2020 Revised Edition. 108 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.PaymentAndSettlementSystemsFinalityAndNettingAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(1)(c) | 3 | 3
2(1)(c) | 3(1) | 3(1)
2(1)(b) | 3(1) | 3(1)
3(2) | (1) | 3(1)
4(1)(b) | 3(1)(a) | 3(1)(a)
4(1)(b) | (b) | 3(1)(b)
4(1)(b) | (c) | 3(1)(c)
4(2) | (3) | 4(3)
4(3) | (1)(a)(iii) | 4(1)(a)(iii)
4(3) | (iv) | 4(1)(a)(iv)
4(3) | (v) | 4(1)(a)(v)
4(4) | 5(1) | 5(1)
4A(1)(b) | 3 | 3
4A(2) | (1) | 4A(1)
5(2) | (1) | 5(1)
5(2) | 15A | 15A
5(2) | 15B | 15B
5(2) | 16 | 16
5(2) | 19A | 19A
5(2) | 20A | 20A
7(2) | (1) | 7(1)
8(4) | (3) | 8(3)
9 | 8 | 8
10 | 8 | 8
11(2) | (1) | 11(1)
15(2) | (1) | 15(1)
15A(2) | (1) | 15A(1)
15A(3) | (2) | 15A(2)
15A(4) | (1) | 15A(1)
15A(5) | (3) | 15A(3)
15A(5) | (4) | 15A(4)
15A(6) | (1) | 15A(1)
15B(1) | (2) | 15B(2)
15B(1)(b) | 20 | 20
15B(1)(b) | 20A | 20A
15B(2) | (1) | 15B(1)
15B(2) | (1)(a) | 15B(1)(a)
15B(3) | (1) | 15B(1)
16(2) | (1) | 16(1)
16(3) | (1) | 16(1)
16(3)(b) | (1)(a) | 16(1)(a)
16(3)(b) | (b) | 16(1)(b)
16(3)(b) | (c) | 16(1)(c)
17A(3) | (2) | 17A(2)
17A(5) | (2) | 17A(2)
17B(3) | (2) | 17B(2)
17B(5) | (2) | 17B(2)
19(1) | (2) | 19(2)
19(2)(a) | 20B(2) | 20B(2)
19(2)(b) | 20B(3) | 20B(3)
19(2)(b) | 20B(2) | 20B(2)
19(3) | (1) | 19(1)
19(3) | (2) | 19(2)
19A(2) | (1) | 19A(1)
19A(2)(a) | 20A(1) | 20A(1)
19A(2)(b)(ii) | (3)(a) | 19A(3)(a)
19A(3) | (1) | 19A(1)
19A(3)(a) | 20 | 20
19A(3)(a) | 20A | 20A
19A(4) | (1) | 19A(1)
19A(5) | (1) | 19A(1)
19A(6) | (1) | 19A(1)
20(2) | (1) | 20(1)
20A(1) | (2) | 20A(2)
20A(2) | (1) | 20A(1)
20A(3) | (1) | 20A(1)
20A(3)(a) | (2) | 20A(2)
20A(3)(a) | (2) | 20A(2)
20A(4) | (1) | 20A(1)
20A(5) | (1) | 20A(1)
20A(6) | (1) | 20A(1)
20B(1) | 20 | 20
20B(2)(b)(ii) | 20A(1) | 20A(1)
20B(3)(a) | (2) | 20B(2)
20B(3)(b) | (2) | 20B(2)
20B(4) | (2) | 20B(2)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Insolvency, Restructuring and Dissolution Act 2018. -/
noncomputable def toInsolvencyRestructuringAndDissolutionAct : Tree Ref := refs% "
9(a) | 230 | 230
9(a) | 231 | 231
9(a) | 373 | 373
9(a) | 374 | 374
9(b) | 130(1) | 130(1)
9(b) | 328 | 328
9(c) | 66 | 66
10 | 67 | 67
10 | 101 | 101
10 | 224 | 224
10 | 225 | 225
10 | 228 | 228
10 | 361 | 361
10 | 362 | 362
10 | 366 | 366
10 | 438 | 438
11(2) | 218 | 218
11(2) | 219 | 219
11(2) | 345 | 345
11(2) | 346 | 346
11(2)(b) | 219 | 219
11(2)(b) | 346 | 346
12(b) | 94(11) | 94(11)
16(1)(b) | 94(11) | 94(11)"

theorem toInsolvencyRestructuringAndDissolutionAct_checked : Checked provisions InsolvencyRestructuringAndDissolutionAct.provisions toInsolvencyRestructuringAndDissolutionAct .nil :=
  checked InsolvencyRestructuringAndDissolutionAct.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
17A(4)(a) | 5 | Chap5
17A(4)(a) | 5A | Chap5A
17B(4)(a) | 5 | Chap5
17B(4)(a) | 5A | Chap5A"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
17A(6) | 2(1) | 2(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

/-- To Legal Profession Act 1966. -/
noncomputable def toLegalProfessionAct : Tree Ref := refs% "
19A(2)(b)(i)(B) | 2(1) | 2(1)"

theorem toLegalProfessionAct_checked : Checked provisions LegalProfessionAct.provisions toLegalProfessionAct .nil :=
  checked LegalProfessionAct.sorted (by decide +kernel)

/-- To Evidence Act 1893. -/
noncomputable def toEvidenceAct : Tree Ref := refs% "
19A(2)(b)(i)(C) | 3(7)(a) | 3(7)(a)"

theorem toEvidenceAct_checked : Checked provisions EvidenceAct.provisions toEvidenceAct .nil :=
  checked EvidenceAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
21 | 59A | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨236, 107, 0, 1, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toInsolvencyRestructuringAndDissolutionAct.size + toPenalCode.size + toLimitedLiabilityPartnershipsAct.size + toLegalProfessionAct.size + toEvidenceAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toInsolvencyRestructuringAndDissolutionAct_checked
#print axioms toPenalCode_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked
#print axioms toLegalProfessionAct_checked
#print axioms toEvidenceAct_checked

end Law.PaymentAndSettlementSystemsFinalityAndNettingAct
