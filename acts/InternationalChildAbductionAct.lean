import Law
import Tables.InternationalChildAbductionAct
import Tables.AdministrationOfMuslimLawAct
import Tables.SupremeCourtOfJudicatureAct
import Tables.LegalAidAndAdviceAct
/-! International Child Abduction Act 2010. 2020 Revised Edition. 74 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.InternationalChildAbductionAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 2(2) | 2(2)
Sch | 3 | 3
Sch | 5 | 5
Sch:Art3(b) | (a) | Sch:Art3(a)
Sch:Art9 | 8 | Sch:Art8
Sch:Art12 | 3 | Sch:Art3
Sch:Art14 | 3 | Sch:Art3
Sch:Art15 | 3 | Sch:Art3
Sch:Art20 | 12 | Sch:Art12
Sch:Art21 | 7 | Sch:Art7
Sch:Art29 | 3 | Sch:Art3
Sch:Art29 | 21 | Sch:Art21
2(1)(a) | (b) | 2(1)(b)
2(1)(b) | 4 | Part4
2(2) | the Schedule | Sch
3 | 1 | Part1
3 | 5 | Part5
3 | the Schedule | Sch
4(2) | (1) | 4(1)
4(3) | (1) | 4(1)
4(3) | (2) | 4(2)
5 | the Schedule | Sch
6(3) | (1) | 6(1)
6(3) | (2) | 6(2)
6(4) | (1) | 6(1)
6(4) | (2) | 6(2)
6(5) | (1) | 6(1)
6(5) | (2) | 6(2)
6(5) | 21 | 21
6(5) | 27 | Sch:Art27
7(3) | (1) | 7(1)
7(3) | (2) | 7(2)
7(4) | (1) | 7(1)
7(4) | (2) | 7(2)
7(4) | 21 | 21
7(4) | 27 | Sch:Art27
8(2) | (1) | 8(1)
9 | 8 | 8
9 | 8 | 8
10(1) | 8 | 8
10(2) | (1) | 10(1)
11(1) | 10 | 10
11(1) | 8 | 8
11(2) | (1) | 11(1)
12 | 8 | 8
13(1) | 8 | 8
13(2) | (1) | 13(1)
13(3) | (1) | 13(1)
13(3) | 10 | 10
14(1) | 15 | Sch:Art15
14(2) | (1) | 14(1)
17 | 8 | 8
17 | 14 | 14
17(b)(i) | 8 | 8
17(b)(ii) | 14 | 14
21 | 24 | Sch:Art24
22(1) | 14 | Sch:Art14
22(2) | (1) | 22(1)
22(3) | 14 | Sch:Art14
22(3) | 30 | Sch:Art30
22(3) | 8 | Sch:Art8
23 | 26 | Sch:Art26
23 | 4 | Part4
24 | 3 | Part3
24 | 4 | Part4"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Administration of Muslim Law Act 1966. -/
noncomputable def toAdministrationOfMuslimLawAct : Tree Ref := refs% "
14(2) | 35A | 35A"

theorem toAdministrationOfMuslimLawAct_checked : Checked provisions AdministrationOfMuslimLawAct.provisions toAdministrationOfMuslimLawAct .nil :=
  checked AdministrationOfMuslimLawAct.sorted (by decide +kernel)

/-- To Supreme Court of Judicature Act 1969. -/
noncomputable def toSupremeCourtOfJudicatureAct : Tree Ref := refs% "
14(2) | 17A(3) | 17A(3)"

theorem toSupremeCourtOfJudicatureAct_checked : Checked provisions SupremeCourtOfJudicatureAct.provisions toSupremeCourtOfJudicatureAct .nil :=
  checked SupremeCourtOfJudicatureAct.sorted (by decide +kernel)

/-- To Legal Aid and Advice Act 1995. -/
noncomputable def toLegalAidAndAdviceAct : Tree Ref := refs% "
15 | 4 | 4
15 | 3 | 3
15 | 3 | 3"

theorem toLegalAidAndAdviceAct_checked : Checked provisions LegalAidAndAdviceAct.provisions toLegalAidAndAdviceAct .nil :=
  checked LegalAidAndAdviceAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
Sch:Art24 | 42 | treaty
Sch:Art26 | 42 | treaty
4(3) | 39 | treaty
4(3) | 40 | treaty"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨139, 70, 0, 4, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toAdministrationOfMuslimLawAct.size + toSupremeCourtOfJudicatureAct.size + toLegalAidAndAdviceAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toAdministrationOfMuslimLawAct_checked
#print axioms toSupremeCourtOfJudicatureAct_checked
#print axioms toLegalAidAndAdviceAct_checked

end Law.InternationalChildAbductionAct
