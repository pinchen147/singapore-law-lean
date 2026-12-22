import Law
/-! Innkeepers Act 1970. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.InnkeepersAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (7 files). -/
def source : String := "0d7d12f655c62d17604f48a1e25d6c85a311a489bbaa81489530362c0ac7934e"

noncomputable def provisions : Table := table% "
1 2 3 3(1) 3(1)(a) 3(1)(b) 3(2) 3(2)(a) 3(2)(b) 3(3) 4 5 6 7 7(a) 7(b) 7(c) 7(d) Part1 Part2"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.InnkeepersAct
