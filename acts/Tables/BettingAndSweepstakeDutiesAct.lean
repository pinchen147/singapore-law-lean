import Law
/-! Betting and Sweepstake Duties Act 1950. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.BettingAndSweepstakeDutiesAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (12 files). -/
def source : String := "2eafeb85b1ee398d10790e8f32291accaeaf73145d819026dd6ec252243da309"

noncomputable def provisions : Table := table% "
1 2 3 3(1) 3(2) 3(3) 4 4(1) 4(2) 4(2)(a) 4(2)(b) 4(2)(c) 4(2)(d) 4(2)(e) 4(2)(f) 5 6 6(1) 6(1)(a) 6(1)(b)
6(1)(b)(i) 6(1)(b)(ii) 6(1)(b)(iii) 6(1)(b)(iv) 6(1)(b)(v) 6(1)(c) 6(2) 6(3) 7 8 9 10 10(1) 10(2) 11 11(1)
11(1)(a) 11(1)(b) 11(2) 11(3) 12 12(1) 12(1)(a) 12(1)(b) 12(2) 12(3) 12(3)(a) 12(3)(b)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.BettingAndSweepstakeDutiesAct
