import Law
/-! Judges’ Remuneration Act 1994. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.JudgesRemunerationAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (5 files). -/
def source : String := "b178bd4158faa15a772c2da65273da3d80c56b10544c3ced4aa989aea1e40bf3"

noncomputable def provisions : Table := table% "
1 1A 1A(a) 1A(b) 2 2(1) 2(2) 2(3) 2(3)(a) 2(3)(b) 2(3)(c) 2(4) 3 4 4(1) 4(1)(a) 4(1)(b) 4(2) 4(3) 4(4) 4(4)(a)
4(4)(a)(i) 4(4)(a)(ii) 4(4)(b) 4(5) 4(6) 4(7) 4(7)(a) 4(7)(b) 4(7)(c) 4(8)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.JudgesRemunerationAct
