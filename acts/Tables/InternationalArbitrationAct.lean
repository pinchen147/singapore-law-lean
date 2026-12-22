import Law
/-! International Arbitration Act 1994. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.InternationalArbitrationAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (55 files). -/
def source : String := "6c70d1cb9b1d7034157e92a42be7528da0161d5c89c1fd7d748de59380d48a2e"

noncomputable def provisions : Table := table% "
Sch1 Sch1:ChapI Sch1:1 Sch1:1(1) Sch1:1(2) Sch1:1(3) Sch1:1(3)(a) Sch1:1(3)(b) Sch1:1(3)(b)(i)
Sch1:1(3)(b)(ii) Sch1:1(3)(c) Sch1:1(4) Sch1:1(4)(a) Sch1:1(4)(b) Sch1:1(5) Sch1:Art2 Sch1:Art2(a)
Sch1:Art2(b) Sch1:Art2(c) Sch1:Art2(d) Sch1:Art2(e) Sch1:Art2(f) Sch1:Art3 Sch1:Art3(1) Sch1:Art3(1)(a)
Sch1:Art3(1)(b) Sch1:Art3(2) Sch1:Art4 Sch1:Art5 Sch1:Art6 Sch1:ChapII Sch1:Art7 Sch1:Art7(1) Sch1:Art7(2)
Sch1:Art8 Sch1:Art8(1) Sch1:Art8(2) Sch1:Art9 Sch1:ChapIII Sch1:Art10 Sch1:Art10(1) Sch1:Art10(2) Sch1:Art11
Sch1:Art11(1) Sch1:Art11(2) Sch1:Art11(3) Sch1:Art11(3)(a) Sch1:Art11(3)(b) Sch1:Art11(4) Sch1:Art11(4)(a)
Sch1:Art11(4)(b) Sch1:Art11(4)(c) Sch1:Art11(5) Sch1:Art12 Sch1:Art12(1) Sch1:Art12(2) Sch1:Art13
Sch1:Art13(1) Sch1:Art13(2) Sch1:Art13(3) Sch1:Art14 Sch1:Art14(1) Sch1:Art14(2) Sch1:Art15 Sch1:ChapIV
Sch1:Art16 Sch1:Art16(1) Sch1:Art16(2) Sch1:Art16(3) Sch1:Art17 Sch1:ChapV Sch1:Art18 Sch1:Art19 Sch1:Art19(1)
Sch1:Art19(2) Sch1:Art20 Sch1:Art20(1) Sch1:Art20(2) Sch1:Art21 Sch1:Art22 Sch1:Art22(1) Sch1:Art22(2)
Sch1:Art23 Sch1:Art23(1) Sch1:Art23(2) Sch1:Art24 Sch1:Art24(1) Sch1:Art24(2) Sch1:Art24(3) Sch1:Art25
Sch1:Art25(a) Sch1:Art25(b) Sch1:Art25(c) Sch1:Art26 Sch1:Art26(1) Sch1:Art26(1)(a) Sch1:Art26(1)(b)
Sch1:Art26(2) Sch1:Art27 Sch1:ChapVI Sch1:Art28 Sch1:Art28(1) Sch1:Art28(2) Sch1:Art28(3) Sch1:Art28(4)
Sch1:Art29 Sch1:Art30 Sch1:Art30(1) Sch1:Art30(2) Sch1:Art31 Sch1:Art31(1) Sch1:Art31(2) Sch1:Art31(3)
Sch1:Art31(4) Sch1:Art32 Sch1:Art32(1) Sch1:Art32(2) Sch1:Art32(2)(a) Sch1:Art32(2)(b) Sch1:Art32(2)(c)
Sch1:Art32(3) Sch1:Art33 Sch1:Art33(1) Sch1:Art33(1)(a) Sch1:Art33(1)(b) Sch1:Art33(2) Sch1:Art33(3)
Sch1:Art33(4) Sch1:Art33(5) Sch1:ChapVII Sch1:Art34 Sch1:Art34(1) Sch1:Art34(2) Sch1:Art34(2)(a)
Sch1:Art34(2)(a)(i) Sch1:Art34(2)(a)(ii) Sch1:Art34(2)(a)(iii) Sch1:Art34(2)(a)(iv) Sch1:Art34(2)(b)
Sch1:Art34(2)(b)(i) Sch1:Art34(2)(b)(ii) Sch1:Art34(3) Sch1:Art34(4) Sch1:ChapVIII Sch1:Art35 Sch1:Art35(1)
Sch1:Art35(2) Sch1:Art36 Sch1:Art36(1) Sch1:Art36(1)(a) Sch1:Art36(1)(a)(i) Sch1:Art36(1)(a)(ii)
Sch1:Art36(1)(a)(iii) Sch1:Art36(1)(a)(iv) Sch1:Art36(1)(a)(v) Sch1:Art36(1)(b) Sch1:Art36(1)(b)(i)
Sch1:Art36(1)(b)(ii) Sch1:Art36(2) Sch2 Sch2:ArtI Sch2:ArtI(1) Sch2:ArtI(2) Sch2:ArtI(3) Sch2:ArtII
Sch2:ArtII(1) Sch2:ArtII(2) Sch2:ArtII(3) Sch2:ArtIII Sch2:ArtIV Sch2:ArtIV(1) Sch2:ArtIV(1)(a)
Sch2:ArtIV(1)(b) Sch2:ArtIV(2) Sch2:ArtV Sch2:ArtV(1) Sch2:ArtV(1)(a) Sch2:ArtV(1)(b) Sch2:ArtV(1)(c)
Sch2:ArtV(1)(d) Sch2:ArtV(1)(e) Sch2:ArtV(2) Sch2:ArtV(2)(a) Sch2:ArtV(2)(b) Sch2:ArtVI Sch2:ArtVII
Sch2:ArtVII(1) Sch2:ArtVII(2) Sch2:ArtVIII Sch2:ArtVIII(1) Sch2:ArtVIII(2) Sch2:ArtIX Sch2:ArtIX(1)
Sch2:ArtIX(2) Sch2:ArtX Sch2:ArtX(1) Sch2:ArtX(2) Sch2:ArtX(3) Sch2:ArtXI Sch2:ArtXI(a) Sch2:ArtXI(b)
Sch2:ArtXI(c) Sch2:ArtXII Sch2:ArtXII(1) Sch2:ArtXII(2) Sch2:ArtXIII Sch2:ArtXIII(1) Sch2:ArtXIII(2)
Sch2:ArtXIII(3) Sch2:ArtXIV Sch2:ArtXV Sch2:ArtXV(a) Sch2:ArtXV(b) Sch2:ArtXV(c) Sch2:ArtXV(d) Sch2:ArtXV(e)
Sch2:ArtXVI Sch2:ArtXVI(1) Sch2:ArtXVI(2) 1 2 2(1) 2(2) 2A 2A(1) 2A(2) 2A(3) 2A(4) 2A(5) 2A(6) 2A(7) 2A(8)
2A(9) 2A(10) 3 3(1) 3(2) 4 4(1) 4(1)(a) 4(1)(b) 4(2) 5 5(1) 5(2) 5(2)(a) 5(2)(b) 5(2)(b)(i) 5(2)(b)(ii)
5(2)(c) 5(3) 5(3)(a) 5(3)(b) 5(4) 6 6(1) 6(2) 6(3) 6(4) 6(5) 6(5)(a) 6(5)(b) 7 7(1) 7(1)(a) 7(1)(b) 7(2) 8
8(1) 8(2) 8(3) 8A 8A(1) 8A(2) 8A(2)(a) 8A(2)(b) 8A(3) 9 9A 9A(1) 9A(2) 9B 9B(1) 9B(1)(a) 9B(1)(b) 9B(1)(c)
9B(2) 9B(2)(a) 9B(2)(b) 9B(3) 9B(4) 10 10(1) 10(2) 10(3) 10(3)(a) 10(3)(b) 10(4) 10(5) 10(6) 10(6)(a) 10(6)(b)
10(7) 10(8) 10(9) 10(9)(a) 10(9)(b) 10(10) 10(10)(a) 10(10)(b) 10(11) 11 11(1) 11(2) 11A 12 12(1) 12(1)(a)
12(1)(b) 12(1)(c) 12(1)(d) 12(1)(e) 12(1)(f) 12(1)(g) 12(1)(h) 12(1)(i) 12(1)(j) 12(1)(j)(i) 12(1)(j)(ii)
12(1)(j)(iii) 12(2) 12(3) 12(4) 12(4)(a) 12(4)(b) 12(5) 12(5)(a) 12(5)(b) 12(6) 12A 12A(1) 12A(1)(a) 12A(1)(b)
12A(2) 12A(3) 12A(4) 12A(5) 12A(6) 12A(7) 13 13(1) 13(2) 13(3) 13(4) 15 15(1) 15(1)(a) 15(1)(b) 15(2) 15A
15A(1) 15A(2) 15A(3) 15A(4) 15A(5) 15A(6) 15A(7) 16 16(1) 16(2) 16(3) 16(3)(a) 16(3)(b) 16(4) 16(5) 16(5)(a)
16(5)(b) 17 17(1) 17(2) 17(2)(a) 17(2)(b) 17(3) 17(4) 18 18(a) 18(b) 19 19A 19A(1) 19A(2) 19A(2)(a) 19A(2)(b)
19A(3) 19B 19B(1) 19B(2) 19B(3) 19B(4) 19C 19C(1) 19C(2) 19C(2)(a) 19C(2)(b) 19C(3) 19C(4) 19C(4)(a) 19C(4)(b)
19C(5) 20 20(1) 20(1)(a) 20(1)(b) 20(1)(c) 20(2) 20(3) 21 21(1) 21(2) 21(3) 21(4) 22 23 23(1) 23(2) 23(3)
23(3)(a) 23(3)(b) 23(4) 23(4)(a) 23(4)(b) 24 24(a) 24(b) 25 25(a) 25(b) 25A 25A(1) 25A(2) 25A(3) 26 26(1)
26(2) 26(3) 26(4) 26A 26A(1) 26A(1)(a) 26A(1)(b) 26A(1)(c) 26A(1)(d) 26A(1)(e) 26A(1)(f) 26A(1)(g) 26A(1)(h)
26A(1)(i) 26A(1)(j) 26A(2) 26A(3) 26A(4) 26A(4)(a) 26A(4)(b) 26A(4)(c) 26A(5) 26B 26B(1) 26B(2) 26B(3)
26B(3)(a) 26B(3)(b) 26B(4) 26B(4)(a) 26B(4)(b) 26B(4)(c) 26B(4)(d) 26C 26C(1) 26C(2) 26C(3) 26C(3)(a)
26C(3)(b) 26C(4) 26C(4)(a) 26C(4)(b) 26D 26D(1) 26D(2) 26E 26E(1) 26E(2) 26F 26F(1) 26F(1)(a) 26F(1)(b) 26F(2)
26F(2)(a) 26F(2)(b) 26F(3) 26G 27 27(1) 27(2) 27(3) 28 28(1) 28(2) 29 29(1) 29(2) 30 30(1) 30(1)(a) 30(1)(b)
30(1)(c) 30(2) 31 31(1) 31(2) 31(2)(a) 31(2)(b) 31(2)(c) 31(2)(d) 31(2)(e) 31(2)(f) 31(3) 31(4) 31(4)(a)
31(4)(b) 31(5) 31(5)(a) 31(5)(b) 33 33(1) 33(2) 33(3) 34 35 ChapI ChapII ChapIII ChapIV ChapV ChapVI ChapVII
ChapVIII Part1 Part2 Part2A Part3 Part4"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

/-- Printed as deleted, repealed, omitted or spent. -/
noncomputable def deleted : Tree Nat := table% "
14 32"

theorem deleted_absent : ∀ k ∈ deleted, ¬ k ∈ provisions := absent sorted (by decide +kernel)

end Law.InternationalArbitrationAct
