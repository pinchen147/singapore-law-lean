import Law
/-! Fisheries Act 1966. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.FisheriesAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (27 files). -/
def source : String := "c4852805e1baba151d556e4a0d3b98a036d38f21bfdbea064e7f0d8d6d306418"

noncomputable def provisions : Table := table% "
1 2 3 3(1) 3(2) 3(3) 3(4) 3(5) 4 5 5(1) 5(1)(a) 5(1)(b) 5(2) 6 6(1) 6(2) 6(2)(a) 6(2)(b) 6(2)(c) 6(3) 6(4) 7
7(1) 7(2) 7(3) 8 8(1) 8(2) 8(3) 8(4) 9 10 10(1) 10(2) 10(3) 10(4) 11 12 12(1) 12(2) 12(3) 12(3)(a) 12(3)(b) 13
13(1) 13(2) 13(2)(a) 13(2)(b) 13(3) 14 15 15(1) 15(2) 15(3) 16 16(1) 16(2) 17 18 18(1) 18(2) 18(3) 18(4) 19
19(a) 19(b) 20 20(a) 20(b) 21 22 22(a) 22(b) 22(c) 23 23(1) 23(1)(a) 23(1)(b) 23(1)(c) 23(1)(d) 23(1)(e) 23(2)
24 24(1) 24(1)(a) 24(1)(b) 24(1)(c) 24(1)(d) 24(2) 24(2)(a) 24(2)(b) 24(2)(c) 25 25(1) 25(1)(a) 25(1)(b) 25(2)
26 27 27(1) 27(2) 27(2)(a) 27(2)(b) 27(2)(c) 27(2)(d) 27(2)(d)(i) 27(2)(d)(ii) 27(2)(d)(iii) 27(2)(e) 27(2)(f)
27(2)(g) 27(2)(h) 27(2)(i) 27(2)(j) 27(2)(k) 27(2)(l) 27(2)(m) 27(2)(n) 27(2)(o) 27(2)(p) 27(2)(q) 27(2)(r)
27(2)(s) 27(2)(t) 27(2)(u) 27(2)(v) 27(2)(w) 27(2)(x) 27(2)(y) 27(2)(z) 27(2)(za) 27(2)(zb) 27(2)(zc)
27(2)(zd) 27(2)(ze) Part1 Part2 Part3 Part4 Part5"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.FisheriesAct
