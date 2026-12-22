import Law
/-! Carriage by Air Act 1988. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.CarriageByAirAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (16 files). -/
def source : String := "750edb2f3bd4bbc2f7d40ceed8e58ba1ca8422d3f330bd8157b094bb13066f10"

noncomputable def provisions : Table := table% "
Sch1 Sch1:ChapI Sch1:Art1 Sch1:Art1(1) Sch1:Art1(3) Sch1:Art2 Sch1:Art2(1) Sch1:ChapII Sch1:Art3 Sch1:Art3(a)
Sch1:Art3(b) Sch1:Art3(c) Sch1:Art3(2) Sch1:Art4 Sch1:Art4(a) Sch1:Art4(b) Sch1:Art4(c) Sch1:Art4(2) Sch1:Art5
Sch1:Art5(1) Sch1:Art5(2) Sch1:Art6 Sch1:Art6(1) Sch1:Art6(2) Sch1:Art6(4) Sch1:Art6(5) Sch1:Art7 Sch1:Art8
Sch1:Art8(a) Sch1:Art8(b) Sch1:Art8(c) Sch1:Art9 Sch1:Art10 Sch1:Art10(1) Sch1:Art11 Sch1:Art11(1)
Sch1:Art11(2) Sch1:Art12 Sch1:Art12(1) Sch1:Art12(2) Sch1:Art12(3) Sch1:Art12(4) Sch1:Art13 Sch1:Art13(1)
Sch1:Art13(2) Sch1:Art13(3) Sch1:Art14 Sch1:Art15 Sch1:Art15(1) Sch1:Art15(2) Sch1:Art16 Sch1:Art16(1)
Sch1:Art16(2) Sch1:ChapIII Sch1:Art17 Sch1:Art18 Sch1:Art18(1) Sch1:Art18(2) Sch1:Art18(3) Sch1:Art19
Sch1:Art20 Sch1:Art21 Sch1:Art22 Sch1:Art22(2) Sch1:Art22(2)(a) Sch1:Art22(2)(b) Sch1:Art22(3) Sch1:Art22(4)
Sch1:Art22(5) Sch1:Art23 Sch1:Art23(1) Sch1:Art24 Sch1:Art24(1) Sch1:Art24(2) Sch1:Art25 Sch1:Art25(1)
Sch1:Art25(2) Sch1:Art25(3) Sch1:Art26 Sch1:Art26(1) Sch1:Art26(3) Sch1:Art26(4) Sch1:Art27 Sch1:Art28
Sch1:Art28(1) Sch1:Art28(2) Sch1:Art29 Sch1:Art29(1) Sch1:Art29(2) Sch1:Art30 Sch1:Art30(1) Sch1:Art30(2)
Sch1:Art30(3) Sch1:ChapIV Sch1:Art31 Sch1:Art31(1) Sch1:Art31(2) Sch1:ChapV Sch1:Art32 Sch1:Art33 Sch1:Art34
Sch1:Art35 Sch1:Art36 Sch1:Art37 Sch1:Art37(1) Sch1:Art37(2) Sch1:Art37(3) Sch1:Art38 Sch1:Art38(1)
Sch1:Art38(2) Sch1:Art38(3) Sch1:Art39 Sch1:Art39(1) Sch1:Art39(2) Sch1:Art40 Sch1:Art40(1) Sch1:Art40(2)
Sch1:Art40(3) Sch1:Art41 Sch2 Sch2:ChapI Sch2:Art1 Sch2:Art1(1) Sch2:Art1(2) Sch2:Art1(3) Sch2:Art2
Sch2:Art2(1) Sch2:Art2(2) Sch2:ChapII Sch2:Art3 Sch2:Art3(1) Sch2:Art3(1)(a) Sch2:Art3(1)(b) Sch2:Art3(1)(c)
Sch2:Art3(1)(d) Sch2:Art3(1)(e) Sch2:Art3(2) Sch2:Art4 Sch2:Art4(1) Sch2:Art4(2) Sch2:Art4(3) Sch2:Art4(3)(a)
Sch2:Art4(3)(b) Sch2:Art4(3)(c) Sch2:Art4(3)(d) Sch2:Art4(3)(e) Sch2:Art4(3)(f) Sch2:Art4(3)(g)
Sch2:Art4(3)(h) Sch2:Art4(4) Sch2:Art5 Sch2:Art5(1) Sch2:Art5(2) Sch2:Art6 Sch2:Art6(1) Sch2:Art6(2)
Sch2:Art6(3) Sch2:Art6(4) Sch2:Art6(5) Sch2:Art7 Sch2:Art8 Sch2:Art8(a) Sch2:Art8(b) Sch2:Art8(c) Sch2:Art8(d)
Sch2:Art8(e) Sch2:Art8(f) Sch2:Art8(g) Sch2:Art8(h) Sch2:Art8(i) Sch2:Art8(j) Sch2:Art8(k) Sch2:Art8(l)
Sch2:Art8(m) Sch2:Art8(n) Sch2:Art8(o) Sch2:Art8(p) Sch2:Art8(q) Sch2:Art9 Sch2:Art10 Sch2:Art10(1)
Sch2:Art10(2) Sch2:Art11 Sch2:Art11(1) Sch2:Art11(2) Sch2:Art12 Sch2:Art12(1) Sch2:Art12(2) Sch2:Art12(3)
Sch2:Art12(4) Sch2:Art13 Sch2:Art13(1) Sch2:Art13(2) Sch2:Art13(3) Sch2:Art14 Sch2:Art15 Sch2:Art15(1)
Sch2:Art15(2) Sch2:Art16 Sch2:Art16(1) Sch2:Art16(2) Sch2:ChapIII Sch2:Art17 Sch2:Art18 Sch2:Art18(1)
Sch2:Art18(2) Sch2:Art18(3) Sch2:Art19 Sch2:Art20 Sch2:Art20(1) Sch2:Art20(2) Sch2:Art21 Sch2:Art22
Sch2:Art22(1) Sch2:Art22(2) Sch2:Art22(3) Sch2:Art22(4) Sch2:Art23 Sch2:Art24 Sch2:Art24(1) Sch2:Art24(2)
Sch2:Art25 Sch2:Art25(1) Sch2:Art25(2) Sch2:Art26 Sch2:Art26(1) Sch2:Art26(2) Sch2:Art26(3) Sch2:Art26(4)
Sch2:Art27 Sch2:Art28 Sch2:Art28(1) Sch2:Art28(2) Sch2:Art29 Sch2:Art29(1) Sch2:Art29(2) Sch2:Art30
Sch2:Art30(1) Sch2:Art30(2) Sch2:Art30(3) Sch2:ChapIV Sch2:Art31 Sch2:Art31(1) Sch2:Art31(2) Sch2:ChapV
Sch2:Art32 Sch2:Art33 Sch2:Art34 Sch2:Art35 Sch2:Art36 Sch2:Art37 Sch2:Art37(1) Sch2:Art37(2) Sch2:Art37(3)
Sch2:Art38 Sch2:Art38(1) Sch2:Art38(2) Sch2:Art38(3) Sch2:Art39 Sch2:Art39(1) Sch2:Art39(2) Sch2:Art40
Sch2:Art40(1) Sch2:Art40(2) Sch2:Art40(3) Sch2:Art41 Sch3 Sch3:ChapI Sch3:Art1 Sch3:Art1(1) Sch3:Art1(2)
Sch3:Art1(3) Sch3:Art2 Sch3:Art2(1) Sch3:Art2(3) Sch3:ChapII Sch3:Art3 Sch3:Art3(1) Sch3:Art3(1)(a)
Sch3:Art3(1)(b) Sch3:Art3(1)(c) Sch3:Art3(2) Sch3:Art4 Sch3:Art4(1) Sch3:Art4(1)(a) Sch3:Art4(1)(b)
Sch3:Art4(1)(c) Sch3:Art4(2) Sch3:Art5 Sch3:Art5(1) Sch3:Art5(2) Sch3:Art5(3) Sch3:Art6 Sch3:Art6(1)
Sch3:Art6(2) Sch3:Art6(3) Sch3:Art6(4) Sch3:Art7 Sch3:Art7(a) Sch3:Art7(b) Sch3:Art8 Sch3:Art8(a) Sch3:Art8(b)
Sch3:Art8(c) Sch3:Art9 Sch3:Art10 Sch3:Art10(1) Sch3:Art10(2) Sch3:Art10(3) Sch3:Art11 Sch3:Art11(1)
Sch3:Art11(2) Sch3:Art12 Sch3:Art12(1) Sch3:Art12(2) Sch3:Art12(3) Sch3:Art12(4) Sch3:Art13 Sch3:Art13(1)
Sch3:Art13(2) Sch3:Art13(3) Sch3:Art14 Sch3:Art15 Sch3:Art15(1) Sch3:Art15(2) Sch3:Art16 Sch3:Art16(1)
Sch3:Art16(2) Sch3:ChapIII Sch3:Art17 Sch3:Art17(1) Sch3:Art17(2) Sch3:Art17(3) Sch3:Art17(3)(a)
Sch3:Art17(3)(b) Sch3:Art17(3)(c) Sch3:Art17(3)(d) Sch3:Art17(4) Sch3:Art17(5) Sch3:Art19 Sch3:Art19(1)
Sch3:Art19(2) Sch3:Art22 Sch3:Art22(1) Sch3:Art22(2) Sch3:Art22(2)(a) Sch3:Art22(3) Sch3:Art22(4)
Sch3:Art22(5) Sch3:Art23 Sch3:Art23(1) Sch3:Art23(2) Sch3:Art25A Sch3:Art25A(1) Sch3:Art25A(2) Sch3:Art26
Sch3:Art26(1) Sch3:Art26(2) Sch3:Art26(3) Sch3:Art26(4) Sch3:Art27 Sch3:Art28 Sch3:Art28(1) Sch3:Art28(2)
Sch3:Art29 Sch3:Art29(1) Sch3:Art29(2) Sch3:Art30 Sch3:Art30(1) Sch3:Art30(2) Sch3:Art30(3) Sch3:ChapIV
Sch3:Art31 Sch3:Art31(1) Sch3:Art31(2) Sch3:ChapV Sch3:Art32 Sch3:Art35 Sch3:Art36 Sch3:Art37 Sch3:Art37(1)
Sch3:Art37(2) Sch3:Art37(3) Sch3:Art38 Sch3:Art38(1) Sch3:Art38(2) Sch3:Art38(3) Sch3:Art39 Sch3:Art39(1)
Sch3:Art39(2) Sch3:Art40 Sch3:Art40(1) Sch3:Art40(2) Sch3:Art40(3) Sch3:Art40A Sch3:Art40A(1) Sch3:Art40A(2)
Sch3:Art41 1 2 3 3(1) 3(2) 4 4(1) 4(1)(a) 4(1)(b) 4(1)(c) 4(1)(d) 4(1)(e) 4(2) 5 6 6(1) 6(2) 6(3) 6(3)(a)
6(3)(b) 6(4) 6(5) 7 7(a) 7(b) 8 8(1) 8(2) 8(3) 8(4) 9 10 10(1) 10(2) 11 11(1) 11(2) 12 13 ChapI ChapII ChapIII
ChapIV ChapV"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.CarriageByAirAct
