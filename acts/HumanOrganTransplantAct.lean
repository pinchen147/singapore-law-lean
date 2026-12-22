import Law
import Tables.HumanOrganTransplantAct
import Tables.MedicalRegistrationAct
import Tables.LimitedLiabilityPartnershipsAct
/-! Human Organ Transplant Act 1987. 2020 Revised Edition. 86 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.HumanOrganTransplantAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 2 | 2
Sch2 | 2 | 2
Sch2 | 31(1) | 31(1)
2 | 3 | 3
2(a) | (b) | 2(b)
2(a) | First | Sch1
2(b) | 4 | Part4
2(b) | 4A | Part4A
2(b) | Second | Sch2
2(b) | 16(1) | 16(1)
4(2) | (1) | 4(1)
6(1) | 4 | 4
6(2) | (1) | 6(1)
6(2) | 4 | 4
6(3) | (1) | 6(1)
8(1) | 4(1) | 4(1)
8(2) | (1) | 8(1)
9(1) | 8 | 8
9(2) | (1) | 9(1)
9(3) | (1) | 9(1)
10(1) | 8 | 8
10(2) | (1) | 10(1)
10(2) | 9(1) | 9(1)
11 | 4 | 4
11(a) | 8(1) | 8(1)
11(b) | 8(1) | 8(1)
11(b) | 10(1) | 10(1)
12 | 4 | 4
13(1) | (4) | 13(4)
13(1) | (5) | 13(5)
13(2) | (1) | 13(1)
13(3)(e) | (d) | 13(3)(d)
13(4) | (1) | 13(1)
13(4) | (3) | 13(3)
13(5) | (1) | 13(1)
13(5) | (3) | 13(3)
13(6) | (5) | 13(5)
13(6) | (1) | 13(1)
13(7) | (1) | 13(1)
13(7) | (3) | 13(3)
13(8)(b) | 4 | 4
13(8)(b) | 4A | Part4A
14(3) | (1) | 14(1)
15(2) | (1) | 15(1)
15(2)(c) | (a) | 15(2)(a)
15(2)(c)(i) | 13 | 13
15(3) | (1) | 15(1)
15(4) | (1) | 15(1)
16(3) | (1) | 16(1)
16(5) | (4) | 16(4)
17(2) | (1) | 17(1)
17(2)(a) | 15(1) | 15(1)
17(3) | (1) | 17(1)
17(4) | (2)(a) | 17(2)(a)
17(4) | (b) | 17(2)(b)
18(2) | (1) | 18(1)
20(3) | (1) | 20(1)
21(2) | (1)(a) | 21(1)(a)
21(2) | (b) | 21(1)(b)
21(3) | (1)(c) | 21(1)(c)
21(4) | (1)(f) | 21(1)(f)
22(2) | (1)(a) | 22(1)(a)
22(3) | (1)(a) | 22(1)(a)
22(4) | (1)(b) | 22(1)(b)
23(2) | (1)(a) | 23(1)(a)
23(3) | (1)(a) | 23(1)(a)
23(4) | (1)(a) | 23(1)(a)
23(5) | (1)(b) | 23(1)(b)
23(6) | (1)(a) | 23(1)(a)
23(7) | (6) | 23(6)
24(1) | (3) | 24(3)
25(a) | 21(1)(a) | 21(1)(a)
25(a) | (b) | 21(1)(b)
25(b) | 22(1)(a) | 22(1)(a)
27(1) | 4(1) | 4(1)
27(1) | 2 | Part2
27(2) | (1) | 27(1)
28(2) | (1) | 28(1)
28(3) | (1) | 28(1)
29(2) | (1) | 29(1)
31(1) | Second | Sch2
31(2) | (1) | 31(1)
32(2) | (1) | 32(1)
32(2)(d) | 13(4) | 13(4)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Medical Registration Act 1997. -/
noncomputable def toMedicalRegistrationAct : Tree Ref := refs% "
28(2)(b) | 39(1) | 39(1)"

theorem toMedicalRegistrationAct_checked : Checked provisions MedicalRegistrationAct.provisions toMedicalRegistrationAct .nil :=
  checked MedicalRegistrationAct.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
29(5) | 2(1) | 2(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

def counts : Counts := ⟨219, 86, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toMedicalRegistrationAct.size + toLimitedLiabilityPartnershipsAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toMedicalRegistrationAct_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked

end Law.HumanOrganTransplantAct
