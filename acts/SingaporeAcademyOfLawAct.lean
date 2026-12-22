import Law
import Tables.SingaporeAcademyOfLawAct
import Tables.LegalProfessionAct
import Tables.IncomeTaxAct
import Tables.RegistrationOfDeedsAct
/-! Singapore Academy of Law Act 1988. 2020 Revised Edition. 37 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.SingaporeAcademyOfLawAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2 | 3 | 3
2 | 5 | 5
4(2)(k) | (1)(l) | 4(1)(l)
5(1)(h) | (g) | 5(1)(g)
5(2) | (1)(h) | 5(1)(h)
5(3) | (1)(h) | 5(1)(h)
5(4) | (3) | 5(3)
10(2) | (1) | 10(1)
10(2) | 27 | 27
10(5) | (1) | 10(1)
10(6) | (5) | 10(5)
11(2) | (3) | 11(3)
12(b) | 5(1)(h) | 5(1)(h)
14(c)(ii) | 16 | 16
14(c)(ii) | 18 | 18
16(1)(c) | 14(c) | 14(c)
16(5) | (4) | 16(4)
16(5) | 18 | 18
18(2) | (1) | 18(1)
21(2)(b) | (3)(a) | 21(3)(a)
21(3)(a) | (2) | 21(2)
21(3)(b) | (2)(b) | 21(2)(b)
24(5) | (2) | 24(2)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Legal Profession Act 1966. -/
noncomputable def toLegalProfessionAct : Tree Ref := refs% "
2 | 15 | 15
2 | 3 | 3
2 | 37 | 37
2 | 2 | 2
14(a) | 25 | 25
14(c)(i) | 36B | 36B
14(c)(i) | 36D | 36D
14(c)(ii) | 176(1) | 176(1)
16(1)(c) | 36B | 36B
16(1)(c) | 36D | 36D
16(1)(c) | 176(1) | 176(1)"

theorem toLegalProfessionAct_checked : Checked provisions LegalProfessionAct.provisions toLegalProfessionAct .nil :=
  checked LegalProfessionAct.sorted (by decide +kernel)

/-- To Income Tax Act 1947. -/
noncomputable def toIncomeTaxAct : Tree Ref := refs% "
23 | First | Sch1
23 | 13(1)(e) | 13(1)(e)"

theorem toIncomeTaxAct_checked : Checked provisions IncomeTaxAct.provisions toIncomeTaxAct .nil :=
  checked IncomeTaxAct.sorted (by decide +kernel)

/-- To Registration of Deeds Act 1988. -/
noncomputable def toRegistrationOfDeedsAct : Tree Ref := refs% "
24(5) | 11 | 11"

theorem toRegistrationOfDeedsAct_checked : Checked provisions RegistrationOfDeedsAct.provisions toRegistrationOfDeedsAct .nil :=
  checked RegistrationOfDeedsAct.sorted (by decide +kernel)

def counts : Counts := ⟨164, 37, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toLegalProfessionAct.size + toIncomeTaxAct.size + toRegistrationOfDeedsAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toLegalProfessionAct_checked
#print axioms toIncomeTaxAct_checked
#print axioms toRegistrationOfDeedsAct_checked

end Law.SingaporeAcademyOfLawAct
