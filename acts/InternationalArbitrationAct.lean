import Law
import Tables.InternationalArbitrationAct
import Tables.InterpretationAct
import Tables.SupremeCourtOfJudicatureAct
import Tables.PrisonsAct
import Tables.PatentsAct
import Tables.ReciprocalEnforcementOfCommonwealthJudgmentsAct
import Tables.ReciprocalEnforcementOfForeignJudgmentsAct
/-! International Arbitration Act 1994. 2020 Revised Edition. 190 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.InternationalArbitrationAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 2 | 2
Sch1:1(2) | 8 | Sch1:Art8
Sch1:1(2) | 9 | Sch1:Art9
Sch1:1(2) | 35 | Sch1:Art35
Sch1:1(2) | 36 | Sch1:Art36
Sch1:1(4) | (3) | Sch1:1(3)
Sch1:Art2(d) | 28 | Sch1:Art28
Sch1:Art2(f) | 25(a) | Sch1:Art25(a)
Sch1:Art2(f) | 32(2)(a) | Sch1:Art32(2)(a)
Sch1:Art6 | 11(3) | Sch1:Art11(3)
Sch1:Art6 | 11(4) | Sch1:Art11(4)
Sch1:Art6 | 13(3) | Sch1:Art13(3)
Sch1:Art6 | 14 | Sch1:Art14
Sch1:Art6 | 16(3) | Sch1:Art16(3)
Sch1:Art6 | 34(2) | Sch1:Art34(2)
Sch1:Art8(2) | (1) | Sch1:Art8(1)
Sch1:Art11(2) | (4) | Sch1:Art11(4)
Sch1:Art11(2) | (5) | Sch1:Art11(5)
Sch1:Art11(3)(a) | 6 | Sch1:Art6
Sch1:Art11(3)(b) | 6 | Sch1:Art6
Sch1:Art11(4)(c) | 6 | Sch1:Art6
Sch1:Art11(5) | (3) | Sch1:Art11(3)
Sch1:Art11(5) | (4) | Sch1:Art11(4)
Sch1:Art11(5) | 6 | Sch1:Art6
Sch1:Art13(1) | (3) | Sch1:Art13(3)
Sch1:Art13(2) | 12(2) | Sch1:Art12(2)
Sch1:Art13(3) | (2) | Sch1:Art13(2)
Sch1:Art13(3) | 6 | Sch1:Art6
Sch1:Art14(1) | 6 | Sch1:Art6
Sch1:Art14(2) | 13(2) | Sch1:Art13(2)
Sch1:Art14(2) | 12(2) | Sch1:Art12(2)
Sch1:Art15 | 13 | Sch1:Art13
Sch1:Art15 | 14 | Sch1:Art14
Sch1:Art16(3) | (2) | Sch1:Art16(2)
Sch1:Art16(3) | 6 | Sch1:Art6
Sch1:Art20(2) | (1) | Sch1:Art20(1)
Sch1:Art25(a) | 23(1) | Sch1:Art23(1)
Sch1:Art25(b) | 23(1) | Sch1:Art23(1)
Sch1:Art30(2) | 31 | Sch1:Art31
Sch1:Art31(2) | 30 | Sch1:Art30
Sch1:Art31(3) | 20(1) | Sch1:Art20(1)
Sch1:Art31(4) | (1) | Sch1:Art31(1)
Sch1:Art32(1) | (2) | Sch1:Art32(2)
Sch1:Art32(3) | 33 | Sch1:Art33
Sch1:Art32(3) | 34(4) | Sch1:Art34(4)
Sch1:Art33(2) | (1) (a) | Sch1:Art33(1)(a)
Sch1:Art33(4) | (1) | Sch1:Art33(1)
Sch1:Art33(4) | (3) | Sch1:Art33(3)
Sch1:Art33(5) | 31 | Sch1:Art31
Sch1:Art34(1) | (2) | Sch1:Art34(2)
Sch1:Art34(1) | (3) | Sch1:Art34(3)
Sch1:Art34(2) | 6 | Sch1:Art6
Sch1:Art34(2)(a)(i) | 7 | Sch1:Art7
Sch1:Art34(3) | 33 | Sch1:Art33
Sch1:Art35(1) | 36 | Sch1:Art36
Sch1:Art35(2) | 7 | Sch1:Art7
Sch1:Art36(1)(a)(i) | 7 | Sch1:Art7
Sch1:Art36(2) | (1)(a)(v) | Sch1:Art36(1)(a)(v)
Sch2 | 27(1) | 27(1)
Sch2:ArtI(3) | X | Sch2:ArtX
Sch2:ArtIV(1)(b) | II | Sch2:ArtII
Sch2:ArtV(1)(a) | II | Sch2:ArtII
Sch2:ArtVI | V | Sch2:ArtV
Sch2:ArtIX(1) | VIII | Sch2:ArtVIII
Sch2:ArtXIII(2) | X | Sch2:ArtX
Sch2:ArtXV | VIII | Sch2:ArtVIII
Sch2:ArtXV(a) | VIII | Sch2:ArtVIII
Sch2:ArtXV(b) | IX | Sch2:ArtIX
Sch2:ArtXV(c) | I | Sch2:ArtI
Sch2:ArtXV(c) | X | Sch2:ArtX
Sch2:ArtXV(c) | XI | Sch2:ArtXI
Sch2:ArtXV(d) | XII | Sch2:ArtXII
Sch2:ArtXV(e) | XIII | Sch2:ArtXIII
Sch2:ArtXVI(2) | VIII | Sch2:ArtVIII
2(1) | 8(2) | 8(2)
2(1) | (3) | 8(3)
2(1) | 2A | 2A
2(1) | 12 | 12
2(1) | First | Sch1
4(2) | (1) | 4(1)
5(3) | (2) | 5(2)
6(2) | (1) | 6(1)
6(3) | (2) | 6(2)
6(5) | 7 | 7
6(5) | 11A | 11A
7(1) | 6 | 6
8(3) | (2) | 8(2)
8A(2)(b) | (a) | 8A(2)(a)
8A(2)(b) | (b) | 8A(2)(b)
9B(1)(c) | (a) | 9B(1)(a)
9B(1)(c) | (b) | 9B(1)(b)
9B(2) | (1) | 9B(1)
9B(2)(a) | (1)(a) | 9B(1)(a)
9B(2)(b) | (1)(b) | 9B(1)(b)
9B(3) | (2) | 9B(2)
9B(3) | (1)(a) | 9B(1)(a)
9B(3) | (b) | 9B(1)(b)
9B(4) | (1)(c) | 9B(1)(c)
9B(4) | (1)(c) | 9B(1)(c)
10(8) | (7) | 10(7)
10(8) | 21 | 21
10(10) | (4) | 10(4)
12(4) | (1)(a) | 12(1)(a)
12(5)(b) | 20(1) | 20(1)
12A(2) | (3) | 12A(3)
12A(2) | (6) | 12A(6)
12A(2) | (1) | 12A(1)
12A(2) | 12(1)(c) | 12(1)(c)
12A(2) | (j) | 12(1)(j)
12A(3) | (2) | 12A(2)
12A(4) | (2) | 12A(2)
12A(5) | (2) | 12A(2)
12A(6) | (2) | 12A(2)
12A(7) | (2) | 12A(2)
12A(7) | (2) | 12A(2)
15A(2) | (1) | 15A(1)
15A(2) | (3) | 15A(3)
15A(2) | (6) | 15A(6)
15A(6) | (5) | 15A(5)
15A(7) | 15 | 15
16(2) | (1) | 16(1)
16(5) | 17 | 17
17(2)(b) | (3) | 17(3)
19B(2) | 19A | 19A
19B(3) | (2) | 19B(2)
19C(2) | (1) | 19C(1)
19C(3) | (1) | 19C(1)
19C(5) | 27(1) | 27(1)
20(1) | (3) | 20(3)
20(2) | (1) | 20(1)
23(3) | (2) | 23(2)
23(4) | (3) | 23(3)
23(4)(b) | (a) | 23(4)(a)
26(2) | (1) | 26(1)
26B(2) | (1) | 26B(1)
26B(4) | (3) | 26B(3)
26C(2) | 19B(1) | 19B(1)
26C(3) | (2) | 26C(2)
26E(1) | 31(4)(a) | 31(4)(a)
26E(2) | 31(4)(b) | 31(4)(b)
26F(1)(b) | 19 | 19
26F(1)(b) | 29 | 29
26F(2) | 19B(1) | 19B(1)
26F(2) | 29(2) | 29(2)
26F(2)(a) | 19B(1) | 19B(1)
26F(2)(b) | 29(2) | 29(2)
27(1) | 12(1)(c) | 12(1)(c)
27(1) | (j) | 12(1)(j)
27(1) | Second | Sch2
29(1) | 19 | 19
29(2) | (1) | 29(1)
31(1) | (2) | 31(2)
31(1) | (4) | 31(4)
31(2)(d) | (3) | 31(3)
31(3) | (2)(d) | 31(2)(d)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
4(2) | 9A | 9A"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

