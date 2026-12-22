import Law
/-! Sale of Goods (United Nations Convention) Act 1995. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.SaleOfGoodsUnitedNationsConventionAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (6 files). -/
def source : String := "39c2645a92435b5768aacb482f52078178e600c37766c71eab3591850eadda97"

noncomputable def provisions : Table := table% "
Sch Sch:PartI Sch:ChapI Sch:PartIChapI Sch:Art1 Sch:Art1(1) Sch:Art1(1)(a) Sch:Art1(1)(b) Sch:Art1(2)
Sch:Art1(3) Sch:Art2 Sch:Art2(a) Sch:Art2(b) Sch:Art2(c) Sch:Art2(d) Sch:Art2(e) Sch:Art2(f) Sch:Art3
Sch:Art3(1) Sch:Art3(2) Sch:Art4 Sch:Art4(a) Sch:Art4(b) Sch:Art5 Sch:Art6 Sch:ChapII Sch:PartIChapII Sch:Art7
Sch:Art7(1) Sch:Art7(2) Sch:Art8 Sch:Art8(1) Sch:Art8(2) Sch:Art8(3) Sch:Art9 Sch:Art9(1) Sch:Art9(2)
Sch:Art10 Sch:Art10(a) Sch:Art10(b) Sch:Art11 Sch:Art12 Sch:Art13 Sch:PartII Sch:Art14 Sch:Art14(1)
Sch:Art14(2) Sch:Art15 Sch:Art15(1) Sch:Art15(2) Sch:Art16 Sch:Art16(1) Sch:Art16(2) Sch:Art16(2)(a)
Sch:Art16(2)(b) Sch:Art17 Sch:Art18 Sch:Art18(1) Sch:Art18(2) Sch:Art18(3) Sch:Art19 Sch:Art19(1) Sch:Art19(2)
Sch:Art19(3) Sch:Art20 Sch:Art20(1) Sch:Art20(2) Sch:Art21 Sch:Art21(1) Sch:Art21(2) Sch:Art22 Sch:Art23
Sch:Art24 Sch:PartIII Sch:PartIIIChapI Sch:Art25 Sch:Art26 Sch:Art27 Sch:Art28 Sch:Art29 Sch:Art29(1)
Sch:Art29(2) Sch:PartIIIChapII Sch:Art30 Sch:Art31 Sch:Art31(a) Sch:Art31(b) Sch:Art31(c) Sch:Art32
Sch:Art32(1) Sch:Art32(2) Sch:Art32(3) Sch:Art33 Sch:Art33(a) Sch:Art33(b) Sch:Art33(c) Sch:Art34 Sch:Art35
Sch:Art35(1) Sch:Art35(2) Sch:Art35(2)(a) Sch:Art35(2)(b) Sch:Art35(2)(c) Sch:Art35(2)(d) Sch:Art35(3)
Sch:Art36 Sch:Art36(1) Sch:Art36(2) Sch:Art37 Sch:Art38 Sch:Art38(1) Sch:Art38(2) Sch:Art38(3) Sch:Art39
Sch:Art39(1) Sch:Art39(2) Sch:Art40 Sch:Art41 Sch:Art42 Sch:Art42(1) Sch:Art42(1)(a) Sch:Art42(1)(b)
Sch:Art42(2) Sch:Art42(2)(a) Sch:Art42(2)(b) Sch:Art43 Sch:Art43(1) Sch:Art43(2) Sch:Art44 Sch:Art45
Sch:Art45(1) Sch:Art45(1)(a) Sch:Art45(1)(b) Sch:Art45(2) Sch:Art45(3) Sch:Art46 Sch:Art46(1) Sch:Art46(2)
Sch:Art46(3) Sch:Art47 Sch:Art47(1) Sch:Art47(2) Sch:Art48 Sch:Art48(1) Sch:Art48(2) Sch:Art48(3) Sch:Art48(4)
Sch:Art49 Sch:Art49(1) Sch:Art49(1)(a) Sch:Art49(1)(b) Sch:Art49(2) Sch:Art49(2)(a) Sch:Art49(2)(b)
Sch:Art49(2)(b)(i) Sch:Art49(2)(b)(ii) Sch:Art49(2)(b)(iii) Sch:Art50 Sch:Art51 Sch:Art51(1) Sch:Art51(2)
Sch:Art52 Sch:Art52(1) Sch:Art52(2) Sch:ChapIII Sch:PartIIIChapIII Sch:Art53 Sch:Art54 Sch:Art55 Sch:Art56
Sch:Art57 Sch:Art57(1) Sch:Art57(1)(a) Sch:Art57(1)(b) Sch:Art57(2) Sch:Art58 Sch:Art58(1) Sch:Art58(2)
Sch:Art58(3) Sch:Art59 Sch:Art60 Sch:Art60(a) Sch:Art60(b) Sch:Art61 Sch:Art61(1) Sch:Art61(1)(a)
Sch:Art61(1)(b) Sch:Art61(2) Sch:Art61(3) Sch:Art62 Sch:Art63 Sch:Art63(1) Sch:Art63(2) Sch:Art64 Sch:Art64(1)
Sch:Art64(1)(a) Sch:Art64(1)(b) Sch:Art64(2) Sch:Art64(2)(a) Sch:Art64(2)(b) Sch:Art64(2)(b)(i)
Sch:Art64(2)(b)(ii) Sch:Art65 Sch:Art65(1) Sch:Art65(2) Sch:ChapIV Sch:PartIIIChapIV Sch:Art66 Sch:Art67
Sch:Art67(1) Sch:Art67(2) Sch:Art68 Sch:Art69 Sch:Art69(1) Sch:Art69(2) Sch:Art69(3) Sch:Art70 Sch:ChapV
Sch:PartIIIChapV Sch:Art71 Sch:Art71(1) Sch:Art71(1)(a) Sch:Art71(1)(b) Sch:Art71(2) Sch:Art71(3) Sch:Art72
Sch:Art72(1) Sch:Art72(2) Sch:Art72(3) Sch:Art73 Sch:Art73(1) Sch:Art73(2) Sch:Art73(3) Sch:Art74 Sch:Art75
Sch:Art76 Sch:Art76(1) Sch:Art76(2) Sch:Art77 Sch:Art78 Sch:Art79 Sch:Art79(1) Sch:Art79(2) Sch:Art79(2)(a)
Sch:Art79(2)(b) Sch:Art79(3) Sch:Art79(4) Sch:Art79(5) Sch:Art80 Sch:Art81 Sch:Art81(1) Sch:Art81(2) Sch:Art82
Sch:Art82(1) Sch:Art82(2) Sch:Art82(2)(a) Sch:Art82(2)(b) Sch:Art82(2)(c) Sch:Art83 Sch:Art84 Sch:Art84(1)
Sch:Art84(2) Sch:Art84(2)(a) Sch:Art84(2)(b) Sch:Art85 Sch:Art86 Sch:Art86(1) Sch:Art86(2) Sch:Art87 Sch:Art88
Sch:Art88(1) Sch:Art88(2) Sch:Art88(3) Sch:PartIV Sch:Art89 Sch:Art90 Sch:Art91 Sch:Art91(1) Sch:Art91(2)
Sch:Art91(3) Sch:Art91(4) Sch:Art92 Sch:Art92(1) Sch:Art92(2) Sch:Art93 Sch:Art93(1) Sch:Art93(2) Sch:Art93(3)
Sch:Art93(4) Sch:Art94 Sch:Art94(1) Sch:Art94(2) Sch:Art94(3) Sch:Art95 Sch:Art96 Sch:Art97 Sch:Art97(1)
Sch:Art97(2) Sch:Art97(3) Sch:Art97(4) Sch:Art97(5) Sch:Art98 Sch:Art99 Sch:Art99(1) Sch:Art99(2) Sch:Art99(3)
Sch:Art99(4) Sch:Art99(5) Sch:Art99(6) Sch:Art100 Sch:Art100(1) Sch:Art100(2) Sch:Art101 Sch:Art101(1)
Sch:Art101(2) 1 2 3 3(1) 3(2) 3(3) 4 5 5(1) 5(1)(a) 5(1)(b) 5(1)(c) 5(2) PartI ChapI PartIChapI ChapII
PartIChapII PartII PartIII PartIIIChapI PartIIIChapII ChapIII PartIIIChapIII ChapIV PartIIIChapIV ChapV
PartIIIChapV PartIV"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.SaleOfGoodsUnitedNationsConventionAct
