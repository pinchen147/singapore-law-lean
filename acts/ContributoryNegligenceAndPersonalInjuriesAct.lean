import Law
import Tables.ContributoryNegligenceAndPersonalInjuriesAct
import Tables.CivilLawAct
/-! Contributory Negligence and Personal Injuries Act 1953. 2020 Revised Edition. 10 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.ContributoryNegligenceAndPersonalInjuriesAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
3(2) | (1) | 3(1)
3(3) | (1) | 3(1)
3(4) | (1) | 3(1)
3(5) | (1) | 3(1)
3(6) | (1) | 3(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Civil Law Act 1909. -/
noncomputable def toCivilLawAct : Tree Ref := refs% "
2 | 20 | 20
3(5) | 10 | 10
3(5)(a) | 20 | 20
3(5)(b) | 21 | 21"

theorem toCivilLawAct_checked : Checked provisions CivilLawAct.provisions toCivilLawAct .nil :=
  checked CivilLawAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
4 | 1 | treaty"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨16, 9, 0, 1, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toCivilLawAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toCivilLawAct_checked

end Law.ContributoryNegligenceAndPersonalInjuriesAct
