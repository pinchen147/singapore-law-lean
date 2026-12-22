import Law
import Tables.SingaporeConventionOnMediationAct
import Tables.SupremeCourtOfJudicatureAct
/-! Singapore Convention on Mediation Act 2020. 2020 Revised Edition. 58 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.SingaporeConventionOnMediationAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 2(1) | 2(1)
Sch:Art2(1) | 1 | Sch:Art2(1)
Sch:Art4(2)(b)(ii) | (a) | Sch:Art4(2)(a)
Sch:Art5(1) | 4 | Sch:Art4
Sch:Art5(1)(b)(i) | 4 | Sch:Art4
Sch:Art5(2) | 4 | Sch:Art4
Sch:Art6 | 4 | Sch:Art4
Sch:Art8(3) | 13 | Sch:Art13
Sch:Art12(4)(a) | 4 | Sch:Art4
Sch:Art12(4)(a) | 1 | Sch:Art12(1)
Sch:Art13(4) | 1 | Sch:Art13(1)
Sch:Art14(2) | 13 | Sch:Art13
2(1) | the Schedule | Sch
2(1) | 3 | 3
2(2) | (1) | 2(1)
2(3) | 12 | Sch:Art12
2(3) | 13 | Sch:Art13
3(1) | (2) | 3(2)
3(1) | 1(a) | Sch:1(a)
3(1) | (b) | Sch:1(b)
3(1) | 2 | Sch:Art2
3(2)(b) | 8 | Sch:Art8
3(3) | 12 | Sch:Art12
3(3) | 13 | Sch:Art13
3(3) | (1) | 3(1)
3(3) | (2) | 3(2)
5(1) | 4(1)(a) | 4(1)(a)
5(2)(b) | 4(1)(a) | 4(1)(a)
6(1) | 4(1) | 4(1)
6(1)(b)(iv) | (i) | 6(1)(b)(i)
6(1)(b)(iv) | (ii) | 6(1)(b)(ii)
6(1)(b)(iv) | (iii) | 6(1)(b)(iii)
6(2) | (1) | 6(1)
6(2)(b)(ii) | (a) | 6(2)(a)
6(3) | 4(1) | 4(1)
6(5)(b) | 4(1) | 4(1)
7(1) | 4(1) | 4(1)
7(1) | (2) | 7(2)
7(2) | (1) | 7(1)
7(2)(d) | 4(1) | 4(1)
7(2)(f)(ii) | (i) | 7(2)(f)(i)
7(3) | (1) | 7(1)
7(3) | 4(1) | 4(1)
8 | 5(2) | 5(2)
8 | 4(1)(a) | 4(1)(a)
9 | 4(1) | 4(1)
9 | 4(1) | 4(1)
11(2) | (1) | 11(1)
11(2) | 10 | 10"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Supreme Court of Judicature Act 1969. -/
noncomputable def toSupremeCourtOfJudicatureAct : Tree Ref := refs% "
6(5)(a) | 80(3) | 80(3)
10 | 80(3) | 80(3)"

theorem toSupremeCourtOfJudicatureAct_checked : Checked provisions SupremeCourtOfJudicatureAct.provisions toSupremeCourtOfJudicatureAct .nil :=
  checked SupremeCourtOfJudicatureAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
Sch:Art2(1) | 1 | treaty
Sch:Art12(4)(a) | 1 | treaty
3(1) | 1 | treaty
3(1) | 1 | treaty
3(2)(a) | 1 | treaty
3(2)(a) | 2 | treaty
3(2)(a) | 3 | treaty"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨182, 51, 0, 7, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toSupremeCourtOfJudicatureAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toSupremeCourtOfJudicatureAct_checked

end Law.SingaporeConventionOnMediationAct
