import Law
import Tables.LeaseAgreementsForRetailPremisesAct2023
import Tables.SupremeCourtOfJudicatureAct
/-! Lease Agreements for Retail Premises Act 2023. Act 28 of 2023. 111 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.LeaseAgreementsForRetailPremisesAct2023

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 2(1) | 2(1)
Sch1 | 31 | 31
Sch1:1 | (b) | 2(1)(b)
Sch1:1 | 2(1) | 2(1)
Sch1:2 | 1 | Sch1:1
Sch2 | 2(1) | 2(1)
Sch2 | 31 | 31
Sch2:2 | 1 | Sch2:1
Sch2:2 | 1(b) | Sch2:1(b)
2(1) | 10(1) | 10(1)
2(1) | 3(1) | 3(1)
2(1) | 5(1) | 5(1)
2(1) | 3 | 3
2(1) | 9(1) | 9(1)
2(1) | 10(2)(b) | 10(2)(b)
2(1) | 10(2)(a) | 10(2)(a)
2(1)(a) | 3 | Part3
2(1)(b) | First | Sch1
2(1)(b) | 34 | 34
2(1)(b) | Second | Sch2
2(1)(b) | 4(2) | 4(2)
2(4) | 6(1) | 6(1)
2(4)(d) | 6(4)(b) | 6(4)(b)
2(4)(d) | 23(5)(b) | 23(5)(b)
2(4)(d) | 24(5)(b) | 24(5)(b)
5(1) | (3) | 5(3)
5(3)(b) | (2) | 5(2)
5(6) | (4)(a) | 5(4)(a)
5(6) | (4)(b) | 5(4)(b)
6(4) | (2) | 6(2)
6(5) | (1) | 6(1)
6(6) | 4 | Part4
8(e)(ii) | 23 | 23
8(e)(ii) | 24 | 24
8(e)(ii) | 14 | 14
8(e)(ii) | 25 | 25
9(2)(a) | 10(2)(c) | 10(2)(c)
9(2)(b) | 10(2)(c) | 10(2)(c)
9(2)(c)(i) | 10(2)(c) | 10(2)(c)
9(3) | 10(2)(c) | 10(2)(c)
9(4) | (2) | 9(2)
9(4) | (3) | 9(3)
10(2)(c) | 9(3) | 9(3)
10(3) | (2)(e) | 10(2)(e)
12(1) | 11 | 11
12(2) | (1) | 12(1)
12(2) | 10(2)(c) | 10(2)(c)
13(3) | (2) | 13(2)
14 | 10(2)(e) | 10(2)(e)
16(2)(f) | (g) | 16(2)(g)
16(2)(g) | 25(4) | 25(4)
17(1) | 18 | 18
17(2) | (1) | 17(1)
17(2) | 11 | 11
17(2) | 12 | 12
17(3) | (1) | 17(1)
17(3) | 23(2) | 23(2)
17(4) | 18(1) | 18(1)
17(4) | (2) | 18(2)
18(1) | 17(1) | 17(1)
18(1) | 17(2) | 17(2)
18(2) | (1) | 18(1)
18(2) | 20 | 20
19 | 20 | 20
20(1) | 18(2) | 18(2)
20(1) | 19 | 19
20(2) | (1) | 20(1)
20(2)(a) | 18(1) | 18(1)
21(1) | 22 | 22
21(2) | (1) | 21(1)
21(2) | 24(2) | 24(2)
22 | 21(1) | 21(1)
22(i) | 14 | 14
22(i) | 25(4) | 25(4)
23(3) | (2) | 23(2)
23(5) | (3) | 23(3)
24(3) | (2) | 24(2)
24(5) | (3) | 24(3)
25(1) | 12(3) | 12(3)
25(1) | 10(2)(c) | 10(2)(c)
25(4) | 24 | 24
25(6)(a) | 27 | 27
26(1) | 23 | 23
26(1) | 24 | 24
26(3) | (4) | 26(4)
26(3)(b) | 33 | 33
27(1) | 14 | 14
27(1) | 25(4) | 25(4)
27(5) | (4) | 27(4)
27(6) | (4) | 27(4)
27(7) | (4) | 27(4)
27(8) | (7)(b) | 27(7)(b)
27(8)(a) | 25 | 25
28(1) | 25(4) | 25(4)
28(2) | 26 | 26
28(2) | 27 | 27
29(2) | (1) | 29(1)
31 | First | Sch1
31 | Second | Sch2
33(2) | (1) | 33(1)
33(2) | 26 | 26
33(2) | 27 | 27
34(2) | (1) | 34(1)
34(3) | (1) | 34(1)
34(3) | 33 | 33
35(1) | 2(1) | 2(1)
35(1) | 2(5) | 2(5)
35(1)(a) | 3 | Part3
35(1)(c) | (b) | 35(1)(b)
35(3) | (2) | 35(2)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Supreme Court of Judicature Act 1969. -/
noncomputable def toSupremeCourtOfJudicatureAct : Tree Ref := refs% "
33(1) | 80(3) | 80(3)"

theorem toSupremeCourtOfJudicatureAct_checked : Checked provisions SupremeCourtOfJudicatureAct.provisions toSupremeCourtOfJudicatureAct .nil :=
  checked SupremeCourtOfJudicatureAct.sorted (by decide +kernel)

def counts : Counts := ⟨325, 111, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toSupremeCourtOfJudicatureAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toSupremeCourtOfJudicatureAct_checked

end Law.LeaseAgreementsForRetailPremisesAct2023
