import Law
/-! Mutual Benefit Organisations Act 1960. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.MutualBenefitOrganisationsAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (50 files). -/
def source : String := "7627c33507e965c97ca9871c04bb89fc6620c9c2cfae4d3f00d627665d8304a7"

noncomputable def provisions : Table := table% "
Sch Sch:1 Sch:2 Sch:3 Sch:4 Sch:5 Sch:6 Sch:7 Sch:8 Sch:9 Sch:10 Sch:10(a) Sch:10(b) 1 2 2(a) 2(b) 2(c) 3 4
4(1) 4(2) 4(3) 4(4) 5 5(1) 5(2) 5(3) 5(4) 5(5) 6 6(1) 6(1)(a) 6(1)(b) 6(1)(c) 6(1)(d) 6(1)(e) 6(1)(f) 6(1)(g)
6(1)(h) 6(2) 6(2)(a) 6(2)(a)(i) 6(2)(a)(ii) 6(2)(b) 7 8 9 9(1) 9(2) 9(3) 10 11 11(1) 11(2) 11(3) 11(4) 12
12(1) 12(1)(a) 12(1)(b) 12(2) 13 13(1) 13(2) 14 14(1) 14(2) 14(2)(a) 14(2)(b) 14(2)(c) 14(3) 15 16 16(a) 16(b)
17 17(1) 17(2) 18 19 20 20(a) 20(b) 21 22 22(1) 22(2) 22(3) 22(4) 23 24 24(1) 24(2) 25 25(1) 25(1)(a) 25(1)(b)
25(2) 26 27 27(1) 27(1)(a) 27(1)(b) 27(2) 27(3) 27(4) 27(5) 27(6) 28 28(1) 28(1)(a) 28(1)(a)(i) 28(1)(a)(ii)
28(1)(a)(iii) 28(1)(a)(iv) 28(1)(a)(v) 28(1)(a)(vi) 28(1)(a)(vii) 28(1)(b) 28(1)(c) 28(2) 28(3) 28(4) 28(5)
28(6) 29 29(1) 29(2) 29(3) 30 30(1) 30(2) 31 31(1) 31(1)(a) 31(1)(b) 31(1)(c) 31(1)(d) 31(1)(e) 31(2) 32 32(a)
32(b) 32(c) 33 33(a) 33(a)(i) 33(a)(ii) 33(a)(iii) 33(b) 33(c) 33(d) 33(e) 34 34(1) 34(2) 34(2)(a) 34(2)(b)
34(2)(c) 34(3) 34(4) 34(5) 34(6) 34(7) 35 35(1) 35(2) 36 36(1) 36(1)(a) 36(1)(b) 36(2) 36(3) 36(4) 37 38 39 40
41 41(a) 41(b) 42 42(1) 42(1)(a) 42(1)(b) 42(1)(c) 42(1)(d) 42(2) 43 44 45 45(1) 45(2) 46 47 47(1) 47(2) 47(3)
48 48(1) 48(2) 49 49(1) 49(1)(a) 49(1)(b) 49(1)(c) 49(1)(d) 49(1)(e) 49(1)(f) 49(1)(g) 49(1)(h) 49(2) 49(3)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.MutualBenefitOrganisationsAct
