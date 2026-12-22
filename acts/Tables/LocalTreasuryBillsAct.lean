import Law
/-! Local Treasury Bills Act 1923. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.LocalTreasuryBillsAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (12 files). -/
def source : String := "6a96869a432ef60ee05797f0ca86b9bf7402b80c2b272c2d597da3373e018d1d"

noncomputable def provisions : Table := table% "
1 2 2(a) 2(b) 3 3(1) 3(1)(a) 3(1)(b) 3(2) 3(3) 3(3)(a) 3(3)(b) 3(3)(b)(i) 3(3)(b)(ii) 3(3)(b)(iii) 3(3)(c)
3(3)(d) 4 5 6 6(a) 6(b) 7 8 8(1) 8(2) 9 9(1) 9(2) 9(2)(a) 9(2)(b) 9(2)(c) 9(2)(d) 9(3) 10 10(1) 10(2) 10(2)(a)
10(2)(b) 10(3) 10(3)(a) 10(3)(b) 10(4) 10(5) 11 11(1) 11(1)(a) 11(1)(b) 11(2) 12 12(1) 12(2)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.LocalTreasuryBillsAct
