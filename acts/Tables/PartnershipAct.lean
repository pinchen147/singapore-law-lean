import Law
/-! Partnership Act 1890. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.PartnershipAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (47 files). -/
def source : String := "6abd471d871473eb68e153844162c52854e8f6dff59699ee06b32b7dd4e1b4e5"

noncomputable def provisions : Table := table% "
1 1(1) 1(2) 1(2)(a) 1(2)(b) 2 2(a) 2(b) 2(c) 2(c)(i) 2(c)(ii) 2(c)(iii) 2(c)(iv) 2(c)(v) 3 4 5 6 7 8 9 10 11
11(a) 11(b) 12 13 13(a) 13(b) 14 15 16 17 17(1) 17(2) 17(3) 18 19 20 20(1) 20(2) 21 22 23 23(1) 23(2) 23(3) 24
24(a) 24(b) 24(b)(i) 24(b)(ii) 24(c) 24(d) 24(e) 24(f) 24(g) 24(h) 24(i) 25 26 26(1) 26(2) 27 27(1) 27(2) 28
29 29(l) 29(2) 30 31 31(1) 31(2) 32 32(1) 32(1)(a) 32(1)(b) 32(1)(c) 32(2) 33 33(1) 33(2) 34 35 35(a) 35(b)
35(c) 35(d) 35(e) 36 36(1) 36(2) 36(3) 37 38 39 40 40(a) 40(b) 41 41(a) 41(b) 41(c) 42 43 44 44(a) 44(b)
44(b)(i) 44(b)(ii) 44(b)(iii) 44(b)(iv) 45 46 47"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.PartnershipAct
