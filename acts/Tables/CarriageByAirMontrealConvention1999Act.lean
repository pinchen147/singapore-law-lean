import Law
/-! Carriage by Air (Montreal Convention, 1999) Act 2007. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.CarriageByAirMontrealConvention1999Act

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (15 files). -/
def source : String := "cb59a3416ca97f2ab3c4d1881eb9c72053f130a0def1883fb142e5922b0f1e9f"

noncomputable def provisions : Table := table% "
Sch Sch:ChapI Sch:Art1 Sch:Art1(1) Sch:Art1(2) Sch:Art1(3) Sch:Art1(4) Sch:Art2 Sch:Art2(1) Sch:Art2(2)
Sch:Art2(3) Sch:ChapII Sch:Art3 Sch:Art3(1) Sch:Art3(1)(a) Sch:Art3(1)(b) Sch:Art3(2) Sch:Art3(3) Sch:Art3(4)
Sch:Art3(5) Sch:Art4 Sch:Art4(1) Sch:Art4(2) Sch:Art5 Sch:Art5(a) Sch:Art5(b) Sch:Art5(c) Sch:Art6 Sch:Art7
Sch:Art7(1) Sch:Art7(2) Sch:Art7(3) Sch:Art7(4) Sch:Art8 Sch:Art8(a) Sch:Art8(b) Sch:Art9 Sch:Art10
Sch:Art10(1) Sch:Art10(2) Sch:Art10(3) Sch:Art11 Sch:Art11(1) Sch:Art11(2) Sch:Art12 Sch:Art12(1) Sch:Art12(2)
Sch:Art12(3) Sch:Art12(4) Sch:Art13 Sch:Art13(1) Sch:Art13(2) Sch:Art13(3) Sch:Art14 Sch:Art15 Sch:Art15(1)
Sch:Art15(2) Sch:Art16 Sch:Art16(1) Sch:Art16(2) Sch:ChapIII Sch:Art17 Sch:Art17(1) Sch:Art17(2) Sch:Art17(3)
Sch:Art17(4) Sch:Art18 Sch:Art18(1) Sch:Art18(2) Sch:Art18(2)(a) Sch:Art18(2)(b) Sch:Art18(2)(c)
Sch:Art18(2)(d) Sch:Art18(3) Sch:Art18(4) Sch:Art19 Sch:Art20 Sch:Art21 Sch:Art21(1) Sch:Art21(2)
Sch:Art21(2)(a) Sch:Art21(2)(b) Sch:Art22 Sch:Art22(1) Sch:Art22(2) Sch:Art22(3) Sch:Art22(4) Sch:Art22(5)
Sch:Art22(6) Sch:Art23 Sch:Art23(1) Sch:Art23(2) Sch:Art23(3) Sch:Art24 Sch:Art24(1) Sch:Art24(2) Sch:Art24(3)
Sch:Art25 Sch:Art26 Sch:Art27 Sch:Art28 Sch:Art29 Sch:Art30 Sch:Art30(1) Sch:Art30(2) Sch:Art30(3) Sch:Art31
Sch:Art31(1) Sch:Art31(2) Sch:Art31(3) Sch:Art31(4) Sch:Art32 Sch:Art33 Sch:Art33(1) Sch:Art33(2) Sch:Art33(3)
Sch:Art33(3)(b) Sch:Art33(4) Sch:Art34 Sch:Art34(1) Sch:Art34(2) Sch:Art34(3) Sch:Art34(4) Sch:Art35
Sch:Art35(1) Sch:Art35(2) Sch:Art36 Sch:Art36(1) Sch:Art36(2) Sch:Art36(3) Sch:Art37 Sch:ChapIV Sch:Art38
Sch:Art38(1) Sch:Art38(2) Sch:ChapV Sch:Art39 Sch:Art40 Sch:Art41 Sch:Art41(1) Sch:Art41(2) Sch:Art42
Sch:Art43 Sch:Art44 Sch:Art45 Sch:Art46 Sch:Art47 Sch:Art48 Sch:ChapVI Sch:Art49 Sch:Art50 Sch:Art51 Sch:Art52
Sch:ChapVII Sch:Art53 Sch:Art53(1) Sch:Art53(2) Sch:Art53(3) Sch:Art53(4) Sch:Art53(5) Sch:Art53(6)
Sch:Art53(7) Sch:Art53(8) Sch:Art53(8)(a) Sch:Art53(8)(b) Sch:Art53(8)(c) Sch:Art53(8)(d) Sch:Art53(8)(e)
Sch:Art54 Sch:Art54(1) Sch:Art54(2) Sch:Art55 Sch:Art55(1) Sch:Art55(1)(a) Sch:Art55(1)(b) Sch:Art55(1)(c)
Sch:Art55(1)(d) Sch:Art55(1)(e) Sch:Art55(2) Sch:Art56 Sch:Art56(1) Sch:Art56(2) Sch:Art56(3) Sch:Art56(3)(a)
Sch:Art56(3)(b) Sch:Art57 Sch:Art57(a) Sch:Art57(b) 1 2 3 3(1) 3(2) 4 4(1) 4(2) 5 6 6(1) 6(2) 6(3) 6(3)(a)
6(3)(b) 6(4) 6(4)(a) 6(4)(b) 7 8 8(a) 8(b) 9 9(1) 9(1)(a) 9(1)(b) 9(1)(c) 9(2) 9(3) 9(4) 10 10(1) 10(2)
10(2)(a) 10(2)(b) 10(2)(c) 11 11(1) 11(1)(a) 11(1)(b) 11(2) 12 13 13(1) 13(2) 14 ChapI ChapII ChapIII ChapIV
ChapV ChapVI ChapVII"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.CarriageByAirMontrealConvention1999Act
