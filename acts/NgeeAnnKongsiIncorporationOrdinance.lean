import Law
import Tables.NgeeAnnKongsiIncorporationOrdinance
import Tables.CharitiesAct
import Tables.CompaniesAct
/-! Ngee Ann Kongsi (Incorporation) Ordinance 1933. 2020 Revised Edition. 72 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.NgeeAnnKongsiIncorporationOrdinance

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 3(2) | 3(2)
Sch2 | 19(1) | 19(1)
3(2)(b) | First | Sch1
7(3) | 8 | 8
7(4) | (2) | 7(2)
7(5) | (2) | 7(2)
7(5A)(a) | (2) | 7(2)
7(6A)(a) | (6)(a) | 7(6)(a)
7(9) | (5) | 7(5)
7(9) | (5A) | 7(5A)
7(10) | (9) | 7(9)
9A(3) | 7(6)(a) | 7(6)(a)
9A(3) | (6A)(a) | 7(6A)(a)
14(3) | (2) | 14(2)
14(4) | (2) | 14(2)
14(5) | (2) | 14(2)
14(6) | (2) | 14(2)
14(6) | (3) | 14(3)
14(6)(a) | (2) | 14(2)
14(6)(b) | (2) | 14(2)
14(8) | (7) | 14(7)
15 | 13 | 13
16(1) | (1A) | 16(1A)
19(1) | Second | Sch2
19(3) | 8 | 8
20A(2) | (1) | 20A(1)
20A(3) | (1) | 20A(1)
20A(3) | (2) | 20A(2)
20A(5) | (1) | 20A(1)
20A(5) | (2) | 20A(2)
20A(5) | (3) | 20A(3)
20A(5)(c) | (1) | 20A(1)
20A(5)(d) | 6 | 6
20A(6)(b) | (1) | 20A(1)
20A(6)(b) | (3) | 20A(3)
20A(6)(b) | (4) | 20A(4)
20A(6)(b) | (5) | 20A(5)
20A(7) | 20B | 20B
20B(1) | 20A(1)(a) | 20A(1)(a)
20B(1) | (b) | 20A(1)(b)
20B(2) | (1) | 20B(1)
20B(3) | 20A(1)(a) | 20A(1)(a)
20B(3) | (b) | 20A(1)(b)
20B(4) | (3) | 20B(3)
20B(5)(b) | (3) | 20B(3)
20B(6)(d) | (a) | 20B(6)(a)
20B(6)(d) | (b) | 20B(6)(b)
20B(6)(d) | (c) | 20B(6)(c)
20B(6)(e) | (a) | 20B(6)(a)
20B(6)(e) | (b) | 20B(6)(b)
20B(6)(e) | (c) | 20B(6)(c)
20B(6)(e) | (d) | 20B(6)(d)
21(b) | 6(e) | 6(e)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Charities Act 1994. -/
noncomputable def toCharitiesAct : Tree Ref := refs% "
20A(8) | 2(1) | 2(1)"

theorem toCharitiesAct_checked : Checked provisions CharitiesAct.provisions toCharitiesAct .nil :=
  checked CharitiesAct.sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
20B(3) | 157 | 157
20B(5)(a) | 157 | 157"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
Sch2:1 | XXIX | otherDocument
Sch2:2 | VII | otherDocument
Sch2:4 | IV | otherDocument
Sch2:5 | IV | otherDocument
Sch2:6 | IV | otherDocument
Sch2:8 | XIII | otherDocument
Sch2:9 | XVII | otherDocument
Sch2:15(1) | XXI | otherDocument
Sch2:15(2) | XXI | otherDocument
Sch2:15(3) | XXI | otherDocument
Sch2:16 | XX | otherDocument
Sch2:21 | XXIX | otherDocument"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

/-- Not settled by the words as printed, so not looked up. -/
noncomputable def unclear : Tree Aside := aside% "
Sch2:3 | IV | otherPart
Sch2:7 | IV | otherPart
Sch2:15(3) | XXI | otherPart
Sch2:17 | XXIX | otherPart"

theorem unclear_placed : Placed provisions unclear := placed (by decide +kernel)

def counts : Counts := ⟨237, 56, 0, 12, 4⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toCharitiesAct.size + toCompaniesAct.size, 0, outside.size, unclear.size⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toCharitiesAct_checked
#print axioms toCompaniesAct_checked

end Law.NgeeAnnKongsiIncorporationOrdinance
