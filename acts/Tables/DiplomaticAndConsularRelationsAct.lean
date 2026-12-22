import Law
/-! Diplomatic and Consular Relations Act 2005. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.DiplomaticAndConsularRelationsAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (10 files). -/
def source : String := "09b763cbbfdbedd621adc7d5bc57e25ffa9cd8723358c2bb9814844c5678fe14"

noncomputable def provisions : Table := table% "
Sch1 Sch1:Art1 Sch1:Art1(a) Sch1:Art1(b) Sch1:Art1(c) Sch1:Art1(d) Sch1:Art1(e) Sch1:Art1(f) Sch1:Art1(g)
Sch1:Art1(h) Sch1:Art1(i) Sch1:Art2 Sch1:Art3 Sch1:Art3(1) Sch1:Art3(1)(a) Sch1:Art3(1)(b) Sch1:Art3(1)(c)
Sch1:Art3(1)(d) Sch1:Art3(1)(e) Sch1:Art3(2) Sch1:Art4 Sch1:Art4(1) Sch1:Art4(2) Sch1:Art5 Sch1:Art5(1)
Sch1:Art5(2) Sch1:Art5(3) Sch1:Art6 Sch1:Art7 Sch1:Art8 Sch1:Art8(1) Sch1:Art8(2) Sch1:Art8(3) Sch1:Art9
Sch1:Art9(1) Sch1:Art9(2) Sch1:Art10 Sch1:Art10(1) Sch1:Art10(1)(a) Sch1:Art10(1)(b) Sch1:Art10(1)(c)
Sch1:Art10(1)(d) Sch1:Art10(2) Sch1:Art11 Sch1:Art11(1) Sch1:Art11(2) Sch1:Art12 Sch1:Art13 Sch1:Art13(1)
Sch1:Art13(2) Sch1:Art14 Sch1:Art14(1) Sch1:Art14(1)(a) Sch1:Art14(1)(b) Sch1:Art14(1)(c) Sch1:Art14(2)
Sch1:Art15 Sch1:Art16 Sch1:Art16(1) Sch1:Art16(2) Sch1:Art16(3) Sch1:Art17 Sch1:Art18 Sch1:Art19 Sch1:Art19(1)
Sch1:Art19(2) Sch1:Art20 Sch1:Art21 Sch1:Art21(1) Sch1:Art21(2) Sch1:Art22 Sch1:Art22(1) Sch1:Art22(2)
Sch1:Art22(3) Sch1:Art23 Sch1:Art23(1) Sch1:Art23(2) Sch1:Art24 Sch1:Art25 Sch1:Art26 Sch1:Art27 Sch1:Art27(1)
Sch1:Art27(2) Sch1:Art27(3) Sch1:Art27(4) Sch1:Art27(5) Sch1:Art27(6) Sch1:Art27(7) Sch1:Art28 Sch1:Art29
Sch1:Art30 Sch1:Art30(1) Sch1:Art30(2) Sch1:Art31 Sch1:Art31(1) Sch1:Art31(1)(a) Sch1:Art31(1)(b)
Sch1:Art31(1)(c) Sch1:Art31(2) Sch1:Art31(3) Sch1:Art31(4) Sch1:Art32 Sch1:Art32(1) Sch1:Art32(2)
Sch1:Art32(3) Sch1:Art32(4) Sch1:Art33 Sch1:Art33(1) Sch1:Art33(2) Sch1:Art33(2)(a) Sch1:Art33(2)(b)
Sch1:Art33(3) Sch1:Art33(4) Sch1:Art33(5) Sch1:Art34 Sch1:Art34(a) Sch1:Art34(b) Sch1:Art34(c) Sch1:Art34(d)
Sch1:Art34(e) Sch1:Art34(f) Sch1:Art35 Sch1:Art36 Sch1:Art36(1) Sch1:Art36(1)(a) Sch1:Art36(1)(b)
Sch1:Art36(2) Sch1:Art37 Sch1:Art37(1) Sch1:Art37(2) Sch1:Art37(3) Sch1:Art37(4) Sch1:Art38 Sch1:Art38(1)
Sch1:Art38(2) Sch1:Art39 Sch1:Art39(1) Sch1:Art39(2) Sch1:Art39(3) Sch1:Art39(4) Sch1:Art40 Sch1:Art40(1)
Sch1:Art40(2) Sch1:Art40(3) Sch1:Art40(4) Sch1:Art41 Sch1:Art41(1) Sch1:Art41(2) Sch1:Art41(3) Sch1:Art42
Sch1:Art43 Sch1:Art43(a) Sch1:Art43(b) Sch1:Art44 Sch1:Art45 Sch1:Art45(a) Sch1:Art45(b) Sch1:Art45(c)
Sch1:Art46 Sch1:Art47 Sch1:Art47(1) Sch1:Art47(2) Sch1:Art47(2)(a) Sch1:Art47(2)(b) Sch1:Art48 Sch1:Art49
Sch1:Art50 Sch1:Art51 Sch1:Art51(1) Sch1:Art51(2) Sch1:Art52 Sch1:Art52(a) Sch1:Art52(b) Sch1:Art53 Sch2
Sch2:Art1 Sch2:Art1(1) Sch2:Art1(1)(a) Sch2:Art1(1)(b) Sch2:Art1(1)(c) Sch2:Art1(1)(d) Sch2:Art1(1)(e)
Sch2:Art1(1)(f) Sch2:Art1(1)(g) Sch2:Art1(1)(h) Sch2:Art1(1)(i) Sch2:Art1(1)(j) Sch2:Art1(1)(k) Sch2:Art1(2)
Sch2:Art1(3) Sch2:ChapI Sch2:Art2 Sch2:Art2(1) Sch2:Art2(2) Sch2:Art2(3) Sch2:Art3 Sch2:Art4 Sch2:Art4(1)
Sch2:Art4(2) Sch2:Art4(3) Sch2:Art4(4) Sch2:Art4(5) Sch2:Art5 Sch2:Art5(a) Sch2:Art5(b) Sch2:Art5(c)
Sch2:Art5(d) Sch2:Art5(e) Sch2:Art5(f) Sch2:Art5(g) Sch2:Art5(h) Sch2:Art5(i) Sch2:Art5(j) Sch2:Art5(k)
Sch2:Art5(l) Sch2:Art5(m) Sch2:Art6 Sch2:Art7 Sch2:Art8 Sch2:Art9 Sch2:Art9(1) Sch2:Art9(1)(a) Sch2:Art9(1)(b)
Sch2:Art9(1)(c) Sch2:Art9(1)(d) Sch2:Art9(2) Sch2:Art10 Sch2:Art10(1) Sch2:Art10(2) Sch2:Art11 Sch2:Art11(1)
Sch2:Art11(2) Sch2:Art11(3) Sch2:Art12 Sch2:Art12(1) Sch2:Art12(2) Sch2:Art12(3) Sch2:Art13 Sch2:Art14
Sch2:Art15 Sch2:Art15(1) Sch2:Art15(2) Sch2:Art15(3) Sch2:Art15(4) Sch2:Art16 Sch2:Art16(1) Sch2:Art16(2)
Sch2:Art16(3) Sch2:Art16(4) Sch2:Art16(5) Sch2:Art16(6) Sch2:Art17 Sch2:Art17(1) Sch2:Art17(2) Sch2:Art18
Sch2:Art19 Sch2:Art19(1) Sch2:Art19(2) Sch2:Art19(3) Sch2:Art19(4) Sch2:Art20 Sch2:Art21 Sch2:Art22
Sch2:Art22(1) Sch2:Art22(2) Sch2:Art22(3) Sch2:Art23 Sch2:Art23(1) Sch2:Art23(2) Sch2:Art23(3) Sch2:Art23(4)
Sch2:Art24 Sch2:Art24(1) Sch2:Art24(1)(a) Sch2:Art24(1)(b) Sch2:Art24(1)(c) Sch2:Art24(1)(d) Sch2:Art24(2)
Sch2:Art25 Sch2:Art25(a) Sch2:Art25(b) Sch2:Art25(c) Sch2:Art26 Sch2:Art27 Sch2:Art27(1) Sch2:Art27(1)(a)
Sch2:Art27(1)(b) Sch2:Art27(1)(c) Sch2:Art27(2) Sch2:Art27(2)(a) Sch2:Art27(2)(b) Sch2:ChapII Sch2:Art28
Sch2:Art29 Sch2:Art29(1) Sch2:Art29(2) Sch2:Art29(3) Sch2:Art30 Sch2:Art30(1) Sch2:Art30(2) Sch2:Art31
Sch2:Art31(1) Sch2:Art31(2) Sch2:Art31(3) Sch2:Art31(4) Sch2:Art32 Sch2:Art32(1) Sch2:Art32(2) Sch2:Art33
Sch2:Art34 Sch2:Art35 Sch2:Art35(1) Sch2:Art35(2) Sch2:Art35(3) Sch2:Art35(4) Sch2:Art35(5) Sch2:Art35(6)
Sch2:Art35(7) Sch2:Art36 Sch2:Art36(1) Sch2:Art36(1)(a) Sch2:Art36(1)(b) Sch2:Art36(1)(c) Sch2:Art36(2)
Sch2:Art37 Sch2:Art37(a) Sch2:Art37(b) Sch2:Art37(c) Sch2:Art38 Sch2:Art38(a) Sch2:Art38(b) Sch2:Art39
Sch2:Art39(1) Sch2:Art39(2) Sch2:Art40 Sch2:Art41 Sch2:Art41(1) Sch2:Art41(2) Sch2:Art41(3) Sch2:Art42
Sch2:Art43 Sch2:Art43(1) Sch2:Art43(2) Sch2:Art43(2)(a) Sch2:Art43(2)(b) Sch2:Art44 Sch2:Art44(1)
Sch2:Art44(2) Sch2:Art44(3) Sch2:Art45 Sch2:Art45(1) Sch2:Art45(2) Sch2:Art45(3) Sch2:Art45(4) Sch2:Art46
Sch2:Art46(1) Sch2:Art46(2) Sch2:Art47 Sch2:Art47(1) Sch2:Art47(2) Sch2:Art48 Sch2:Art48(1) Sch2:Art48(2)
Sch2:Art48(2)(a) Sch2:Art48(2)(b) Sch2:Art48(3) Sch2:Art48(4) Sch2:Art49 Sch2:Art49(1) Sch2:Art49(1)(a)
Sch2:Art49(1)(b) Sch2:Art49(1)(c) Sch2:Art49(1)(d) Sch2:Art49(1)(e) Sch2:Art49(1)(f) Sch2:Art49(2)
Sch2:Art49(3) Sch2:Art50 Sch2:Art50(1) Sch2:Art50(1)(a) Sch2:Art50(1)(b) Sch2:Art50(2) Sch2:Art50(3)
Sch2:Art51 Sch2:Art51(a) Sch2:Art51(b) Sch2:Art52 Sch2:Art53 Sch2:Art53(1) Sch2:Art53(2) Sch2:Art53(3)
Sch2:Art53(4) Sch2:Art53(5) Sch2:Art54 Sch2:Art54(1) Sch2:Art54(2) Sch2:Art54(3) Sch2:Art54(4) Sch2:Art55
Sch2:Art55(1) Sch2:Art55(2) Sch2:Art55(3) Sch2:Art56 Sch2:Art57 Sch2:Art57(1) Sch2:Art57(2) Sch2:Art57(2)(a)
Sch2:Art57(2)(b) Sch2:Art57(2)(c) Sch2:ChapIII Sch2:Art58 Sch2:Art58(1) Sch2:Art58(2) Sch2:Art58(3)
Sch2:Art58(4) Sch2:Art59 Sch2:Art60 Sch2:Art60(1) Sch2:Art60(2) Sch2:Art61 Sch2:Art62 Sch2:Art63 Sch2:Art64
Sch2:Art65 Sch2:Art66 Sch2:Art67 Sch2:Art68 Sch2:ChapIV Sch2:Art69 Sch2:Art69(1) Sch2:Art69(2) Sch2:Art70
Sch2:Art70(1) Sch2:Art70(2) Sch2:Art70(3) Sch2:Art70(3)(a) Sch2:Art70(3)(b) Sch2:Art70(4) Sch2:Art71
Sch2:Art71(1) Sch2:Art71(2) Sch2:Art72 Sch2:Art72(1) Sch2:Art72(2) Sch2:Art72(2)(a) Sch2:Art72(2)(b)
Sch2:Art73 Sch2:Art73(1) Sch2:Art73(2) Sch2:ChapV Sch2:Art74 Sch2:Art75 Sch2:Art76 Sch2:Art77 Sch2:Art77(1)
Sch2:Art77(2) Sch2:Art78 Sch2:Art78(a) Sch2:Art78(b) Sch2:Art79 1 2 3 3(1) 3(2) 3(2)(a) 3(2)(b) 3(3) 4 4(1)
4(2) 4(2)(a) 4(2)(b) 4(2)(c) 4(3) 4(4) 4(5) 4(6) 4(7) 5 5(1) 5(1)(a) 5(1)(a)(i) 5(1)(a)(ii) 5(1)(b) 5(1)(c)
5(1)(d) 5(2) 5(3) 5(3)(a) 5(3)(a)(i) 5(3)(a)(ii) 5(3)(b) 5(3)(c) 5(4) 5(5) 5(6) 5(6)(a) 5(6)(b) 5(7) 5(8)
5(8)(a) 5(8)(b) 5(9) 5(10) 5(11) 5(11)(a) 5(11)(b) 5(12) 5(13) 5(14) 6 6(1) 6(2) 6(3) 6(4) 7 8 8(1) 8(2) ChapI
ChapII ChapIII ChapIV ChapV Part1 Part2 Part3 Part4"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.DiplomaticAndConsularRelationsAct
