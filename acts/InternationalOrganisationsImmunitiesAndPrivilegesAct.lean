import Law
import Tables.InternationalOrganisationsImmunitiesAndPrivilegesAct
/-! International Organisations (Immunities and Privileges) Act 1948. 2020 Revised Edition. 28 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.InternationalOrganisationsImmunitiesAndPrivilegesAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 2(1)(b) | 2(1)(b)
Sch1 | 6 | 6
Sch2 | 2(2) | 2(2)
Sch2:1 | 2 | Sch2:Part2
Sch2:2 | 2 | Sch2:Part2
2(1)(b) | First | Sch1
2(2)(a) | 1 | Sch2:Part1
2(2)(a) | Second | Sch2
2(2)(b)(iii) | 2 | Sch2:Part2
2(2)(b)(iii) | Second | Sch2
2(2)(c) | 3 | Sch2:Part3
2(2)(c) | Second | Sch2
2(2)(c) | 4 | Sch2:Part4
2(2)(c) | Second | Sch2
2(2)(c) | (b)(i) | 2(2)(b)(i)
2(2)(c) | (b) | 2(2)(b)
2(2)(c) | 4 | Sch2:Part4
2(2)(c) | Second | Sch2
2(3) | (2) | 2(2)
2(3)(a) | (2)(b) | 2(2)(b)
2(3)(a) | (2)(c) | 2(2)(c)
2(4) | (3) | 2(3)
3(2) | (1) | 3(1)
4(b) | 2(2) | 2(2)
5 | 2 | 2
5 | 3 | 3
5 | 4 | 4
6 | First | Sch1"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

def counts : Counts := ⟨45, 28, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.InternationalOrganisationsImmunitiesAndPrivilegesAct
