import Law
/-! Hazardous Waste (Control of Export, Import and Transit) Act 1997. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.HazardousWasteControlOfExportImportAndTransitAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (50 files). -/
def source : String := "9adfe2ce455298027c58d6e9bcc969e5a6043265c2cac85f4a7fe711683b8361"

noncomputable def provisions : Table := table% "
Sch Sch:Art1 Sch:Art1(1) Sch:Art1(1)(a) Sch:Art1(1)(b) Sch:Art1(2) Sch:Art1(3) Sch:Art1(4) Sch:Art2
Sch:Art2(1) Sch:Art2(2) Sch:Art2(3) Sch:Art2(4) Sch:Art2(5) Sch:Art2(6) Sch:Art2(7) Sch:Art2(8) Sch:Art2(9)
Sch:Art2(10) Sch:Art2(11) Sch:Art2(12) Sch:Art2(13) Sch:Art2(14) Sch:Art2(15) Sch:Art2(16) Sch:Art2(17)
Sch:Art2(18) Sch:Art2(19) Sch:Art2(20) Sch:Art2(21) Sch:Art3 Sch:Art3(1) Sch:Art3(2) Sch:Art3(3) Sch:Art3(4)
Sch:Art4 Sch:Art4(1) Sch:Art4(1)(a) Sch:Art4(1)(b) Sch:Art4(1)(c) Sch:Art4(2) Sch:Art4(2)(a) Sch:Art4(2)(b)
Sch:Art4(2)(c) Sch:Art4(2)(d) Sch:Art4(2)(e) Sch:Art4(2)(f) Sch:Art4(2)(g) Sch:Art4(2)(h) Sch:Art4(3)
Sch:Art4(4) Sch:Art4(5) Sch:Art4(6) Sch:Art4(7) Sch:Art4(7)(a) Sch:Art4(7)(b) Sch:Art4(7)(c) Sch:Art4(8)
Sch:Art4(9) Sch:Art4(9)(a) Sch:Art4(9)(b) Sch:Art4(9)(c) Sch:Art4(10) Sch:Art4(11) Sch:Art4(12) Sch:Art4(13)
Sch:Art5 Sch:Art5(1) Sch:Art5(2) Sch:Art5(3) Sch:Art6 Sch:Art6(1) Sch:Art6(2) Sch:Art6(3) Sch:Art6(3)(a)
Sch:Art6(3)(b) Sch:Art6(4) Sch:Art6(5) Sch:Art6(5)(a) Sch:Art6(5)(b) Sch:Art6(5)(c) Sch:Art6(6) Sch:Art6(7)
Sch:Art6(8) Sch:Art6(9) Sch:Art6(10) Sch:Art6(11) Sch:Art7 Sch:Art8 Sch:Art9 Sch:Art9(1) Sch:Art9(1)(a)
Sch:Art9(1)(b) Sch:Art9(1)(c) Sch:Art9(1)(d) Sch:Art9(1)(e) Sch:Art9(2) Sch:Art9(2)(a) Sch:Art9(2)(b)
Sch:Art9(3) Sch:Art9(4) Sch:Art9(5) Sch:Art10 Sch:Art10(1) Sch:Art10(2) Sch:Art10(2)(a) Sch:Art10(2)(b)
Sch:Art10(2)(c) Sch:Art10(2)(d) Sch:Art10(2)(e) Sch:Art10(3) Sch:Art10(4) Sch:Art11 Sch:Art11(1) Sch:Art11(2)
Sch:Art12 Sch:Art13 Sch:Art13(1) Sch:Art13(2) Sch:Art13(2)(a) Sch:Art13(2)(b) Sch:Art13(2)(c) Sch:Art13(2)(d)
Sch:Art13(2)(e) Sch:Art13(3) Sch:Art13(3)(a) Sch:Art13(3)(b) Sch:Art13(3)(b)(i) Sch:Art13(3)(b)(ii)
Sch:Art13(3)(b)(iii) Sch:Art13(3)(b)(iv) Sch:Art13(3)(c) Sch:Art13(3)(d) Sch:Art13(3)(e) Sch:Art13(3)(f)
Sch:Art13(3)(g) Sch:Art13(3)(h) Sch:Art13(3)(i) Sch:Art13(4) Sch:Art14 Sch:Art14(1) Sch:Art14(2) Sch:Art15
Sch:Art15(1) Sch:Art15(2) Sch:Art15(3) Sch:Art15(4) Sch:Art15(5) Sch:Art15(5)(a) Sch:Art15(5)(b)
Sch:Art15(5)(c) Sch:Art15(5)(d) Sch:Art15(5)(e) Sch:Art15(6) Sch:Art15(7) Sch:Art16 Sch:Art16(1)
Sch:Art16(1)(a) Sch:Art16(1)(b) Sch:Art16(1)(c) Sch:Art16(1)(d) Sch:Art16(1)(e) Sch:Art16(1)(f)
Sch:Art16(1)(g) Sch:Art16(1)(h) Sch:Art16(1)(i) Sch:Art16(1)(j) Sch:Art16(1)(k) Sch:Art16(2) Sch:Art16(3)
Sch:Art17 Sch:Art17(1) Sch:Art17(2) Sch:Art17(3) Sch:Art17(4) Sch:Art17(5) Sch:Art17(6) Sch:Art18 Sch:Art18(1)
Sch:Art18(2) Sch:Art18(2)(a) Sch:Art18(2)(b) Sch:Art18(2)(c) Sch:Art18(3) Sch:Art18(4) Sch:Art19 Sch:Art20
Sch:Art20(1) Sch:Art20(2) Sch:Art20(3) Sch:Art20(3)(a) Sch:Art20(3)(b) Sch:Art21 Sch:Art22 Sch:Art22(1)
Sch:Art22(2) Sch:Art22(3) Sch:Art23 Sch:Art23(1) Sch:Art23(2) Sch:Art23(3) Sch:Art24 Sch:Art24(1) Sch:Art24(2)
Sch:Art25 Sch:Art25(1) Sch:Art25(2) Sch:Art25(3) Sch:Art26 Sch:Art26(1) Sch:Art26(2) Sch:Art27 Sch:Art27(1)
Sch:Art27(2) Sch:Art28 Sch:Art29 Sch:Art29(a) Sch:Art29(b) Sch:Art29(c) Sch:Art29(d) Sch:Art29(b)(i)
Sch:Art29(i) Sch:Art29(b)(i)(A) Sch:Art29(i)(A) Sch:Art29(b)(i)(B) Sch:Art29(i)(B) Sch:Art29(b)(i)(C)
Sch:Art29(i)(C) Sch:Art29(b)(i)(D) Sch:Art29(i)(D) Sch:Art29(b)(i)(E) Sch:Art29(i)(E) Sch:Art29(b)(i)(F)
Sch:Art29(i)(F) Sch:Art29(b)(i)(G) Sch:Art29(i)(G) Sch:Art29(b)(ii) Sch:Art29(ii) Sch:Art29(b)(ii)(A)
Sch:Art29(ii)(A) Sch:Art29(b)(ii)(B) Sch:Art29(ii)(B) Sch:Art29(b)(ii)(C) Sch:Art29(ii)(C) Sch:Art29(b)(ii)(D)
Sch:Art29(ii)(D) Sch:Art29(b)(ii)(E) Sch:Art29(ii)(E) Sch:Art29(b)(iii) Sch:Art29(iii) Sch:Art29(b)(iii)(A)
Sch:Art29(iii)(A) Sch:Art29(b)(iii)(B) Sch:Art29(iii)(B) Sch:Art29(b)(iii)(BA) Sch:Art29(iii)(BA)
Sch:Art29(b)(iii)(BB) Sch:Art29(iii)(BB) Sch:Art29(b)(iii)(C) Sch:Art29(iii)(C) Sch:Art29(b)(iii)(D)
Sch:Art29(iii)(D) Sch:Art29(1) Sch:Art29(2) Sch:Art29(3) Sch:Art29(4) Sch:Art29(5) Sch:Art29(6) Sch:Art29(7)
Sch:Art29(8) Sch:Art29(9) Sch:Art29(10) Sch:Art29(11) Sch:Art29(12) Sch:Art29(13) Sch:Art29(14) Sch:Art29(15)
Sch:Art29(16) Sch:Art29(17) Sch:Art29(18) Sch:Art29(19) Sch:Art29(20) Sch:Art29(21) Sch:Art10(3)(a)
Sch:Art10(3)(b) Sch:Art10(3)(c) Sch:Art10(3)(d) Sch:Art10(3)(e) Sch:Art10(3)(f) Sch:Art10(3)(g)
Sch:Art10(3)(h) Sch:Art10(3)(i) Sch:Art10(3)(b)(PCN) Sch:Art10(5) Sch:Art10(6) Sch:Art10(7) Sch:Art10(8)
Sch:Art10(8)(a) Sch:Art10(8)(b) Sch:Art10(8)(c) Sch:Art10(8)(d) Sch:Art10(8)(e) Sch:Art10(8)(f)
Sch:Art10(8)(g) Sch:Art10(8)(h) Sch:Art10(8)(i) Sch:Art10(8)(j) Sch:Art10(8)(k) Sch:Art10(8)(l)
Sch:Art10(8)(m) Sch:Art10(8)(n) Sch:Art10(8)(o) Sch:Art10(8)(p) Sch:Art10(8)(q) Sch:Art10(8)(r)
Sch:Art10(8)(s) Sch:Art10(8)(t) Sch:Art10(8)(u) Sch:Art10(8)(v) Sch:Art10(8)(b)(i) Sch:Art10(8)(b)(ii)
Sch:Art10(8)(b)(iii) Sch:Art10(8)(b)(iv) Sch:Art10(8)(b)(v) Sch:Art10(1)(a) Sch:Art10(1)(b) Sch:Art10(1)(c)
Sch:Art10(1)(d) Sch:Art10(1)(e) Sch:Art10(1)(f) Sch:Art10(1)(g) Sch:Art10(1)(h) Sch:Art10(1)(i)
Sch:Art10(1)(j) Sch:Art10(1)(k) Sch:Art10(1)(l) Sch:Art10(1)(m) Sch:Art10(1)(n) Sch:Art10(1)(o)
Sch:Art10(1)(p) Sch:Art10(1)(q) Sch:Art10(1)(r) Sch:Art10(2)(f) Sch:Art10(2)(g) Sch:Art10(2)(h)
Sch:Art10(2)(i) Sch:Art10(2)(j) Sch:Art10(2)(k) Sch:Art10(2)(l) Sch:Art10(2)(m) Sch:Art10(2)(n)
Sch:Art10(2)(a)(i) Sch:Art10(2)(a)(i)(A) Sch:Art10(2)(i)(A) Sch:Art10(2)(a)(i)(B) Sch:Art10(2)(i)(B)
Sch:Art10(2)(a)(i)(C) Sch:Art10(2)(i)(C) Sch:Art10(2)(a)(i)(D) Sch:Art10(2)(i)(D) Sch:Art10(2)(a)(i)(E)
Sch:Art10(2)(i)(E) Sch:Art10(2)(a)(i)(F) Sch:Art10(2)(i)(F) Sch:Art10(2)(a)(i)(G) Sch:Art10(2)(i)(G)
Sch:Art10(2)(a)(ii) Sch:Art10(2)(ii) Sch:Art10(2)(a)(ii)(A) Sch:Art10(2)(ii)(A) Sch:Art10(2)(a)(ii)(B)
Sch:Art10(2)(ii)(B) Sch:Art10(2)(a)(ii)(C) Sch:Art10(2)(ii)(C) Sch:Art10(2)(a)(ii)(D) Sch:Art10(2)(ii)(D)
Sch:Art10(2)(a)(ii)(E) Sch:Art10(2)(ii)(E) Sch:Art10(2)(a)(iii) Sch:Art10(2)(iii) Sch:Art10(2)(a)(iii)(A)
Sch:Art10(2)(iii)(A) Sch:Art10(2)(a)(iii)(B) Sch:Art10(2)(iii)(B) Sch:Art10(2)(a)(iii)(BA)
Sch:Art10(2)(iii)(BA) Sch:Art10(2)(a)(iii)(BB) Sch:Art10(2)(iii)(BB) Sch:Art10(2)(a)(iii)(C)
Sch:Art10(2)(iii)(C) Sch:Art10(2)(a)(iii)(D) Sch:Art10(2)(iii)(D) Sch:Art10(9) Sch:Art10(10) Sch:Art10(11)
Sch:Art10(11)(a) Sch:Art10(11)(b) Sch:Art10(12) Sch:Art10(13) Sch:Art10(13)(a) Sch:Art10(13)(b)
Sch:Art10(13)(c) Sch:Art10(13)(d) Sch:Art10(13)(e) Sch:Art10(13)(f) Sch:Art10(13)(g) Sch:Art10(14) 1 2 2(1)
2(1)(a) 2(1)(b) 2(1)(c) 2(1)(d) 2(1)(e) 2(2) 2(2)(a) 2(2)(b) 2(2)(c) 3 3(1) 3(1)(a) 3(1)(a)(i) 3(1)(a)(ii)
3(1)(b) 3(1)(c) 3(2) 3(2)(a) 3(2)(b) 3(2)(c) 3(3) 4 4(a) 4(a)(i) 4(a)(ii) 4(b) 5 5(1) 5(1)(a) 5(1)(b) 5(2)
5(2)(a) 5(2)(b) 5(3) 5(3)(a) 5(3)(b) 5(3)(c) 5(4) 5(4)(a) 5(4)(b) 5(5) 5(6) 5(7) 6 6(1) 6(2) 6(2)(a) 6(2)(b) 7
7(1) 7(1)(a) 7(1)(b) 7(2) 7(3) 7(4) 8 9 9(1) 9(1)(a) 9(1)(b) 9(1)(c) 9(2) 9(2)(a) 9(2)(b) 9(2)(c) 10 10(1)
10(1)(a) 10(1)(b) 10(1)(c) 10(2) 10(2)(a) 10(2)(b) 11 11(1) 11(1)(a) 11(1)(b) 11(2) 11(2)(a) 11(2)(b) 12 13 14
15 15(1) 15(2) 16 16(1) 16(1)(a) 16(1)(b) 16(2) 16(3) 17 17(a) 17(b) 18 18(1) 18(1)(a) 18(1)(b) 18(1)(c)
18(1)(d) 18(2) 18(2)(a) 18(2)(b) 18(3) 19 19(1) 19(1)(a) 19(1)(b) 19(2) 19(2)(a) 19(2)(b) 19(3) 20 20(1)
20(1)(a) 20(1)(b) 20(1)(c) 20(1)(d) 20(2) 20(2)(a) 20(2)(b) 20(3) 21 21(1) 21(1)(a) 21(1)(b) 21(2) 21(2)(a)
21(2)(b) 21(3) 21(4) 21(4)(a) 21(4)(b) 21(5) 21(5)(a) 21(5)(b) 21(5)(b)(i) 21(5)(b)(ii) 21(6) 21(7) 21(7)(a)
21(7)(b) 21(8) 21(8)(a) 21(8)(b) 21(8)(b)(i) 21(8)(b)(ii) 21(9) 22 22(1) 22(1)(a) 22(1)(b) 22(2) 22(2)(a)
22(2)(b) 22(3) 22(3)(a) 22(3)(b) 22(4) 22(4)(a) 22(4)(b) 22(4)(b)(i) 22(4)(b)(ii) 22(5) 22(5)(a) 22(5)(b)
22(6) 22(6)(a) 22(6)(b) 22(6)(b)(i) 22(6)(b)(ii) 23 24 24(1) 24(2) 24(3) 24(4) 24(5) 25 25(1) 25(1)(a)
25(1)(b) 25(1)(c) 25(2) 25(2)(a) 25(2)(b) 25(3) 25(4) 25(4)(a) 25(4)(b) 26 26(1) 26(1)(a) 26(1)(b) 26(2)
26(2)(a) 26(2)(b) 26(3) 26(3)(a) 26(3)(b) 27 27(1) 27(2) 27(2)(a) 27(2)(b) 27(2)(c) 27(3) 27(3)(a) 27(3)(b) 28
28(1) 28(1)(a) 28(1)(b) 28(2) 28(2)(a) 28(2)(b) 28(3) 28(4) 28(5) 28(5)(a) 28(5)(b) 28(5)(c) 28(6) 28(6)(a)
28(6)(b) 28(6)(c) 28(7) 28(8) 29 29(1) 29(2) 29(2)(a) 29(2)(b) 29(2)(b)(i) 29(2)(b)(ii) 29(2)(b)(iii) 30 30(1)
30(1)(a) 30(1)(b) 30(2) 30(2)(a) 30(2)(b) 30(2)(c) 30(2)(d) 30(2)(e) 30(3) 30(3)(a) 30(3)(b) 30(3)(c) 30(3)(d)
30(3)(e) 30(4) 30(4)(a) 30(4)(b) 30(4)(c) 30(4)(d) 30(4)(e) 30(5) 30(5)(a) 30(5)(b) 30(5)(c) 30(5)(d) 30(6)
30(7) 31 31(1) 31(1)(a) 31(1)(b) 31(2) 31(3) 31(4) 32 32(1) 32(1)(a) 32(1)(b) 32(1)(c) 32(1)(d) 32(1)(e)
32(1)(f) 32(1)(g) 32(1)(g)(i) 32(1)(g)(ii) 32(1)(h) 32(2) 32(2)(a) 32(2)(b) 32(2)(b)(i) 32(2)(b)(ii) 32(2)(c)
32(3) 32(4) 33 33(1) 33(1)(a) 33(1)(b) 33(1)(c) 33(2) 33(2)(a) 33(2)(b) 33(3) 34 34(1) 34(1)(a) 34(1)(b)
34(1)(c) 34(2) 34(3) 35 35(1) 35(2) 36 36(a) 36(b) 36(c) 37 37(1) 37(1)(a) 37(1)(b) 37(1)(b)(i) 37(1)(b)(ii)
37(2) 37(2)(a) 37(2)(b) 37(2)(b)(i) 37(2)(b)(ii) 37(3) 38 39 39(1) 39(1)(a) 39(1)(b) 39(2) 39(3) 40 40(1)
40(2) 40(3) 41 41(1) 41(2) 41(3) 41(4) 41(5) 42 42(1) 42(1)(a) 42(1)(b) 42(2) 42(2)(a) 42(2)(b) 42(2)(c)
42(2)(d) 42(2)(d)(i) 42(2)(d)(ii) 42(2)(e) 42A 43 44 45 46 46(1) 46(1)(a) 46(1)(b) 46(1)(c) 46(1)(d) 46(1)(e)
46(1)(e)(i) 46(1)(e)(ii) 46(1)(f) 46(2) 46(3) 47 47(1) 47(2) 48 48(1) 48(1)(a) 48(1)(b) 48(2) 48(2)(a)
48(2)(b) 48(2)(c) 48(2)(d) 48(2)(e) 48(3) Part1 Part2 Part3 Part4 Part5 Part6"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.HazardousWasteControlOfExportImportAndTransitAct
