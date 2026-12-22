import Law
/-! Reciprocal Enforcement of Foreign Judgments Act 1959. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.ReciprocalEnforcementOfForeignJudgmentsAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (14 files). -/
def source : String := "7d21edb2d04590a02aae01a64be966dbe2e77a3cbae21bb9731a8067b00c5fb8"

noncomputable def provisions : Table := table% "
1 2 2(1) 2(1)(a) 2(1)(a)(i) 2(1)(a)(ii) 2(1)(a)(iii) 2(1)(b) 2(2) 2(2)(a) 2(2)(b) 2(2)(c) 2(2)(d) 2(2)(e)
2(2)(f) 2(3) 2(4) 2A 3 3(1) 3(1)(a) 3(1)(b) 3(1)(c) 3(2) 3(2)(a) 3(2)(b) 3(3) 3(3)(a) 3(3)(b) 3(4) 3(4)(a)
3(4)(b) 3(4)(c) 3(5) 3(5)(a) 3(5)(b) 3(6) 4 4(1) 4(1)(a) 4(1)(b) 4(2) 4(3) 4(3)(a) 4(3)(b) 4(3)(c) 4(4)
4(4)(a) 4(4)(b) 4(5) 4(6) 4(7) 4(7)(a) 4(7)(b) 4(7)(c) 4(7)(d) 4(8) 4(9) 4(10) 4(11) 5 5(1) 5(1)(a) 5(1)(a)(i)
5(1)(a)(ii) 5(1)(a)(iii) 5(1)(a)(iv) 5(1)(a)(v) 5(1)(a)(vi) 5(1)(b) 5(1)(c) 5(2) 5(3) 5(3)(a) 5(3)(a)(i)
5(3)(a)(i)(A) 5(3)(a)(i)(B) 5(3)(a)(i)(C) 5(3)(a)(ii) 5(3)(a)(iii) 5(3)(a)(iv) 5(3)(a)(v) 5(3)(b) 5(3)(c) 5(4)
5(4)(a) 5(4)(b) 5(4)(c) 5(5) 6 6(1) 6(1)(a) 6(1)(b) 6(2) 6(3) 7 7(1) 7(2) 7(3) 8 8(1) 8(1)(a) 8(1)(b) 8(1)(c)
8(1)(d) 8(1)(e) 8(1)(f) 8(2) 9 10 10(a) 10(a)(i) 10(i) 10(a)(ii) 10(ii) 10(b) 10(c) 11 11(1) 11(2) 11(2)(a)
11(2)(a)(i) 11(2)(a)(ii) 11(2)(a)(iii) 11(2)(b) 11(3) 12 12(1) 12(2) 12(3) 13 13(1) 13(1)(a) 13(1)(b) 13(2)
Part1 Part2 Part3"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.ReciprocalEnforcementOfForeignJudgmentsAct