/-- To Supreme Court of Judicature Act 1969. -/
noncomputable def toSupremeCourtOfJudicatureAct : Tree Ref := refs% "
10(11) | 29C | 29C
35 | 80 | 80"

theorem toSupremeCourtOfJudicatureAct_checked : Checked provisions SupremeCourtOfJudicatureAct.provisions toSupremeCourtOfJudicatureAct .nil :=
  checked SupremeCourtOfJudicatureAct.sorted (by decide +kernel)

/-- To Prisons Act 1933. -/
noncomputable def toPrisonsAct : Tree Ref := refs% "
13(3) | 38 | 38"

theorem toPrisonsAct_checked : Checked provisions PrisonsAct.provisions toPrisonsAct .nil :=
  checked PrisonsAct.sorted (by decide +kernel)

/-- To Patents Act 1994. -/
noncomputable def toPatentsAct : Tree Ref := refs% "
26G | 82(2) | 82(2)"

theorem toPatentsAct_checked : Checked provisions PatentsAct.provisions toPatentsAct .nil :=
  checked PatentsAct.sorted (by decide +kernel)

/-- To Reciprocal Enforcement of Commonwealth Judgments Act 1921. -/
noncomputable def toReciprocalEnforcementOfCommonwealthJudgmentsAct : Tree Ref := refs% "
33(2) | 3(5) | 3(5)"

