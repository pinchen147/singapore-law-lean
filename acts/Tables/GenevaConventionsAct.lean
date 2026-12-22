import Law
/-! Geneva Conventions Act 1973. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.GenevaConventionsAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (18 files). -/
def source : String := "0b2b4afdf2fddc49f1f3d8ef5ddb5caf911acf639462c8602dce695eefc91cc2"

noncomputable def provisions : Table := table% "
Sch1 Sch1:ChapI Sch1:Art1 Sch1:Art2 Sch1:Art3 Sch1:Art3(1) Sch1:Art3(1)(a) Sch1:Art3(1)(b) Sch1:Art3(1)(c)
Sch1:Art3(1)(d) Sch1:Art3(2) Sch1:Art4 Sch1:Art5 Sch1:Art6 Sch1:Art7 Sch1:Art8 Sch1:Art9 Sch1:Art10 Sch1:Art11
Sch1:ChapII Sch1:Art12 Sch1:Art13 Sch1:Art13(1) Sch1:Art13(2) Sch1:Art13(2)(a) Sch1:Art13(2)(b)
Sch1:Art13(2)(c) Sch1:Art13(2)(d) Sch1:Art13(3) Sch1:Art13(4) Sch1:Art13(5) Sch1:Art13(6) Sch1:Art14
Sch1:Art15 Sch1:Art16 Sch1:Art16(a) Sch1:Art16(b) Sch1:Art16(c) Sch1:Art16(d) Sch1:Art16(e) Sch1:Art16(f)
Sch1:Art16(g) Sch1:Art16(h) Sch1:Art17 Sch1:Art18 Sch1:ChapIII Sch1:Art19 Sch1:Art20 Sch1:Art21 Sch1:Art22
Sch1:Art22(1) Sch1:Art22(2) Sch1:Art22(3) Sch1:Art22(4) Sch1:Art22(5) Sch1:Art23 Sch1:ChapIV Sch1:Art24
Sch1:Art25 Sch1:Art26 Sch1:Art27 Sch1:Art28 Sch1:Art28(a) Sch1:Art28(b) Sch1:Art28(c) Sch1:Art29 Sch1:Art30
Sch1:Art31 Sch1:Art32 Sch1:ChapV Sch1:Art33 Sch1:Art34 Sch1:ChapVI Sch1:Art35 Sch1:Art36 Sch1:Art37
Sch1:ChapVII Sch1:Art38 Sch1:Art39 Sch1:Art40 Sch1:Art41 Sch1:Art42 Sch1:Art44 Sch1:ChapVIII Sch1:Art45
Sch1:Art46 Sch1:Art47 Sch1:Art48 Sch1:ChapIX Sch1:Art49 Sch1:Art50 Sch1:Art51 Sch1:Art52 Sch1:Art53 Sch1:Art54
Sch1:Art55 Sch1:Art56 Sch1:Art57 Sch1:Art58 Sch1:Art59 Sch1:Art60 Sch1:Art61 Sch1:Art62 Sch1:Art63 Sch1:Art64
Sch2 Sch2:ChapI Sch2:Art1 Sch2:Art2 Sch2:Art3 Sch2:Art3(1) Sch2:Art3(1)(a) Sch2:Art3(1)(b) Sch2:Art3(1)(c)
Sch2:Art3(1)(d) Sch2:Art3(2) Sch2:Art4 Sch2:Art5 Sch2:Art6 Sch2:Art7 Sch2:Art8 Sch2:Art9 Sch2:Art10 Sch2:Art11
Sch2:ChapII Sch2:Art12 Sch2:Art13 Sch2:Art13(1) Sch2:Art13(2) Sch2:Art13(2)(a) Sch2:Art13(2)(b)
Sch2:Art13(2)(c) Sch2:Art13(2)(d) Sch2:Art13(3) Sch2:Art13(4) Sch2:Art13(5) Sch2:Art13(6) Sch2:Art14
Sch2:Art15 Sch2:Art16 Sch2:Art17 Sch2:Art18 Sch2:Art19 Sch2:Art19(a) Sch2:Art19(b) Sch2:Art19(c) Sch2:Art19(d)
Sch2:Art19(e) Sch2:Art19(f) Sch2:Art19(g) Sch2:Art19(h) Sch2:Art20 Sch2:Art21 Sch2:ChapIII Sch2:Art22
Sch2:Art23 Sch2:Art24 Sch2:Art25 Sch2:Art26 Sch2:Art27 Sch2:Art28 Sch2:Art29 Sch2:Art30 Sch2:Art31 Sch2:Art32
Sch2:Art33 Sch2:Art34 Sch2:Art35 Sch2:Art35(1) Sch2:Art35(2) Sch2:Art35(3) Sch2:Art35(4) Sch2:Art35(5)
Sch2:ChapIV Sch2:Art36 Sch2:Art37 Sch2:ChapV Sch2:Art38 Sch2:Art39 Sch2:Art40 Sch2:ChapVI Sch2:Art41
Sch2:Art42 Sch2:Art43 Sch2:Art43(a) Sch2:Art43(b) Sch2:Art44 Sch2:Art45 Sch2:ChapVII Sch2:Art46 Sch2:Art47
Sch2:Art48 Sch2:Art49 Sch2:ChapVIII Sch2:Art50 Sch2:Art51 Sch2:Art52 Sch2:Art53 Sch2:Art54 Sch2:Art55
Sch2:Art56 Sch2:Art57 Sch2:Art58 Sch2:Art59 Sch2:Art60 Sch2:Art61 Sch2:Art62 Sch2:Art63 Sch3 Sch3:PartI
Sch3:Art1 Sch3:Art2 Sch3:Art3 Sch3:Art3(1) Sch3:Art3(1)(a) Sch3:Art3(1)(b) Sch3:Art3(1)(c) Sch3:Art3(1)(d)
Sch3:Art3(2) Sch3:Art4 Sch3:Art4(1) Sch3:Art4(2) Sch3:Art4(2)(a) Sch3:Art4(2)(b) Sch3:Art4(2)(c)
Sch3:Art4(2)(d) Sch3:Art4(3) Sch3:Art4(4) Sch3:Art4(5) Sch3:Art4(6) Sch3:Art5 Sch3:Art6 Sch3:Art7 Sch3:Art8
Sch3:Art9 Sch3:Art10 Sch3:Art11 Sch3:PartII Sch3:Art12 Sch3:Art13 Sch3:Art14 Sch3:Art15 Sch3:Art16
Sch3:PartIII Sch3:Art17 Sch3:Art18 Sch3:Art19 Sch3:Art20 Sch3:ChapI Sch3:PartIIIChapI Sch3:Art21 Sch3:Art22
Sch3:Art23 Sch3:Art24 Sch3:ChapII Sch3:PartIIIChapII Sch3:Art25 Sch3:Art26 Sch3:Art27 Sch3:Art28 Sch3:ChapIII
Sch3:PartIIIChapIII Sch3:Art29 Sch3:Art30 Sch3:Art31 Sch3:Art32 Sch3:ChapIV Sch3:PartIIIChapIV Sch3:Art33
Sch3:Art33(a) Sch3:Art33(b) Sch3:Art33(c) Sch3:ChapV Sch3:PartIIIChapV Sch3:Art34 Sch3:Art35 Sch3:Art36
Sch3:Art37 Sch3:Art38 Sch3:ChapVI Sch3:PartIIIChapVI Sch3:Art39 Sch3:Art40 Sch3:Art41 Sch3:Art42 Sch3:ChapVII
Sch3:PartIIIChapVII Sch3:Art43 Sch3:Art44 Sch3:Art45 Sch3:ChapVIII Sch3:PartIIIChapVIII Sch3:Art46 Sch3:Art47
Sch3:Art48 Sch3:Art49 Sch3:Art50 Sch3:Art50(a) Sch3:Art50(b) Sch3:Art50(c) Sch3:Art50(d) Sch3:Art50(e)
Sch3:Art50(f) Sch3:Art51 Sch3:Art52 Sch3:Art53 Sch3:Art54 Sch3:Art55 Sch3:Art56 Sch3:Art57 Sch3:Art58
Sch3:Art59 Sch3:Art60 Sch3:Art60(a) Sch3:Art60(b) Sch3:Art61 Sch3:Art62 Sch3:Art63 Sch3:Art64 Sch3:Art64(1)
Sch3:Art64(2) Sch3:Art65 Sch3:Art66 Sch3:Art67 Sch3:Art68 Sch3:Art69 Sch3:Art70 Sch3:Art71 Sch3:Art72
Sch3:Art73 Sch3:Art74 Sch3:Art75 Sch3:Art75(a) Sch3:Art75(b) Sch3:Art76 Sch3:Art77 Sch3:Art78 Sch3:Art79
Sch3:Art80 Sch3:Art81 Sch3:Art82 Sch3:Art83 Sch3:Art84 Sch3:Art85 Sch3:Art86 Sch3:Art87 Sch3:Art88 Sch3:Art89
Sch3:Art89(1) Sch3:Art89(2) Sch3:Art89(3) Sch3:Art89(4) Sch3:Art90 Sch3:Art91 Sch3:Art91(1) Sch3:Art91(2)
Sch3:Art91(3) Sch3:Art92 Sch3:Art93 Sch3:Art94 Sch3:Art95 Sch3:Art96 Sch3:Art98 Sch3:Art99 Sch3:Art100
Sch3:Art101 Sch3:Art102 Sch3:Art103 Sch3:Art104 Sch3:Art104(1) Sch3:Art104(2) Sch3:Art104(3) Sch3:Art104(4)
Sch3:Art105 Sch3:Art106 Sch3:Art107 Sch3:Art107(1) Sch3:Art107(2) Sch3:Art107(3) Sch3:Art108 Sch3:PartIV
Sch3:Art109 Sch3:Art110 Sch3:Art110(1) Sch3:Art110(2) Sch3:Art110(3) Sch3:Art111 Sch3:Art113 Sch3:Art113(1)
Sch3:Art113(2) Sch3:Art113(3) Sch3:Art114 Sch3:Art115 Sch3:Art116 Sch3:Art117 Sch3:Art118 Sch3:Art118(a)
Sch3:Art118(b) Sch3:Art119 Sch3:Art120 Sch3:Art121 Sch3:PartV Sch3:Art122 Sch3:Art123 Sch3:Art124 Sch3:Art125
Sch3:PartVI Sch3:Art126 Sch3:Art127 Sch3:Art128 Sch3:Art129 Sch3:Art130 Sch3:Art131 Sch3:Art132 Sch3:Art133
Sch3:Art134 Sch3:Art135 Sch3:Art136 Sch3:Art137 Sch3:Art138 Sch3:Art139 Sch3:Art140 Sch3:Art141 Sch3:Art142
Sch3:Art143 Sch4 Sch4:PartI Sch4:Art1 Sch4:Art2 Sch4:Art3 Sch4:Art3(1) Sch4:Art3(1)(a) Sch4:Art3(1)(b)
Sch4:Art3(1)(c) Sch4:Art3(1)(d) Sch4:Art3(2) Sch4:Art4 Sch4:Art5 Sch4:Art6 Sch4:Art7 Sch4:Art8 Sch4:Art9
Sch4:Art10 Sch4:Art12 Sch4:PartII Sch4:Art13 Sch4:Art14 Sch4:Art15 Sch4:Art15(a) Sch4:Art15(b) Sch4:Art16
Sch4:Art17 Sch4:Art18 Sch4:Art19 Sch4:Art20 Sch4:Art21 Sch4:Art22 Sch4:Art23 Sch4:Art23(a) Sch4:Art23(b)
Sch4:Art23(c) Sch4:Art24 Sch4:Art25 Sch4:Art26 Sch4:PartIII Sch4:Art27 Sch4:Art28 Sch4:Art29 Sch4:Art30
Sch4:Art31 Sch4:Art32 Sch4:Art33 Sch4:Art34 Sch4:Art35 Sch4:Art36 Sch4:Art37 Sch4:Art37(1) Sch4:Art37(2)
Sch4:Art37(3) Sch4:Art37(4) Sch4:Art37(5) Sch4:Art39 Sch4:Art40 Sch4:Art41 Sch4:Art42 Sch4:Art43 Sch4:Art44
Sch4:Art45 Sch4:Art46 Sch4:Art47 Sch4:Art48 Sch4:Art49 Sch4:Art50 Sch4:Art51 Sch4:Art52 Sch4:Art54 Sch4:Art55
Sch4:Art56 Sch4:Art57 Sch4:Art58 Sch4:Art59 Sch4:Art60 Sch4:Art61 Sch4:Art62 Sch4:Art63 Sch4:Art63(a)
Sch4:Art63(b) Sch4:Art64 Sch4:Art65 Sch4:Art66 Sch4:Art67 Sch4:Art68 Sch4:Art69 Sch4:Art71 Sch4:Art71(a)
Sch4:Art71(b) Sch4:Art71(c) Sch4:Art71(d) Sch4:Art71(e) Sch4:Art72 Sch4:Art73 Sch4:Art74 Sch4:Art75 Sch4:Art78
Sch4:ChapI Sch4:PartIIIChapI Sch4:Art79 Sch4:Art80 Sch4:Art81 Sch4:Art82 Sch4:ChapII Sch4:PartIIIChapII
Sch4:Art83 Sch4:Art84 Sch4:Art85 Sch4:Art86 Sch4:Art87 Sch4:Art88 Sch4:ChapIII Sch4:PartIIIChapIII Sch4:Art89
Sch4:Art90 Sch4:ChapIV Sch4:PartIIIChapIV Sch4:Art91 Sch4:Art92 Sch4:ChapV Sch4:PartIIIChapV Sch4:Art93
Sch4:Art94 Sch4:Art95 Sch4:Art96 Sch4:ChapVI Sch4:PartIIIChapVI Sch4:Art97 Sch4:Art98 Sch4:ChapVII
Sch4:PartIIIChapVII Sch4:Art99 Sch4:Art100 Sch4:Art101 Sch4:Art102 Sch4:Art103 Sch4:Art104 Sch4:ChapVIII
Sch4:PartIIIChapVIII Sch4:Art105 Sch4:Art106 Sch4:Art107 Sch4:Art108 Sch4:Art109 Sch4:Art110 Sch4:Art111
Sch4:Art111(a) Sch4:Art111(b) Sch4:Art112 Sch4:Art114 Sch4:Art115 Sch4:Art116 Sch4:ChapIX Sch4:PartIIIChapIX
Sch4:Art117 Sch4:Art118 Sch4:Art119 Sch4:Art119(1) Sch4:Art119(2) Sch4:Art119(3) Sch4:Art119(4) Sch4:Art120
Sch4:Art121 Sch4:Art122 Sch4:Art123 Sch4:Art124 Sch4:Art125 Sch4:ChapX Sch4:PartIIIChapX Sch4:Art127
Sch4:Art128 Sch4:ChapXI Sch4:PartIIIChapXI Sch4:Art129 Sch4:Art130 Sch4:Art131 Sch4:ChapXII
Sch4:PartIIIChapXII Sch4:Art132 Sch4:Art133 Sch4:Art134 Sch4:Art135 Sch4:Art136 Sch4:Art137 Sch4:Art138
Sch4:Art139 Sch4:Art140 Sch4:Art141 Sch4:PartIV Sch4:Art142 Sch4:Art143 Sch4:Art144 Sch4:Art145 Sch4:Art146
Sch4:Art147 Sch4:Art148 Sch4:Art149 Sch4:Art150 Sch4:Art151 Sch4:Art152 Sch4:Art153 Sch4:Art154 Sch4:Art155
Sch4:Art156 Sch4:Art157 Sch4:Art158 Sch4:Art159 Sch5 Sch5:Art1 Sch5:Art1(1) Sch5:Art1(2) Sch5:Art2
Sch5:Art2(1) Sch5:Art2(2) Sch5:Art2(3) Sch5:Art2(4) Sch5:Art3 Sch5:Art3(1) Sch5:Art3(1)(a) Sch5:Art3(1)(b)
Sch5:Art3(2) Sch5:Art3(3) Sch5:Art3(4) Sch5:Art4 Sch5:Art5 Sch5:Art6 Sch5:Art6(1) Sch5:Art6(2) Sch5:Art7
Sch5:Art8 Sch5:Art9 Sch5:Art10 Sch5:Art11 Sch5:Art11(1) Sch5:Art11(2) Sch5:Art12 Sch5:Art12(1) Sch5:Art12(2)
Sch5:Art13 Sch5:Art13(1) Sch5:Art13(2) Sch5:Art14 Sch5:Art14(1) Sch5:Art14(2) Sch5:Art14(3) Sch5:Art14(4)
Sch5:Art15 Sch5:Art15(a) Sch5:Art15(b) Sch5:Art15(c) Sch5:Art15(d) Sch5:Art16 Sch5:Art16(1) Sch5:Art16(2)
Sch5:Art17 Sch6 Sch6:Part1 Sch6:Part2 Sch6:Part3 Sch6:Part4 1 2 3 3(1) 3(1)(a) 3(1)(b) 3(1)(c) 3(1)(d) 3(1)(e)
3(1)(f) 3(2) 3(3) 3(4) 3(5) 4 4(1) 4(1)(a) 4(1)(b) 4(2) 4(2)(a) 4(2)(b) 4(2)(c) 4(2)(d) 4(3) 4(3)(a) 4(3)(b)
4(4) 4(5) 5 5(1) 5(1)(a) 5(1)(b) 5(1)(c) 5(1)(d) 5(2) 5(3) 5(4) 6 6(1) 6(2) 6(2)(a) 6(2)(b) 7 7(1) 7(2) 8 8(a)
8(b) 8(c) 8(d) 8(e) 9 9(a) 9(b) 9(c) 9(d) 10 10(1) 10(2) 10A 10A(1) 10A(2) 10A(2)(a) 10A(2)(a)(i)
10A(2)(a)(ii) 10A(2)(a)(iii) 10A(2)(b) 10A(2)(b)(i) 10A(2)(b)(ii) 10A(2)(b)(iii) 10A(3) 10A(3)(a) 10A(3)(b)
10A(4) 10A(4)(a) 10A(4)(b) 10A(4)(c) 11 ChapI ChapII ChapIII ChapIV ChapV ChapVI ChapVII ChapVIII ChapIX PartI
PartII PartIII PartIIIChapI PartIIIChapII PartIIIChapIII PartIIIChapIV PartIIIChapV PartIIIChapVI
PartIIIChapVII PartIIIChapVIII PartIV PartV PartVI PartIIIChapIX ChapX PartIIIChapX ChapXI PartIIIChapXI
ChapXII PartIIIChapXII Part2 Part3 Part4 Part1"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.GenevaConventionsAct
