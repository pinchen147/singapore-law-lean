import Law
import Tables.DiplomaticAndConsularRelationsAct
import Tables.ProbateAndAdministrationAct
/-! Diplomatic and Consular Relations Act 2005. 2020 Revised Edition. 237 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.DiplomaticAndConsularRelationsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 2 | 2
Sch1:Art7 | 5 | Sch1:Art5
Sch1:Art7 | 8 | Sch1:Art8
Sch1:Art7 | 9 | Sch1:Art9
Sch1:Art7 | 11 | Sch1:Art11
Sch1:Art9(2) | 1 | Sch1:Art9(1)
Sch1:Art10(1)(c) | (a) | Sch1:Art10(1)(a)
Sch1:Art16(1) | 13 | Sch1:Art13
Sch1:Art27(6) | 5 | Sch1:Art27(5)
Sch1:Art30(2) | 3 | Sch1:Art31(3)
Sch1:Art30(2) | 31 | Sch1:Art31
Sch1:Art31(3) | (a) | Sch1:Art31(1)(a)
Sch1:Art31(3) | (b) | Sch1:Art31(1)(b)
Sch1:Art31(3) | (c) | Sch1:Art31(1)(c)
Sch1:Art31(3) | 1 | Sch1:Art31(1)
Sch1:Art32(1) | 37 | Sch1:Art37
Sch1:Art32(3) | 37 | Sch1:Art37
Sch1:Art33(1) | 3 | Sch1:Art33(3)
Sch1:Art33(2) | 1 | Sch1:Art33(1)
Sch1:Art33(3) | 2 | Sch1:Art33(2)
Sch1:Art33(4) | 1 | Sch1:Art33(1)
Sch1:Art33(4) | 2 | Sch1:Art33(2)
Sch1:Art34(c) | 4 | Sch1:Art39(4)
Sch1:Art34(c) | 39 | Sch1:Art39
Sch1:Art34(f) | 23 | Sch1:Art23
Sch1:Art36(2) | 1 | Sch1:Art36(1)
Sch1:Art37(1) | 29 | Sch1:Art29
Sch1:Art37(1) | 36 | Sch1:Art36
Sch1:Art37(2) | 29 | Sch1:Art29
Sch1:Art37(2) | 35 | Sch1:Art35
Sch1:Art37(2) | 1 | Sch1:Art31(1)
Sch1:Art37(2) | 31 | Sch1:Art31
Sch1:Art37(2) | 36 | Sch1:Art36
Sch1:Art37(2) | 1 | Sch1:Art37(1)
Sch1:Art37(3) | 33 | Sch1:Art33
Sch1:Art40(2) | 1 | Sch1:Art40(1)
Sch1:Art40(4) | 1 | Sch1:Art40(1)
Sch1:Art40(4) | 2 | Sch1:Art40(2)
Sch1:Art40(4) | 3 | Sch1:Art40(3)
Sch1:Art43(b) | 2 | Sch1:Art9(2)
Sch1:Art43(b) | 9 | Sch1:Art9
Sch1:Art50 | 48 | Sch1:Art48
Sch1:Art52 | 48 | Sch1:Art48
Sch1:Art52(a) | 48 | Sch1:Art48
Sch1:Art52(a) | 49 | Sch1:Art49
Sch1:Art52(a) | 50 | Sch1:Art50
Sch1:Art52(b) | 51 | Sch1:Art51
Sch1:Art53 | 48 | Sch1:Art48
Sch2 | 2 | 2
Sch2:Art1(2) | II | Sch2:ChapII
Sch2:Art1(2) | III | Sch2:ChapIII
Sch2:Art1(3) | 71 | Sch2:Art71
Sch2:Art5(l) | (k) | Sch2:Art5(k)
Sch2:Art9(2) | 1 | Sch2:Art9(1)
Sch2:Art11(3) | 1 | Sch2:Art11(1)
Sch2:Art12(3) | 13 | Sch2:Art13
Sch2:Art12(3) | 15 | Sch2:Art15
Sch2:Art15(4) | 1 | Sch2:Art15(1)
Sch2:Art16(3) | 3 | Sch2:Art11(3)
Sch2:Art16(3) | 11 | Sch2:Art11
Sch2:Art16(4) | 2 | Sch2:Art15(2)
Sch2:Art16(4) | 15 | Sch2:Art15
Sch2:Art19(1) | 20 | Sch2:Art20
Sch2:Art19(1) | 22 | Sch2:Art22
Sch2:Art19(1) | 23 | Sch2:Art23
Sch2:Art19(2) | 3 | Sch2:Art23(3)
Sch2:Art19(2) | 23 | Sch2:Art23
Sch2:Art23(2) | 1 | Sch2:Art23(1)
Sch2:Art23(4) | 1 | Sch2:Art23(1)
Sch2:Art23(4) | 3 | Sch2:Art23(3)
Sch2:Art27(2) | (a) | Sch2:Art27(1)(a)
Sch2:Art27(2) | 1 | Sch2:Art27(1)
Sch2:Art27(2)(b) | (b) | Sch2:Art27(1)(b)
Sch2:Art27(2)(b) | (c) | Sch2:Art27(1)(c)
Sch2:Art27(2)(b) | 1 | Sch2:Art27(1)
Sch2:Art31(3) | 2 | Sch2:Art31(2)
Sch2:Art32(2) | 1 | Sch2:Art32(1)
Sch2:Art35(3) | 4 | Sch2:Art35(4)
Sch2:Art35(6) | 5 | Sch2:Art35(5)
Sch2:Art36(2) | 1 | Sch2:Art36(1)
Sch2:Art39(2) | 1 | Sch2:Art39(1)
Sch2:Art41(2) | 1 | Sch2:Art41(1)
Sch2:Art41(3) | 1 | Sch2:Art41(1)
Sch2:Art41(3) | 1 | Sch2:Art41(1)
Sch2:Art43(2) | 1 | Sch2:Art43(1)
Sch2:Art44(1) | 3 | Sch2:Art44(3)
Sch2:Art45(1) | 41 | Sch2:Art41
Sch2:Art45(1) | 43 | Sch2:Art43
Sch2:Art45(1) | 44 | Sch2:Art44
Sch2:Art45(2) | 3 | Sch2:Art45(3)
Sch2:Art45(3) | 43 | Sch2:Art43
Sch2:Art46(2) | 1 | Sch2:Art46(1)
Sch2:Art47(2) | 1 | Sch2:Art47(1)
Sch2:Art48(1) | 3 | Sch2:Art48(3)
Sch2:Art48(2) | 1 | Sch2:Art48(1)
Sch2:Art48(3) | 2 | Sch2:Art48(2)
Sch2:Art48(4) | 1 | Sch2:Art48(1)
Sch2:Art48(4) | 2 | Sch2:Art48(2)
Sch2:Art49(1)(b) | 32 | Sch2:Art32
Sch2:Art49(1)(c) | (b) | Sch2:Art51(b)
Sch2:Art49(1)(c) | 51 | Sch2:Art51
Sch2:Art49(1)(f) | 32 | Sch2:Art32
Sch2:Art50(2) | 1 | Sch2:Art50(1)
Sch2:Art50(3) | (b) | Sch2:Art50(1)(b)
Sch2:Art50(3) | 1 | Sch2:Art50(1)
Sch2:Art53(2) | 1 | Sch2:Art53(1)
Sch2:Art53(3) | 2 | Sch2:Art53(2)
Sch2:Art54(2) | 1 | Sch2:Art54(1)
Sch2:Art54(4) | 1 | Sch2:Art54(1)
Sch2:Art54(4) | 2 | Sch2:Art54(2)
Sch2:Art54(4) | 3 | Sch2:Art54(3)
Sch2:Art55(3) | 2 | Sch2:Art55(2)
Sch2:Art57(2)(b) | (a) | Sch2:Art57(2)(a)
Sch2:Art58(1) | 28 | Sch2:Art28
Sch2:Art58(1) | 29 | Sch2:Art29
Sch2:Art58(1) | 30 | Sch2:Art30
Sch2:Art58(1) | 34 | Sch2:Art34
Sch2:Art58(1) | 35 | Sch2:Art35
Sch2:Art58(1) | 36 | Sch2:Art36
Sch2:Art58(1) | 37 | Sch2:Art37
Sch2:Art58(1) | 38 | Sch2:Art38
Sch2:Art58(1) | 39 | Sch2:Art39
Sch2:Art58(1) | 3 | Sch2:Art54(3)
Sch2:Art58(1) | 54 | Sch2:Art54
Sch2:Art58(1) | 2 | Sch2:Art55(2)
Sch2:Art58(1) | 3 | Sch2:Art55(3)
Sch2:Art58(1) | 55 | Sch2:Art55
Sch2:Art58(1) | 59 | Sch2:Art59
Sch2:Art58(1) | 60 | Sch2:Art60
Sch2:Art58(1) | 61 | Sch2:Art61
Sch2:Art58(1) | 62 | Sch2:Art62
Sch2:Art58(2) | 42 | Sch2:Art42
Sch2:Art58(2) | 43 | Sch2:Art43
Sch2:Art58(2) | 3 | Sch2:Art44(3)
Sch2:Art58(2) | 44 | Sch2:Art44
Sch2:Art58(2) | 45 | Sch2:Art45
Sch2:Art58(2) | 53 | Sch2:Art53
Sch2:Art58(2) | 1 | Sch2:Art55(1)
Sch2:Art58(2) | 55 | Sch2:Art55
Sch2:Art58(2) | 63 | Sch2:Art63
Sch2:Art58(2) | 64 | Sch2:Art64
Sch2:Art58(2) | 65 | Sch2:Art65
Sch2:Art58(2) | 66 | Sch2:Art66
Sch2:Art58(2) | 67 | Sch2:Art67
Sch2:Art60(2) | 1 | Sch2:Art60(1)
Sch2:Art69(2) | 1 | Sch2:Art69(1)
Sch2:Art70(4) | 2 | Sch2:Art70(2)
Sch2:Art71(1) | 3 | Sch2:Art44(3)
Sch2:Art71(1) | 44 | Sch2:Art44
Sch2:Art71(1) | 42 | Sch2:Art42
Sch2:Art71(2) | 1 | Sch2:Art71(1)
Sch2:Art76 | 74 | Sch2:Art74
Sch2:Art78 | 74 | Sch2:Art74
Sch2:Art78(a) | 74 | Sch2:Art74
Sch2:Art78(a) | 75 | Sch2:Art75
Sch2:Art78(a) | 76 | Sch2:Art76
Sch2:Art78(b) | 77 | Sch2:Art77
Sch2:Art79 | 74 | Sch2:Art74
2 | First | Sch1
2 | Second | Sch2
3(1) | 6 | 6
3(2) | (1) | 3(1)
4(1) | 6 | 6
4(1) | 1 | Sch1:Art1
4(1) | 5 | Sch1:Art5
4(1) | 15 | Sch1:Art15
4(1) | 17 | Sch1:Art17
4(1) | 1 | Sch1:Art31(1)
4(1) | 2 | Sch1:Art31(2)
4(1) | 4 | Sch1:Art31(4)
4(1) | 31 | Sch1:Art31
4(1) | 32 | Sch1:Art32
4(1) | 33 | Sch1:Art33
4(1) | 35 | Sch1:Art35
4(1) | 39 | Sch1:Art39
4(1) | 1 | Sch1:Art41(1)
4(1) | 2 | Sch1:Art41(2)
4(1) | 41 | Sch1:Art41
4(1) | 43 | Sch1:Art43
4(1) | 44 | Sch1:Art44
4(1) | 45 | Sch1:Art45
4(1) | 48 | Sch1:Art48
4(1) | 54 | Sch2:Art54
4(1) | 2 | Sch2:Art55(2)
4(1) | 3 | Sch2:Art55(3)
4(1) | 55 | Sch2:Art55
4(1) | 2 | Sch2:Art57(2)
4(1) | 57 | Sch2:Art57
4(2) | (1) | 4(1)
4(7) | 2 | Part2
5(1) | (2) | 5(2)
5(1)(d) | (d) | 5(1)(d)
5(2) | (1) | 5(1)
5(3) | (4) | 5(4)
5(3) | (5) | 5(5)
5(4) | (3) | 5(3)
5(5) | (4) | 5(4)
5(7) | (6) | 5(6)
5(11) | 4(1) | 4(1)
5(13) | (12) | 5(12)
6(1) | 2 | Part2
6(2) | 3 | Part3
6(3) | 2 | Part2
6(3) | 3 | Part3"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Probate and Administration Act 1934. -/
noncomputable def toProbateAndAdministrationAct : Tree Ref := refs% "
5(8) | 6(2) | 6(2)
5(8)(b) | 6(4) | 6(4)
5(9) | 29(3) | 29(3)
5(10) | 59 | 59
5(10) | 60 | 60
5(10) | 61 | 61
5(11)(a) | 59 | 59"

theorem toProbateAndAdministrationAct_checked : Checked provisions ProbateAndAdministrationAct.provisions toProbateAndAdministrationAct .nil :=
  checked ProbateAndAdministrationAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
3(1) | 1 | treaty
3(1) | 22 | treaty
3(1) | 23 | treaty
3(1) | 24 | treaty
3(1) | 27 | treaty
3(1) | 40 | treaty
3(3) | 32 | treaty
4(1) | 1 | treaty
4(1) | 2 | treaty
4(1) | 3 | treaty
4(1) | 58 | treaty
4(1) | 60 | treaty
4(1) | 61 | treaty
4(1) | 62 | treaty
4(1) | 66 | treaty
4(1) | 67 | treaty
4(1) | 70 | treaty
4(1) | 71 | treaty
4(3) | 2 | treaty
4(3) | 17 | treaty
4(4) | 44 | treaty
4(5) | 45 | treaty
4(5) | 58 | treaty
4(6) | 57 | treaty
4(6) | II | treaty
4(7) | 70 | treaty"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨529, 211, 0, 26, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toProbateAndAdministrationAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toProbateAndAdministrationAct_checked

end Law.DiplomaticAndConsularRelationsAct
