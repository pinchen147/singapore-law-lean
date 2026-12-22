import Law
/-! Contracts (Rights of Third Parties) Act 2001. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.ContractsRightsOfThirdPartiesAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (9 files). -/
def source : String := "28b77c398fa357e23f784495ac65292aeb8fe5649f941a562cbd9b14c9aa5dd8"

noncomputable def provisions : Table := table% "
1 1(1) 1(2) 1(3) 1(3)(a) 1(3)(b) 2 2(1) 2(1)(a) 2(1)(b) 2(2) 2(3) 2(4) 2(5) 2(6) 2(7) 3 3(1) 3(1)(a) 3(1)(b)
3(1)(c) 3(2) 3(2)(a) 3(2)(b) 3(3) 3(3)(a) 3(3)(b) 3(4) 3(4)(a) 3(4)(b) 3(5) 3(6) 3(7) 4 4(1) 4(2) 4(2)(a)
4(2)(b) 4(3) 4(3)(a) 4(3)(b) 4(4) 4(4)(a) 4(4)(b) 4(5) 4(6) 5 6 6(a) 6(b) 7 7(1) 7(2) 7(3) 7(4) 7(5) 7(5)(a)
7(5)(b) 7(6) 7(6)(a) 7(6)(b) 7(6)(c) 7(7) 8 8(1) 8(2) 8(3) 8(4) 9 9(1) 9(1)(a) 9(1)(b) 9(2) 9(2)(a) 9(2)(b)
9(2)(c)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.ContractsRightsOfThirdPartiesAct
