import Law
import Tables.BillsOfExchangeAct
/-! Bills of Exchange Act 1949. 2020 Revised Edition. 43 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.BillsOfExchangeAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
12(1) | (2) | 12(2)
20(2) | (4) | 20(4)
20(3) | (2) | 20(2)
36(4) | (3) | 36(3)
44(3) | (2) | 44(2)
49(g) | 89 | 89
49(g) | 90(6) | 90(6)
59(2) | (1) | 59(1)
71(4) | (3) | 71(3)
79(3) | (2) | 79(2)
80 | 82 | 82
82(2) | 80 | 80
82(2) | (1) | 82(1)
86(2)(a) | 82 | 82
87(1) | 86 | 86
87(2) | 89 | 89
87(2) | 90 | 90
87(2) | 91 | 91
87(2) | (5) | 90(5)
87(2) | 86(2)(b) | 86(2)(b)
87(3) | 89 | 89
87(3) | 91 | 91
87(3) | 86(2)(c) | 86(2)(c)
88 | 83 | 83
88 | 87 | 87
89(2) | (1) | 89(1)
89(2)(a) | (1) | 89(1)
89(2)(b) | 90 | 90
89(3) | (2) | 89(2)
89(4) | 52(4) | 52(4)
89(4)(a) | (1) | 89(1)
89(4)(b) | (1) | 89(1)
89(7)(b) | 91 | 91
90(1) | 89(1) | 89(1)
90(2) | (4) | 90(4)
90(3) | (2) | 90(2)
90(4) | (2) | 90(2)
90(6) | 91 | 91
101(2)(c) | (i) | 14(a)(i)
101(2)(c) | 14(a) | 14(a)
102(1) | 14 | 14
104(2) | (1) | 104(1)
104(3) | (1) | 104(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

def counts : Counts := ⟨553, 43, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.BillsOfExchangeAct
