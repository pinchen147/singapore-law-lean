import Law
import Tables.CarriageByAirMontrealConvention1999Act
import Tables.CivilLawAct
import Tables.LimitationAct
/-! Carriage by Air (Montreal Convention, 1999) Act 2007. 2020 Revised Edition. 171 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.CarriageByAirMontrealConvention1999Act

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 2 | 2
Sch | 7 | 7
Sch:Art1(4) | V | Sch:ChapV
Sch:Art2(1) | 1 | Sch:Art1
Sch:Art2(3) | 2 | Sch:Art2(2)
Sch:Art3(2) | 1 | Sch:Art3(1)
Sch:Art8(b) | 2 | Sch:Art4(2)
Sch:Art8(b) | 4 | Sch:Art4
Sch:Art9 | 4 | Sch:Art4
Sch:Art9 | 8 | Sch:Art8
Sch:Art10(1) | 2 | Sch:Art4(2)
Sch:Art10(1) | 4 | Sch:Art4
Sch:Art10(3) | 1 | Sch:Art10(1)
Sch:Art10(3) | 2 | Sch:Art10(2)
Sch:Art10(3) | 2 | Sch:Art4(2)
Sch:Art10(3) | 4 | Sch:Art4
Sch:Art12(4) | 13 | Sch:Art13
Sch:Art13(1) | 12 | Sch:Art12
Sch:Art14 | 12 | Sch:Art12
Sch:Art14 | 13 | Sch:Art13
Sch:Art15(1) | 12 | Sch:Art12
Sch:Art15(1) | 13 | Sch:Art13
Sch:Art15(1) | 14 | Sch:Art14
Sch:Art15(2) | 12 | Sch:Art12
Sch:Art15(2) | 13 | Sch:Art13
Sch:Art15(2) | 14 | Sch:Art14
Sch:Art18(3) | 1 | Sch:Art18(1)
Sch:Art20 | 1 | Sch:Art21(1)
Sch:Art20 | 21 | Sch:Art21
Sch:Art21(1) | 1 | Sch:Art17(1)
Sch:Art21(1) | 17 | Sch:Art17
Sch:Art21(2) | 1 | Sch:Art17(1)
Sch:Art21(2) | 17 | Sch:Art17
Sch:Art22(1) | 19 | Sch:Art19
Sch:Art22(4) | 2 | Sch:Art4(2)
Sch:Art22(4) | 4 | Sch:Art4
Sch:Art22(5) | 1 | Sch:Art22(1)
Sch:Art22(5) | 2 | Sch:Art22(2)
Sch:Art22(6) | 21 | Sch:Art21
Sch:Art23(2) | 1 | Sch:Art23(1)
Sch:Art23(2) | 21 | Sch:Art21
Sch:Art23(2) | 1 | Sch:Art22(1)
Sch:Art23(2) | 22 | Sch:Art22
Sch:Art23(2) | 2 | Sch:Art22(2)
Sch:Art23(2) | 22 | Sch:Art22
Sch:Art23(2) | 3 | Sch:Art22(3)
Sch:Art23(2) | 22 | Sch:Art22
Sch:Art23(3) | 1 | Sch:Art23(1)
Sch:Art23(3) | 2 | Sch:Art23(2)
Sch:Art23(3) | 21 | Sch:Art21
Sch:Art23(3) | 22 | Sch:Art22
Sch:Art23(3) | 1 | Sch:Art23(1)
Sch:Art23(3) | 1 | Sch:Art23(1)
Sch:Art23(3) | 2 | Sch:Art23(2)
Sch:Art24(1) | 25 | Sch:Art25
Sch:Art24(1) | 2 | Sch:Art24(2)
Sch:Art24(1) | 21 | Sch:Art21
Sch:Art24(1) | 22 | Sch:Art22
Sch:Art24(1) | 23 | Sch:Art23
Sch:Art24(1) | 1 | Sch:Art23(1)
Sch:Art24(1) | 23 | Sch:Art23
Sch:Art24(3) | 1 | Sch:Art24(1)
Sch:Art24(3) | 2 | Sch:Art24(2)
Sch:Art24(3) | 1 | Sch:Art24(1)
Sch:Art24(3) | 1 | Sch:Art24(1)
Sch:Art30(3) | 1 | Sch:Art30(1)
Sch:Art30(3) | 2 | Sch:Art30(2)
Sch:Art31(1) | 2 | Sch:Art3(2)
Sch:Art31(1) | 3 | Sch:Art3
Sch:Art31(1) | 2 | Sch:Art4(2)
Sch:Art31(1) | 4 | Sch:Art4
Sch:Art33(2) | 1 | Sch:Art33(1)
Sch:Art33(3) | 2 | Sch:Art33(2)
Sch:Art34(2) | 33 | Sch:Art33
Sch:Art34(4) | 2 | Sch:Art34(2)
Sch:Art34(4) | 3 | Sch:Art34(3)
Sch:Art36(1) | 3 | Sch:Art1(3)
Sch:Art36(1) | 1 | Sch:Art1
Sch:Art38(1) | 4 | Sch:Art18(4)
Sch:Art38(1) | 18 | Sch:Art18
Sch:Art38(1) | 1 | Sch:Art1
Sch:Art40 | 39 | Sch:Art39
Sch:Art41(2) | 21 | Sch:Art21
Sch:Art41(2) | 22 | Sch:Art22
Sch:Art41(2) | 23 | Sch:Art23
Sch:Art41(2) | 24 | Sch:Art24
Sch:Art41(2) | 22 | Sch:Art22
Sch:Art42 | 12 | Sch:Art12
Sch:Art46 | 45 | Sch:Art45
Sch:Art46 | 33 | Sch:Art33
Sch:Art48 | 45 | Sch:Art45
Sch:Art51 | 3 | Sch:Art3
Sch:Art51 | 5 | Sch:Art5
Sch:Art51 | 7 | Sch:Art7
Sch:Art51 | 8 | Sch:Art8
Sch:Art53(1) | 6 | Sch:Art53(6)
Sch:Art53(2) | 2 | Sch:Art1(2)
Sch:Art53(2) | 1 | Sch:Art1
Sch:Art53(2) | 1(b) | Sch:Art3(1)(b)
Sch:Art53(2) | 3 | Sch:Art3
Sch:Art53(2) | (b) | Sch:Art5(b)
Sch:Art53(2) | 5 | Sch:Art5
Sch:Art53(2) | 23 | Sch:Art23
Sch:Art53(2) | 33 | Sch:Art33
Sch:Art53(2) | 46 | Sch:Art46
Sch:Art53(2) | (b) | Sch:Art57(b)
Sch:Art53(2) | 57 | Sch:Art57
Sch:Art53(2) | 24 | Sch:Art24
Sch:Art53(8)(e) | 54 | Sch:Art54
Sch:Art55(2) | (a) | Sch:Art55(1)(a)
Sch:Art55(2) | (e) | Sch:Art55(1)(e)
Sch:Art56(3)(a) | 23 | Sch:Art23
Sch:Art56(3)(b) | 28 | Sch:Art28
Sch:Art57(b) | 21 | Sch:Art21
Sch:Art57(b) | 22 | Sch:Art22
Sch:Art57(b) | 2 | Sch:Art24(2)
Sch:Art57(b) | 24 | Sch:Art24
Sch:Art57(b) | 21 | Sch:Art21
Sch:Art57(b) | 22 | Sch:Art22
Sch:Art57(b) | 22 | Sch:Art22
Sch:Art57(b) | 22 | Sch:Art22
Sch:Art57(b) | 21 | Sch:Art21
Sch:Art57(b) | 22 | Sch:Art22
Sch:Art57(b) | 2 | Sch:Art24(2)
Sch:Art57(b) | 24 | Sch:Art24
Sch:Art57(b) | 21 | Sch:Art21
Sch:Art57(b) | 22 | Sch:Art22
Sch:Art57(b) | 22 | Sch:Art22
Sch:Art57(b) | 22 | Sch:Art22
2 | the Schedule | Sch
2 | 34 | Sch:Art34
2 | 13 | 13
3(2) | (1) | 3(1)
4(1) | 53 | Sch:Art53
4(2) | 56 | Sch:Art56
5 | 17 | Sch:Art17
6(1) | 22 | Sch:Art22
6(2) | 1 | Sch:Art22(1)
6(2) | 22 | Sch:Art22
6(3) | 22 | Sch:Art22
6(4) | (3) | 6(3)
6(4) | 22 | Sch:Art22
7 | 21 | Sch:Art21
7 | 22 | Sch:Art22
7 | 23 | Sch:Art23
7 | 24 | Sch:Art24
7 | the Schedule | Sch
8 | 2 | Sch:Art31(2)
8 | 31 | Sch:Art31
9(2) | 35 | Sch:Art35
9(4) | (1) | 9(1)
9(4) | (2) | 9(2)
9(4) | (3) | 9(3)
9(4) | 35 | Sch:Art35
10(1) | 50 | Sch:Art50
10(2) | (1) | 10(1)
10(2)(b) | 50 | Sch:Art50
11(2) | (1) | 11(1)
11(2) | 57 | Sch:Art57
13(2) | (1) | 13(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Civil Law Act 1909. -/
noncomputable def toCivilLawAct : Tree Ref := refs% "
5 | 20 | 20"

theorem toCivilLawAct_checked : Checked provisions CivilLawAct.provisions toCivilLawAct .nil :=
  checked CivilLawAct.sorted (by decide +kernel)

/-- To Limitation Act 1959. -/
noncomputable def toLimitationAct : Tree Ref := refs% "
9(3) | 4 | 4
9(3) | 29 | 29"

theorem toLimitationAct_checked : Checked provisions LimitationAct.provisions toLimitationAct .nil :=
  checked LimitationAct.sorted (by decide +kernel)

/-- Not settled by the words as printed, so not looked up. -/
noncomputable def unclear : Tree Aside := aside% "
Sch:Art57(b) | 1 | treatyNumbering
Sch:Art57(b) | 1 | treatyNumbering
Sch:Art57(b) | 2 | treatyNumbering
Sch:Art57(b) | 3 | treatyNumbering
Sch:Art57(b) | 1 | treatyNumbering
Sch:Art57(b) | 1 | treatyNumbering
Sch:Art57(b) | 2 | treatyNumbering
Sch:Art57(b) | 3 | treatyNumbering"

theorem unclear_placed : Placed provisions unclear := placed (by decide +kernel)

def counts : Counts := ⟨241, 163, 0, 0, 8⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toCivilLawAct.size + toLimitationAct.size, 0, 0, unclear.size⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toCivilLawAct_checked
#print axioms toLimitationAct_checked

end Law.CarriageByAirMontrealConvention1999Act
