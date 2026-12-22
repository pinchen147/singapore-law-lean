import Law
import Tables.HomeTeamCorpsAct
/-! Home Team Corps Act 2017. 2020 Revised Edition. 24 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.HomeTeamCorpsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2 | 9 | 9
2(a) | 6(1)(a) | 6(1)(a)
2(b) | 6(1)(b) | 6(1)(b)
2(b) | 16 | 16
2(b) | 3 | 3
2(b) | 5 | 5
2(b) | 3(b) | 3(b)
2(b) | 3(a) | 3(a)
2(b) | 7(1) | 7(1)
2(b) | (2) | 7(2)
2(b) | (3) | 7(3)
4(3) | (2) | 4(2)
5(4) | (3) | 5(3)
7(3) | (1) | 7(1)
7(3) | (2) | 7(2)
16(2) | (1) | 16(1)
17(2) | (1) | 17(1)
18(2) | 6(1)(b) | 6(1)(b)
18(3) | 3(a) | 3(a)
18(5) | 6(1)(a) | 6(1)(a)
18(5) | (4) | 6(4)
18(7) | (8)(a) | 18(8)(a)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
18(3) | 3 | earlierLaw
18(8)(a) | 13 | earlierLaw"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨113, 22, 0, 2, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.HomeTeamCorpsAct
