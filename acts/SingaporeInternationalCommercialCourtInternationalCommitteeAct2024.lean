import Law
import Tables.SingaporeInternationalCommercialCourtInternationalCommitteeAct2024
import Tables.ConstitutionOfTheRepublicOfSingapore
import Tables.LegalProfessionAct
import Tables.SupremeCourtOfJudicatureAct
/-! Singapore International Commercial Court (International Committee) Act 2024. Act 44 of 2024. 75 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.SingaporeInternationalCommercialCourtInternationalCommitteeAct2024

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2 | 3(1) | 3(1)
2 | 6 | 6
2 | 4(1)(a) | 4(1)(a)
2 | (b) | 4(1)(b)
2 | (c) | 4(1)(c)
2 | 9(1) | 9(1)
2 | 10 | 10
6(2) | (1) | 6(1)
10(2) | (1) | 10(1)
13(2) | (1) | 13(1)
14(a) | 3(1) | 3(1)
14(h) | 10 | 10"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Constitution of the Republic of Singapore. -/
noncomputable def toConstitutionOfTheRepublicOfSingapore : Tree Ref := refs% "
4(2) | 95(5)(a) | 95(5)(a)"

theorem toConstitutionOfTheRepublicOfSingapore_checked : Checked provisions ConstitutionOfTheRepublicOfSingapore.provisions toConstitutionOfTheRepublicOfSingapore .nil :=
  checked ConstitutionOfTheRepublicOfSingapore.sorted (by decide +kernel)

/-- To Legal Profession Act 1966. -/
noncomputable def toLegalProfessionAct : Tree Ref := refs% "
9(2) | 2(1) | 2(1)
14(a) | 2(1) | 2(1)
14(b) | 2(1) | 2(1)
14(c) | 29(1) | 29(1)
14(d) | 33(1)(a)(ii) | 33(1)(a)(ii)
14(d) | (iii) | 33(1)(a)(iii)
14(e) | 35B(1) | 35B(1)
14(e) | (d) | 35B(1)(d)
14(e) | 36P | 36P
14(f) | 4B | Part4B
14(g) | 36O(1) | 36O(1)
14(h) | 36O(1) | 36O(1)
14(i) | 36O(1) | 36O(1)
14(i) | (a)(ii) | 36O(1)(a)(ii)
14(j) | 36O(1) | 36O(1)
14(k) | 36O(1) | 36O(1)
14(l) | 36P | 36P
14(l) | 36PA | 36PA
14(m) | 36P(1)(a)(i) | 36P(1)(a)(i)
14(m) | (ii) | 36P(1)(a)(ii)
14(m) | (c)(i) | 36P(1)(c)(i)
14(m) | (ii) | 36P(1)(c)(ii)
14(m) | (d)(i) | 36P(1)(d)(i)
14(m) | (ii) | 36P(1)(d)(ii)
14(m) | (2)(a) | 36P(2)(a)
14(m) | (c) | 36P(2)(c)
14(m) | 36PA(1)(a) | 36PA(1)(a)
14(m) | (c) | 36PA(1)(c)
14(m) | (7) | 36PA(7)
14(n) | 36P(1)(b) | 36P(1)(b)
14(n) | (2)(a) | 36P(2)(a)
14(n) | (b) | 36P(2)(b)
14(n) | 36PA(1)(a) | 36PA(1)(a)
14(n) | (b) | 36PA(1)(b)
14(n) | (c) | 36PA(1)(c)
14(o) | 36P(1)(b)(i) | 36P(1)(b)(i)
14(o) | (ii) | 36P(1)(b)(ii)
14(o) | (c)(i) | 36P(1)(c)(i)
14(o) | (ii) | 36P(1)(c)(ii)
14(o) | (d)(i) | 36P(1)(d)(i)
14(o) | (ii) | 36P(1)(d)(ii)
14(o) | (2)(b) | 36P(2)(b)
14(o) | 36PA(1)(b) | 36PA(1)(b)
14(o) | (c) | 36PA(1)(c)
14(p) | 36P(1)(d)(ii) | 36P(1)(d)(ii)
14(q) | 36P(1) | 36P(1)
14(q) | (d) | 36P(1)(d)
14(r) | 36P | 36P
14(r) | (1A) | 36P(1A)
14(r) | (1B) | 36P(1B)
14(s) | 36P(2)(c) | 36P(2)(c)
14(t) | 36P(2) | 36P(2)
14(t) | (c) | 36P(2)(c)
14(u) | 36P(7) | 36P(7)
14(u) | 36PA(5) | 36PA(5)
14(v) | 36PA(1)(c) | 36PA(1)(c)
14(w) | 36PA(1) | 36PA(1)
14(w) | (c) | 36PA(1)(c)
14(x) | 36S(3) | 36S(3)"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def toLegalProfessionActMissing : Tree Ref := refs% "
14(m) | 36P(1)(a)(i) | 36P(1)(a)(i) | text being amended
14(m) | (ii) | 36P(1)(a)(ii) | text being amended
14(m) | (c)(i) | 36P(1)(c)(i) | text being amended
14(m) | (ii) | 36P(1)(c)(ii) | text being amended
14(m) | (d)(i) | 36P(1)(d)(i) | text being amended
14(m) | (ii) | 36P(1)(d)(ii) | text being amended
14(o) | 36P(1)(b)(i) | 36P(1)(b)(i) | text being amended
14(o) | (ii) | 36P(1)(b)(ii) | text being amended
14(o) | (c)(i) | 36P(1)(c)(i) | text being amended
14(o) | (ii) | 36P(1)(c)(ii) | text being amended
14(o) | (d)(i) | 36P(1)(d)(i) | text being amended
14(o) | (ii) | 36P(1)(d)(ii) | text being amended
14(p) | 36P(1)(d)(ii) | 36P(1)(d)(ii) | text being amended
14(r) | (1A) | 36P(1A) | text being amended
14(r) | (1B) | 36P(1B) | text being amended"

theorem toLegalProfessionAct_checked : Checked provisions LegalProfessionAct.provisions toLegalProfessionAct toLegalProfessionActMissing :=
  checked LegalProfessionAct.sorted (by decide +kernel)

/-- To Supreme Court of Judicature Act 1969. -/
noncomputable def toSupremeCourtOfJudicatureAct : Tree Ref := refs% "
14(b) | 18A | 18A
14(j) | 29C | 29C"

theorem toSupremeCourtOfJudicatureAct_checked : Checked provisions SupremeCourtOfJudicatureAct.provisions toSupremeCourtOfJudicatureAct .nil :=
  checked SupremeCourtOfJudicatureAct.sorted (by decide +kernel)

/-- Not settled by the words as printed, so not looked up. -/
noncomputable def unclear : Tree Aside := aside% "
14(r) | (1A)(d) | quotedText"

theorem unclear_placed : Placed provisions unclear := placed (by decide +kernel)

def counts : Counts := ⟨93, 74, 15, 0, 1⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toConstitutionOfTheRepublicOfSingapore.size + toLegalProfessionAct.size + toSupremeCourtOfJudicatureAct.size, toLegalProfessionActMissing.size, 0, unclear.size⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toConstitutionOfTheRepublicOfSingapore_checked
#print axioms toLegalProfessionAct_checked
#print axioms toSupremeCourtOfJudicatureAct_checked

end Law.SingaporeInternationalCommercialCourtInternationalCommitteeAct2024