theorem toReciprocalEnforcementOfCommonwealthJudgmentsAct_checked : Checked provisions ReciprocalEnforcementOfCommonwealthJudgmentsAct.provisions toReciprocalEnforcementOfCommonwealthJudgmentsAct .nil :=
  checked ReciprocalEnforcementOfCommonwealthJudgmentsAct.sorted (by decide +kernel)

/-- To Reciprocal Enforcement of Foreign Judgments Act 1959. -/
noncomputable def toReciprocalEnforcementOfForeignJudgmentsAct : Tree Ref := refs% "
33(3) | 7 | 7"

theorem toReciprocalEnforcementOfForeignJudgmentsAct_checked : Checked provisions ReciprocalEnforcementOfForeignJudgmentsAct.provisions toReciprocalEnforcementOfForeignJudgmentsAct .nil :=
  checked ReciprocalEnforcementOfForeignJudgmentsAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
2A(9) | 7 | treaty
3(1) | VIII | treaty
5(2) | 1(3) | treaty
6(1) | 8 | treaty
8(1) | 6 | treaty
8(1) | 11(3) | treaty
8(1) | (4) | treaty
8(2) | 11(3) | treaty
8(2) | (4) | treaty
9 | 10(2) | treaty
9A(1) | 11(3) | treaty
9B(1) | 11(3) | treaty
10(1) | 16(3) | treaty
10(4) | 16(3) | treaty
10(6)(b) | 15 | treaty
10(9) | 16(3) | treaty
10(11) | 16(3) | treaty
12(5) | 28 | treaty
18 | 30 | treaty
19B(2) | 33 | treaty
19B(2) | 34(4) | treaty
19B(3) | 31 | treaty
24 | 34(1) | treaty
24 | 34(2) | treaty
26D(1) | 34(2)(b)(i) | treaty
26D(2) | 34(2)(b)(ii) | treaty
27(1) | 1 | treaty
27(1) | II | treaty"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨551, 162, 0, 28, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toInterpretationAct.size + toSupremeCourtOfJudicatureAct.size + toPrisonsAct.size + toPatentsAct.size + toReciprocalEnforcementOfCommonwealthJudgmentsAct.size + toReciprocalEnforcementOfForeignJudgmentsAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toInterpretationAct_checked
#print axioms toSupremeCourtOfJudicatureAct_checked
#print axioms toPrisonsAct_checked
#print axioms toPatentsAct_checked
#print axioms toReciprocalEnforcementOfCommonwealthJudgmentsAct_checked
#print axioms toReciprocalEnforcementOfForeignJudgmentsAct_checked

end Law.InternationalArbitrationAct
