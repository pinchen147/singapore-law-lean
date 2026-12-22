import Law
import Tables.CarriageByAirAct
import Tables.CivilLawAct
import Tables.LimitationAct
/-! Carriage by Air Act 1988. 2020 Revised Edition. 207 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.CarriageByAirAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 2 | 2
Sch1:Art2(1) | 1 | Sch1:Art1
Sch1:Art3(2) | 22 | Sch1:Art22
Sch1:Art4 | 3 | Sch1:Art3
Sch1:Art4(2) | 3 | Sch1:Art3
Sch1:Art4(2) | 22 | Sch1:Art22
Sch1:Art4(2) | (2) | Sch1:Art4(2)
Sch1:Art5(2) | 9 | Sch1:Art9
Sch1:Art9 | 8 | Sch1:Art8
Sch1:Art9 | (c) | Sch1:Art4(c)
Sch1:Art9 | 22 | Sch1:Art22
Sch1:Art9 | (2) | Sch1:Art4(2)
Sch1:Art12(4) | 13 | Sch1:Art13
Sch1:Art14 | 12 | Sch1:Art12
Sch1:Art14 | 13 | Sch1:Art13
Sch1:Art15(1) | 12 | Sch1:Art12
Sch1:Art15(1) | 13 | Sch1:Art13
Sch1:Art15(1) | 14 | Sch1:Art14
Sch1:Art15(2) | 12 | Sch1:Art12
Sch1:Art15(2) | 13 | Sch1:Art13
Sch1:Art15(2) | 14 | Sch1:Art14
Sch1:Art23(1) | (1) | Sch1:Art23(1)
Sch1:Art24(1) | 18 | Sch1:Art18
Sch1:Art24(1) | 19 | Sch1:Art19
Sch1:Art24(2) | 17 | Sch1:Art17
Sch1:Art25 | 22 | Sch1:Art22
Sch1:Art25 | 25A | Sch3:Art25A
Sch1:Art25(1) | 22 | Sch1:Art22
Sch1:Art25(3) | (1) | Sch1:Art25(1)
Sch1:Art25(3) | (2) | Sch1:Art25(2)
Sch1:Art30(1) | 1 | Sch1:Art1
Sch1:Art31(1) | 1 | Sch1:Art1
Sch1:Art32 | 28 | Sch1:Art28
Sch1:Art34 | 3 | Sch1:Art3
Sch1:Art34 | 9 | Sch1:Art9
Sch1:Art40(3) | 40A | Sch3:Art40A
Sch1:Art40(1) | 37 | Sch1:Art37
Sch1:Art40(1) | (2) | Sch1:Art40(2)
Sch1:Art40(1) | 40 | Sch1:Art40
Sch1:Art40(1) | (1) | Sch1:Art40(1)
Sch1:Art41 | 2 | Sch1:Art2
Sch1:Art41 | 2 | Sch1:Art2
Sch2 | 2 | 2
Sch2:Art2(1) | 1 | Sch2:Art1
Sch2:Art4(3)(g) | 22(2) | Sch2:Art22(2)
Sch2:Art5(2) | 9 | Sch2:Art9
Sch2:Art8(m) | 22(2) | Sch2:Art22(2)
Sch2:Art9 | 8(a) | Sch2:Art8(a)
Sch2:Art12(4) | 13 | Sch2:Art13
Sch2:Art14 | 12 | Sch2:Art12
Sch2:Art14 | 13 | Sch2:Art13
Sch2:Art15(1) | 12 | Sch2:Art12
Sch2:Art15(1) | 13 | Sch2:Art13
Sch2:Art15(1) | 14 | Sch2:Art14
Sch2:Art15(2) | 12 | Sch2:Art12
Sch2:Art15(2) | 13 | Sch2:Art13
Sch2:Art15(2) | 14 | Sch2:Art14
Sch2:Art24(1) | 18 | Sch2:Art18
Sch2:Art24(1) | 19 | Sch2:Art19
Sch2:Art24(2) | 17 | Sch2:Art17
Sch2:Art30(1) | 1 | Sch2:Art1
Sch2:Art31(1) | 1 | Sch2:Art1
Sch2:Art32 | 28 | Sch2:Art28
Sch2:Art41 | 2 | Sch2:Art2
Sch2:Art41 | 2 | Sch2:Art2
Sch3 | 2 | 2
Sch3:Art2(1) | 1 | Sch3:Art1
Sch3:Art3(2) | (1)(c) | Sch3:Art3(1)(c)
Sch3:Art3(2) | 22 | Sch3:Art22
Sch3:Art4(1) | 3 | Sch3:Art3
Sch3:Art4(1) | (1) | Sch3:Art4(1)
Sch3:Art4(2) | 3 | Sch3:Art3
Sch3:Art4(2) | (1)(c) | Sch3:Art4(1)(c)
Sch3:Art4(2) | (1)(c) | Sch3:Art4(1)(c)
Sch3:Art4(2) | 22 | Sch3:Art22
Sch3:Art4(2) | (2) | Sch3:Art4(2)
Sch3:Art5(3) | (2) | Sch3:Art5(2)
Sch3:Art7(b) | (2) | Sch3:Art5(2)
Sch3:Art7(b) | 5 | Sch3:Art5
Sch3:Art9 | 5 | Sch3:Art5
Sch3:Art9 | 8 | Sch3:Art8
Sch3:Art10(1) | (2) | Sch3:Art5(2)
Sch3:Art10(1) | 5 | Sch3:Art5
Sch3:Art10(3) | (1) | Sch3:Art10(1)
Sch3:Art10(3) | (2) | Sch3:Art10(2)
Sch3:Art10(3) | (2) | Sch3:Art5(2)
Sch3:Art10(3) | 5 | Sch3:Art5
Sch3:Art12(4) | 13 | Sch3:Art13
Sch3:Art13(1) | 12 | Sch3:Art12
Sch3:Art14 | 12 | Sch3:Art12
Sch3:Art14 | 13 | Sch3:Art13
Sch3:Art15(1) | 12 | Sch3:Art12
Sch3:Art15(1) | 13 | Sch3:Art13
Sch3:Art15(1) | 14 | Sch3:Art14
Sch3:Art15(2) | 12 | Sch3:Art12
Sch3:Art15(2) | 13 | Sch3:Art13
Sch3:Art15(2) | 14 | Sch3:Art14
Sch3:Art17 | 18 | Sch1:Art18
Sch3:Art19 | 20 | Sch1:Art20
Sch3:Art19 | 21 | Sch1:Art21
Sch3:Art22(5) | 22 | Sch3:Art22
Sch3:Art23(2) | (1) | Sch3:Art23(1)
Sch3:Art23(2) | 24 | Sch1:Art24
Sch3:Art23(2) | 25 | Sch1:Art25
Sch3:Art23(2) | 22 | Sch3:Art22
Sch3:Art25A(1) | 22 | Sch3:Art22
Sch3:Art25A(2) | (1) | Sch3:Art25A(1)
Sch3:Art25A(2) | (2) | Sch3:Art25A(2)
Sch3:Art30(1) | 1 | Sch3:Art1
Sch3:Art31(1) | 1 | Sch3:Art1
Sch3:Art32 | 28 | Sch3:Art28
Sch3:Art32 | 33 | Sch1:Art33
Sch3:Art32 | (3) | Sch3:Art5(3)
Sch3:Art32 | 5 | Sch3:Art5
Sch3:Art32 | 34 | Sch1:Art34
Sch3:Art32 | 3 | Sch3:Art3
Sch3:Art32 | 8 | Sch3:Art8
Sch3:Art40A(1) | 37 | Sch3:Art37
Sch3:Art40A(1) | (2) | Sch3:Art40A(2)
Sch3:Art40A(1) | 40 | Sch3:Art40
Sch3:Art40A(1) | (1) | Sch3:Art40A(1)
Sch3:Art41 | 2 | Sch3:Art2
Sch3:Art41 | (1) | Sch3:Art2(1)
Sch3:Art41 | 2 | Sch3:Art2
2 | Second | Sch2
2 | First | Sch1
2 | Third | Sch3
3(2) | First | Sch1
3(2) | Second | Sch2
3(2) | Third | Sch3
4(2) | 40A(2) | Sch3:Art40A(2)
4(2) | First | Sch1
4(2) | Third | Sch3
5 | 17 | Sch3:Art17
5 | First | Sch1
5 | Second | Sch2
5 | Third | Sch3
6(1) | 22 | Sch3:Art22
6(1) | First | Sch1
6(1) | Second | Sch2
6(1) | Third | Sch3
6(1) | 22(1) | Sch3:Art22(1)
6(1) | First | Sch1
6(1) | Second | Sch2
6(1) | Third | Sch3
6(2) | 22 | Sch3:Art22
6(2) | First | Sch1
6(2) | Second | Sch2
6(2) | Third | Sch3
6(3) | (2) | 6(2)
6(3) | 22 | Sch3:Art22
6(3) | First | Sch1
6(3) | Second | Sch2
6(3) | Third | Sch3
6(4) | 22 | Sch3:Art22
6(4) | First | Sch1
6(4) | Second | Sch2
6(4) | Third | Sch3
6(5) | 22 | Sch3:Art22
6(5) | First | Sch1
6(5) | Third | Sch3
6(5) | 25A | Sch3:Art25A
6(5) | First | Sch1
6(5) | Third | Sch3
7 | 26(2) | Sch3:Art26(2)
7 | First | Sch1
7 | Second | Sch2
7 | Third | Sch3
8(2) | 29 | Sch3:Art29
8(2) | First | Sch1
8(2) | Second | Sch2
8(2) | Third | Sch3
8(4) | (1) | 8(1)
8(4) | (2) | 8(2)
8(4) | (3) | 8(3)
8(4) | 29 | Sch3:Art29
8(4) | First | Sch1
8(4) | Second | Sch2
8(4) | Third | Sch3
9 | 21 | Sch3:Art21
9 | First | Sch1
9 | Second | Sch2
9 | Third | Sch3
11(1) | First | Sch1
11(1) | Second | Sch2
11(1) | Third | Sch3
11(1) | 28 | Sch3:Art28
11(1) | First | Sch1
11(1) | Second | Sch2
11(1) | Third | Sch3
12 | First | Sch1
12 | Third | Sch3
12 | First | Sch1
12 | Third | Sch3"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def ownMissing : Tree Ref := refs% "
9 | 21 | Sch3:Art21 | misread by the checker"

