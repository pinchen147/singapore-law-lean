import Law
/-! Arbitration (International Investment Disputes) Act 1968. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.ArbitrationInternationalInvestmentDisputesAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (11 files). -/
def source : String := "00ddb0d8fde5d9e76e51698c84c8df86d19781abbdb518016261e0675e3e6516"

noncomputable def provisions : Table := table% "
Sch Sch:ChapI Sch:Art1 Sch:Art1(1) Sch:Art1(2) Sch:Art2 Sch:Art3 Sch:Art4 Sch:Art4(1) Sch:Art4(2) Sch:Art5
Sch:Art6 Sch:Art6(1) Sch:Art6(1)(a) Sch:Art6(1)(b) Sch:Art6(1)(c) Sch:Art6(1)(d) Sch:Art6(1)(e) Sch:Art6(1)(f)
Sch:Art6(1)(g) Sch:Art6(2) Sch:Art6(3) Sch:Art7 Sch:Art7(1) Sch:Art7(2) Sch:Art7(3) Sch:Art7(4) Sch:Art8
Sch:Art9 Sch:Art10 Sch:Art10(1) Sch:Art10(2) Sch:Art10(3) Sch:Art11 Sch:Art12 Sch:Art13 Sch:Art13(1)
Sch:Art13(2) Sch:Art14 Sch:Art14(1) Sch:Art14(2) Sch:Art15 Sch:Art15(1) Sch:Art15(2) Sch:Art15(3) Sch:Art16
Sch:Art16(1) Sch:Art16(2) Sch:Art16(3) Sch:Art17 Sch:Art18 Sch:Art18(a) Sch:Art18(b) Sch:Art18(c) Sch:Art19
Sch:Art20 Sch:Art21 Sch:Art21(a) Sch:Art21(b) Sch:Art22 Sch:Art23 Sch:Art23(1) Sch:Art23(2) Sch:Art24
Sch:Art24(1) Sch:Art24(2) Sch:Art24(3) Sch:ChapII Sch:Art25 Sch:Art25(1) Sch:Art25(2) Sch:Art25(2)(a)
Sch:Art25(2)(b) Sch:Art25(3) Sch:Art25(4) Sch:Art26 Sch:Art27 Sch:Art27(1) Sch:Art27(2) Sch:ChapIII Sch:Art28
Sch:Art28(1) Sch:Art28(2) Sch:Art28(3) Sch:Art29 Sch:Art29(1) Sch:Art29(2) Sch:Art29(2)(a) Sch:Art29(2)(b)
Sch:Art30 Sch:Art31 Sch:Art31(1) Sch:Art31(2) Sch:Art32 Sch:Art32(1) Sch:Art32(2) Sch:Art33 Sch:Art34
Sch:Art34(1) Sch:Art34(2) Sch:Art35 Sch:ChapIV Sch:Art36 Sch:Art36(1) Sch:Art36(2) Sch:Art36(3) Sch:Art37
Sch:Art37(1) Sch:Art37(2) Sch:Art37(2)(a) Sch:Art37(2)(b) Sch:Art38 Sch:Art39 Sch:Art40 Sch:Art40(1)
Sch:Art40(2) Sch:Art41 Sch:Art41(1) Sch:Art41(2) Sch:Art42 Sch:Art42(1) Sch:Art42(2) Sch:Art42(3) Sch:Art43
Sch:Art43(a) Sch:Art43(b) Sch:Art44 Sch:Art45 Sch:Art45(1) Sch:Art45(2) Sch:Art46 Sch:Art47 Sch:Art48
Sch:Art48(1) Sch:Art48(2) Sch:Art48(3) Sch:Art48(4) Sch:Art48(5) Sch:Art49 Sch:Art49(1) Sch:Art49(2) Sch:Art50
Sch:Art50(1) Sch:Art50(2) Sch:Art51 Sch:Art51(1) Sch:Art51(2) Sch:Art51(3) Sch:Art51(4) Sch:Art52 Sch:Art52(1)
Sch:Art52(1)(a) Sch:Art52(1)(b) Sch:Art52(1)(c) Sch:Art52(1)(d) Sch:Art52(1)(e) Sch:Art52(2) Sch:Art52(3)
Sch:Art52(4) Sch:Art52(5) Sch:Art52(6) Sch:Art53 Sch:Art53(1) Sch:Art53(2) Sch:Art54 Sch:Art54(1) Sch:Art54(2)
Sch:Art54(3) Sch:Art55 Sch:ChapV Sch:Art56 Sch:Art56(1) Sch:Art56(2) Sch:Art56(3) Sch:Art57 Sch:Art58
Sch:ChapVI Sch:Art59 Sch:Art60 Sch:Art60(1) Sch:Art60(2) Sch:Art61 Sch:Art61(1) Sch:Art61(2) Sch:ChapVII
Sch:Art62 Sch:Art63 Sch:Art63(a) Sch:Art63(b) Sch:ChapVIII Sch:Art64 Sch:ChapIX Sch:Art65 Sch:Art66
Sch:Art66(1) Sch:Art66(2) Sch:ChapX Sch:Art67 Sch:Art68 Sch:Art68(1) Sch:Art68(2) Sch:Art69 Sch:Art70
Sch:Art71 Sch:Art72 Sch:Art73 Sch:Art74 Sch:Art75 Sch:Art75(a) Sch:Art75(b) Sch:Art75(c) Sch:Art75(d)
Sch:Art75(e) Sch:Art75(f) 1 2 2(1) 2(2) 3 4 4(1) 4(2) 4(3) 5 5(a) 5(b) 5(c) 6 6(a) 6(b) 6(c) 6(d) 7 8 9 9(1)
9(2) 9(2)(a) 9(2)(b) 9(2)(c) 9(3) 10 ChapI ChapII ChapIII ChapIV ChapV ChapVI ChapVII ChapVIII ChapIX ChapX"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.ArbitrationInternationalInvestmentDisputesAct
