import Law
/-! Terrorism (Suppression of Bombings) Act 2007. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.TerrorismSuppressionOfBombingsAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (8 files). -/
def source : String := "681dc3478d20c9b2fbeaefa23ce89b4197f821b6491306c4a4b2c837d63b317b"

noncomputable def provisions : Table := table% "
1 2 2(a) 2(b) 2(b)(i) 2(b)(ii) 2(c) 2(d) 2(e) 3 3(1) 3(1)(a) 3(1)(b) 3(1)(c) 3(1)(d) 3(1)(e) 3(1)(f) 3(2)
3(2)(a) 3(2)(b) 4 4(1) 4(1)(a) 4(1)(b) 4(2) 4(3) 5 5(1) 5(2) 6 6(1) 6(2) 6(3) 6(4) 6(5) 6(5)(a) 6(5)(b) 6(6)
6(7) 6(7)(a) 6(7)(b) 6(8) 6(8)(a) 6(8)(b) 7 8"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.TerrorismSuppressionOfBombingsAct
