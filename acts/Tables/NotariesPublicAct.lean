import Law
/-! Notaries Public Act 1959. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.NotariesPublicAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (8 files). -/
def source : String := "b10f6c3de10558527cba8843f3f891d72fa2319744fc111bed6266eaef8649c2"

noncomputable def provisions : Table := table% "
1 2 3 3(1) 3(2) 3(3) 3(4) 3(5) 3(6) 3(7) 4 4(1) 4(2) 4(3) 4(3)(a) 4(3)(a)(i) 4(3)(a)(ii) 4(3)(a)(iii) 4(3)(b)
4(3)(c) 5 5(a) 5(b) 5(c) 6 7 8 8(1) 8(1)(a) 8(1)(b) 8(1)(c) 8(1)(d) 8(2)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.NotariesPublicAct