theorem own_checked : Checked provisions provisions own ownMissing :=
  checked sorted (by decide +kernel)

/-- To Civil Law Act 1909. -/
noncomputable def toCivilLawAct : Tree Ref := refs% "
5 | 20 | 20"

theorem toCivilLawAct_checked : Checked provisions CivilLawAct.provisions toCivilLawAct .nil :=
  checked CivilLawAct.sorted (by decide +kernel)

/-- To Limitation Act 1959. -/
noncomputable def toLimitationAct : Tree Ref := refs% "
8(3) | 4 | 4
8(3) | 29 | 29"

theorem toLimitationAct_checked : Checked provisions LimitationAct.provisions toLimitationAct .nil :=
  checked LimitationAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
Sch1 | I | treaty
Sch3 | I | treaty
Sch3:Art30(3) | 30A | treaty"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

/-- Not settled by the words as printed, so not looked up. -/
noncomputable def unclear : Tree Aside := aside% "
Sch1:Art3(2) | (1)(c) | treatyNumbering
Sch1:Art4 | (1) | treatyNumbering
Sch1:Art4(2) | (1)(c) | treatyNumbering
Sch1:Art4(2) | (1)(c) | treatyNumbering
Sch2:Art9 | (i) | treatyNumbering
Sch3:Art2(3) | (2) | treatyNumbering
Sch3:Art22(5) | (2)(b) | treatyNumbering"

theorem unclear_placed : Placed provisions unclear := placed (by decide +kernel)

def counts : Counts := ⟨442, 197, 1, 3, 7⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toCivilLawAct.size + toLimitationAct.size, ownMissing.size, outside.size, unclear.size⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toCivilLawAct_checked
#print axioms toLimitationAct_checked

end Law.CarriageByAirAct
