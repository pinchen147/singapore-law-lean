import Law
/-! Undesirable Publications Act 1967. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.UndesirablePublicationsAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (21 files). -/
def source : String := "cb067651fce1c80ee95199454aeb626d0ed7457754f1c3fc0f680b98c780dee3"

noncomputable def provisions : Table := table% "
1 2 2(a) 2(b) 2(c) 2(d) 2(e) 2(e)(i) 2(e)(ii) 3 4 4(1) 4(1)(a) 4(1)(b) 4(2) 4(2)(a) 4(2)(a)(i) 4(2)(i)
4(2)(a)(ii) 4(2)(ii) 4(2)(a)(iii) 4(2)(iii) 4(2)(a)(iv) 4(2)(iv) 4(2)(b) 4(2)(c) 4(2)(d) 4(2)(e) 4(3) 4(4) 5
5(1) 5(2) 5(2)(a) 5(2)(b) 5(3) 5(4) 5(5) 6 6(1) 6(2) 6(3) 7 7(1) 7(1)(a) 7(1)(b) 7(2) 8 8(1) 8(1)(a) 8(1)(b)
8(1)(c) 8(1)(d) 8(2) 8(3) 9 10 10(1) 10(2) 11 11(a) 11(b) 11(c) 12 12(a) 12(b) 12(c) 13 13(1) 13(1)(a)
13(1)(b) 13(1)(c) 13(2) 13(3) 13(3)(a) 13(3)(b) 14 15 15(1) 15(2) 15(2)(a) 15(2)(b) 16 16(1) 16(1)(a) 16(1)(b)
16(2) 16(2)(a) 16(2)(b) 16(3) 16(3)(a) 16(3)(b) 16(3)(b)(i) 16(3)(i) 16(3)(b)(ii) 16(3)(ii) 16(4) 16(4)(a)
16(4)(b) 17 17(1) 17(2) 17(3) 17(4) 17(5) 17(6) 17(7) 17(7)(a) 17(7)(b) 18 18(1) 18(2) 18(3) 18(4) 19 20 20(1)
20(2) 20(3) 20(4) 20(5) 21 21(1) 21(2) 21(3) 21(4) 21(5)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.UndesirablePublicationsAct
