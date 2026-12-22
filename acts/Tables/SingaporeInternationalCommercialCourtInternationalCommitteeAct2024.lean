import Law
/-! Singapore International Commercial Court (International Committee) Act 2024. Act 44 of 2024. Every provision, in the order printed. -/
namespace Law.SingaporeInternationalCommercialCourtInternationalCommitteeAct2024

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (14 files). -/
def source : String := "90eca8f1b469c6fc035e425f950f25dfb4e5cfa7af70108bda16a9373f40ad96"

noncomputable def provisions : Table := table% "
1 2 3 3(1) 3(2) 4 4(1) 4(1)(a) 4(1)(b) 4(1)(c) 4(1)(d) 4(2) 4(3) 4(4) 5 6 6(1) 6(1)(a) 6(1)(b) 6(2) 6(2)(a)
6(2)(b) 6(2)(c) 6(2)(d) 6(2)(e) 6(2)(f) 6(2)(g) 6(2)(h) 6(2)(i) 6(2)(j) 6(2)(k) 6(2)(l) 6(2)(m) 6(2)(n) 7 7(1)
7(2) 8 8(1) 8(2) 9 9(1) 9(2) 9(3) 9(4) 9(5) 9(6) 10 10(1) 10(2) 10(2)(a) 10(2)(b) 10(2)(c) 10(2)(d) 10(2)(e)
10(2)(f) 10(2)(g) 10(2)(h) 10(2)(i) 10(3) 10(4) 11 12 13 13(1) 13(1)(a) 13(1)(b) 13(2) 14 14(a) 14(b) 14(c)
14(d) 14(e) 14(f) 14(g) 14(h) 14(i) 14(j) 14(k) 14(l) 14(m) 14(n) 14(o) 14(p) 14(q) 14(r) 14(s) 14(t) 14(u)
14(v) 14(w) 14(x)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.SingaporeInternationalCommercialCourtInternationalCommitteeAct2024
