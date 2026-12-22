import Law
/-! Decorations and Uniforms Act 1922. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.DecorationsAndUniformsAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (4 files). -/
def source : String := "f41b496cf4304a3080c403f3a41ea6df2e367e967bd584d9662449b2ab2c2fc7"

noncomputable def provisions : Table := table% "
1 2 2(1) 2(1)(a) 2(1)(b) 2(1)(c) 2(1)(d) 2(1)(e) 2(1)(f) 2(2) 2(2)(a) 2(2)(b) 3 3(1) 3(2) 3(2)(a) 3(2)(b) 4
4(1) 4(2)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.DecorationsAndUniformsAct
